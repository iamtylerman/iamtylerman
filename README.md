# Principal Cyber Engineer

I’m a U.S. Marine Corps veteran with a background in cybersecurity engineering, infrastructure security and the Risk Management Framework (RMF). My technical focus is turning security requirements into controls that engineers can implement, test and maintain.

## Independent engineering projects

In my home lab, I run a three-node ARM64 Kubernetes cluster. I use it to test how infrastructure changes affect security and availability, and to investigate what the evidence can tell me when a service fails.

| Project | Engineering focus |
|---|---|
| [homelab](https://github.com/iamtylerman/homelab) | Cluster architecture, recovery planning and a [worker outage investigation](https://github.com/iamtylerman/homelab/blob/main/docs/case-studies/worker-outage.md) that separates observed symptoms from possible causes. |
| [ansible-kubernetes](https://github.com/iamtylerman/ansible-kubernetes) | Infrastructure as code for bare-metal Kubernetes, with inventory safeguards, reusable roles and offline validation. |
| [devsecops-lab](https://github.com/iamtylerman/devsecops-lab) | Vulnerability management with **the-eye**, including scan acceptance checks, remediation tracking and reproducible reporting. |

### Measuring remediation

In a December 2026 lab comparison, I verified that **2,087 of 3,303 baseline vulnerability occurrences** were absent from the follow-up scan. Retiring four image identities accounted for 1,157 of those occurrences. The other 930 were absent on retained image identities. I report these separately because a scan alone cannot prove which changes came from patches.

[Review the counts, including newly observed findings and distinct CVEs](https://github.com/iamtylerman/devsecops-lab/blob/main/docs/results.md)

## Tools I use in the lab

| Area | Technologies |
|---|---|
| Infrastructure and automation | Linux, Ansible, Python, Bash, Git |
| Kubernetes platform | Kubernetes, CRI-O, Helm, Calico, Traefik |
| Security and DevSecOps | Trivy, TrivyHub, kube-bench, Gitleaks |
| Monitoring and investigation | Prometheus, Grafana, Loki, Alloy |
