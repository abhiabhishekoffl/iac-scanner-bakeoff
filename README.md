# IaC scanner bake-off: 10 deliberate AWS Terraform misconfigurations

Each `cases/caseNN_*.tf` file contains ONE intended security issue (named in its first comment).
Scan the `cases/` folder with each tool, then for every case record:

- CAUGHT: the tool reported a check that matches the intended issue
- MISSED: it did not
- EXTRA: number of other findings reported in that file (noise, or real side issues)

Run `./run_scanners.sh`, then score by hand using the JSON in `results/`.

Notes
- The Terraform has not been run against AWS and is not meant to be applied. Account IDs and ARNs are placeholders.
- Run `terraform init && terraform validate` first to confirm the files parse.
- Record each tool's exact version and the date of your run.
