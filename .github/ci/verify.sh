#!/usr/bin/env bash
set -euo pipefail
tools=$(mktemp -d)
export PATH="$tools:$PATH"
fetch() {
    local binary=$1 url=$2 hash=$3
    curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 "$url" -o "$tools/archive"
    echo "$hash  $tools/archive" | sha256sum -c -
    tar xzf "$tools/archive" -C "$tools" "$binary"
}
fetch gitleaks https://github.com/gitleaks/gitleaks/releases/download/v8.30.1/gitleaks_8.30.1_linux_x64.tar.gz 551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb
gitleaks git --log-opts=--all --redact=100 --ignore-gitleaks-allow --no-banner .
gitleaks dir --redact=100 --ignore-gitleaks-allow --no-banner .
fetch actionlint https://github.com/rhysd/actionlint/releases/download/v1.7.12/actionlint_1.7.12_linux_amd64.tar.gz 8aca8db96f1b94770f1b0d72b6dddcb1ebb8123cb3712530b08cc387b349a3d8
actionlint .github/workflows/*.yml
python3.12 -m venv "$tools/env"
export PATH="$tools/env/bin:$PATH"
python -m pip install -q -r .github/ci/requirements.txt
npm install --prefix "$tools" --ignore-scripts --no-audit --no-fund "$(node -p "'markdownlint-cli@' + require('./.github/ci/package.json').devDependencies['markdownlint-cli']")"
mapfile -d '' -t docs < <(git ls-files -z '*.md')
"$tools/node_modules/.bin/markdownlint" "${docs[@]}" --disable MD013 MD060
ruff check --isolated --select E9,F .github/ci/links.py
python .github/ci/links.py
mapfile -d '' -t yaml < <(git ls-files -z '*.yml' '*.yaml')
yamllint -d '{rules: {key-duplicates: enable, trailing-spaces: enable, new-line-at-end-of-file: enable}}' "${yaml[@]}"
"$tools/env/bin/shellcheck" .github/ci/verify.sh
fetch trivy https://github.com/aquasecurity/trivy/releases/download/v0.77.0/trivy_0.77.0_Linux-64bit.tar.gz c9504e6ff8184b91e8e7266c84ad8538f76347f1e5488e07cb083855883cd9a6
trivy fs --cache-dir "$tools/cache" --disable-telemetry --scanners vuln,misconfig --format json --output "$tools/report.json" .
python - "$tools/report.json" <<'PY'
import collections
import json
import sys

counts = collections.Counter()
with open(sys.argv[1]) as report:
    for result in json.load(report).get("Results", []):
        for kind in ("Vulnerabilities", "Misconfigurations"):
            for item in result.get(kind, []):
                counts[item["Severity"]] += 1
                print(kind, item.get("VulnerabilityID") or item.get("ID"), item["Severity"])
print("Trivy totals", dict(counts))
sys.exit(int(bool(counts["CRITICAL"] or counts["HIGH"])))
PY
