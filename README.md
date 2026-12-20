# IaC Scanner Bake-off: 10 Insecure Terraform Files
 
Ten deliberately insecure AWS Terraform files, each containing **one intended security problem**, used to test how an infrastructure-as-code scanner behaves on common mistakes.
 
Part 1 scans them with **Checkov 3.4.15** using default settings. The raw output is in [`results/checkov.json`](results/checkov.json).
 
> **Warning:** these files are intentionally insecure and are for scanning only. Do not apply them to a real AWS account. All ARNs and account IDs are placeholders.
 
## Results at a glance (Checkov 3.4.15, run on 20 December 2026)
 
| Measure | Value |
|---|---|
| Test cases | 10 |
| Cases where the intended issue was flagged | 10 of 10 |
| Total findings | 55 |
| Findings that matched the intended issue | 16 |
| Extra findings | 39 (71%) |
 
## The 10 test cases
 
| # | File | Intended misconfiguration | Matching Checkov check(s) | Total findings |
|---|---|---|---|---|
| 01 | `case01_public_bucket.tf` | S3 public-read ACL, no public access block | CKV_AWS_20, CKV2_AWS_6 | 8 |
| 02 | `case02_unencrypted_bucket.tf` | S3 bucket with no encryption configured | CKV_AWS_145 | 7 |
| 03 | `case03_open_ssh.tf` | Security group open to 0.0.0.0/0 on SSH | CKV_AWS_24 | 2 |
| 04 | `case04_admin_star.tf` | IAM policy allowing `*` on `*` | CKV_AWS_62, 63, 355, CKV2_AWS_40 | 9 |
| 05 | `case05_public_database.tf` | RDS public and unencrypted | CKV_AWS_17, CKV_AWS_16 | 11 |
| 06 | `case06_unencrypted_volume.tf` | EBS volume with encryption off | CKV_AWS_3 | 2 |
| 07 | `case07_weak_cloudtrail.tf` | CloudTrail: no log validation, single region | CKV_AWS_36, CKV_AWS_67 | 5 |
| 08 | `case08_kms_no_rotation.tf` | KMS key rotation off | CKV_AWS_7 | 2 |
| 09 | `case09_secret_in_env.tf` | Hardcoded password in Lambda environment | CKV_SECRET_6 (secrets scanner only) | 7 |
| 10 | `case10_http_listener.tf` | Load balancer listener on plain HTTP | CKV_AWS_2 | 2 |
 
Which checks "match" an intended issue is a judgment call. Check the raw output and disagree if you see it differently.
 
## Notable findings
 
- **Case 09 was caught only by Checkov's secrets scanner**, not by its Terraform checks. That scanner runs by default, but not when Checkov is restricted to `--framework terraform`.
- **Secret detection depended on the value.** In a separate test, `SuperSecret123` and `password123` were flagged, while `admin`, `hunter2` and `Zx9!qLm2#vTa` were not. This is five values in one setup, so treat it as a warning, not a rule.
- **Case 02 is weaker than it looks.** S3 has encrypted new objects by default since January 2023. Checkov flagged a stricter KMS-by-default policy, not the absence of encryption.
- **Keep scanner output outside the scanned folder.** An early run saved results inside the scanned folder, and the scanner read its own output.
 
## Repository layout
 
```
.
├── cases/              The 10 Terraform test files (one issue each)
├── results/
│   ├── checkov.json    Raw Checkov output (default settings)
│   └── checkov.err     Checkov's console log
├── run_scanners.sh     Runs the installed scanners over ./cases
└── README.md
```
 
## How to run it yourself
 
1. Install Checkov: `pip install checkov`
2. (Optional) Confirm the files parse: `terraform init` then `terraform validate` inside `cases/`.
3. Run the scan.
 
**Git Bash, macOS or Linux:**
```bash
bash run_scanners.sh
```
 
**Windows PowerShell:**
```powershell
checkov -d cases -o json | Out-File -Encoding utf8 results/checkov.json
```
 
4. Open `results/checkov.json` and compare it with the table above. Your numbers can differ if your Checkov version differs.
 
`run_scanners.sh` also runs Trivy and KICS if they are installed. No Trivy or KICS results are included yet.
 
## Scoring method
 
For each file, a case counts as **flagged** when the scanner reports a check that matches the intended issue. Every other finding in that file counts as an **extra finding**. Extra findings are not treated as errors: many are real best-practice checks, such as versioning, logging and Multi-AZ.
 
## Limitations
 
- Ten files is a small sample, and one scanner was tested.
- Default rules only. A tuned configuration would change the numbers.
- The same person wrote the tests and the scoring, so the raw output is included for checking.
- Rules change between versions. These results are for Checkov 3.4.15.
 
## Contributing
 
Found a case the scanner misses, or a better matching rule? Open an issue or a pull request with a new `cases/caseNN_*.tf` file that contains one intended problem, and say which scanner and version you used.
 