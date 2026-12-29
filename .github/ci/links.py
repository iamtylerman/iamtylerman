"""Check tracked Markdown targets without following contributor-controlled URLs."""

import subprocess
from pathlib import Path
from urllib.parse import unquote, urlsplit

from markdown_it import MarkdownIt

parser = MarkdownIt().enable("table")
root = Path.cwd()
for name in subprocess.check_output(["git", "ls-files", "-z", "*.md"]).decode().split("\0"):
    if not name:
        continue
    for block in parser.parse(Path(name).read_text()):
        for token in block.children or []:
            if token.type not in ("link_open", "image"):
                continue
            url = urlsplit(token.attrGet("href") or token.attrGet("src") or "")
            if url.scheme in ("https", "http") and url.hostname:
                continue
            target = (Path(name).parent / unquote(url.path)).resolve()
            if url.scheme or url.netloc or not target.is_relative_to(root) or not target.exists():
                raise SystemExit(f"Invalid or missing link in {name}")
