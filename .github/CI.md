# Continuous validation

Open **Actions → Continuous validation** to inspect a commit or run it manually. The verify job checks every pull request to main, main pushes except license-only changes, and a weekly UTC schedule defined in [ci.yml](workflows/ci.yml). A new run supersedes the previous run on the same ref. Pull requests always emit a check so path filtering cannot strand a required result.

## Controls and evidence

A hosted Ubuntu runner checks out full history with read-only contents access and discards credentials. No lab connection, deployment key, repository secrets, artifact uploads or privileged pull request events are required. Gitleaks checks history and the checkout with redaction. Actionlint checks the workflow, ShellCheck checks the runner script and yamllint checks duplicate keys and whitespace. Markdown lint allows long prose and compact tables. The link check resolves relative files and validates web URL structure without requesting arbitrary destinations. External availability and fragments need manual review.

Check profile Markdown and link structure. Inspect the rendered profile after changes to layout or project links.

Trivy checks repository dependencies and configuration. High or critical findings fail validation. Review all other IDs for exposure and group follow-up by fix. Only IDs, severity and totals are printed. Reproduce locally in isolation for file details. A clean repository scan cannot establish the security of running images or live cluster state.

This is continuous integration. It tests a proposed revision before promotion. It does not authorize deployment. Weekly runs revisit a previously passing revision as security information changes. Dependabot raises reviewable changes for Actions, Python and npm tooling. For standalone binaries, review the upstream release and update its URL and SHA-256 together.

## Investigating a failure

1. Compare the run SHA and event with the intended revision. Inspect the first failed command. Any nonzero check blocks success. A cancellation is not validation.
2. Reproduce in an isolated, disposable Ubuntu 24.04 checkout with Python 3.12, Node 22, npm, Git and curl using `bash .github/ci/verify.sh`. Never run contributor scripts on a workstation with credentials.
3. For a secret alert, restrict access, revoke and rotate first. Investigate history privately. Never paste the match into a ticket. For a digest mismatch, stop and verify the release independently.
4. Correct the source or dependency and add regression evidence. Retry service outages only after confirming the cause. Review signed revisions and the check on the latest SHA before merging. Record validation in the issue before closure.
