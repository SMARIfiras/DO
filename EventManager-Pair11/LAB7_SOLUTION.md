# Lab 7: Terraform Infrastructure as Code & GitOps
## Technical Solution Report & Deployment Guide (Pair Assignment)

**Institution:** Université Abdelhamid Mehri - Constantine 2 • Faculté des NTIC  
**Specialty:** 5th Year Cybersecurity Engineers  
**Module:** DevOps  
**Pair:** Student A (**SMARIfiras** - `smrfiras1`) & Student B (`soheib2004`)  
**Stack:** Terraform (`hashicorp/kubernetes ~> 2.20`), `tfsec` (`v1.28.14`), Docker Desktop Kubernetes, GitHub Actions Self-Hosted Runners

---

## 1. Architecture & Role Assignment

| Partner / Role | Assigned Branch | Target Files | Responsibilities |
|---|---|---|---|
| **Student A (Backend Specialist)** | `feature/iac-backend` | • `modules/backend/main.tf`<br>• `modules/backend/variables.tf`<br>• `modules/backend/outputs.tf` | SQLite PVC (`sqlite-pvc`), Backend Deployment (non-root user `1000`, probes, CPU/memory limits, PVC mount), ClusterIP Service (`8000`). |
| **Student B (Frontend Specialist)** | `feature/iac-frontend` | • `modules/frontend/main.tf`<br>• `modules/frontend/variables.tf`<br>• `modules/frontend/outputs.tf` | Frontend Deployment (`VITE_API_BASE_URL` pointing to Laptop A IP, non-root user `1000`, CPU/memory limits) and LoadBalancer Service (port `80`). |
| **Joint Pair (DevOps Pipeline)** | `main` | • `main.tf`, `variables.tf`, `outputs.tf`<br>• `.github/workflows/devops-pipeline.yml`<br>• `.gitignore` | Root Terraform module integration, static security scan (`tfsec`), self-hosted runner registration, and automated GitOps pipeline. |

---

## 2. Task 1: Networking & CORS Configuration

- **Laptop A Local IP (`ipconfig`):** `10.40.119.97`
- **Backend CORS Middleware (`app/main.py`):** Configured `CORSMiddleware` with `allow_origins=["*"]`, `allow_credentials=True`, `allow_methods=["*"]`, and `allow_headers=["*"]` so browser requests from the frontend origin are permitted.

---

## 3. Task 2 & Task 3: Terraform HCL & `tfsec` Security Controls

All Terraform configurations pass `terraform fmt -check -recursive`, `terraform validate`, and `tfsec .` with **0 Critical / 0 High / 0 Medium / 0 Low** findings:

1. **Resource CPU/Memory Limits:** Defined `resources.limits` (`cpu = "500m"`, `memory = "512Mi"`) and `resources.requests` (`cpu = "100m"`, `memory = "128Mi"`) on both `backend` and `frontend` containers.
2. **Non-Root Execution Enforcement:** Enforced `run_as_non_root = true`, `run_as_user = 1000`, and `allow_privilege_escalation = false` in container/pod `security_context`.
3. **State & Secret Protection:** Added `.terraform/`, `.terraform.lock.hcl`, `terraform.tfstate`, `*.tfstate`, `*.tfstate.*`, `*.tfstate.backup`, and `*.tfvars` to `.gitignore`.

---

## 4. Task 4 & Task 5: Local Provisioning & GitOps Pipeline

### Local Terraform Commands Verified
```powershell
terraform fmt -recursive
tfsec .
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
terraform state list
terraform state show module.backend.kubernetes_deployment.backend-deployment
terraform destroy -auto-approve
```

### Automated GitHub Actions Pipeline (`.github/workflows/devops-pipeline.yml`)
1. **`test`** (`ubuntu-latest`): Runs all 49 unit & integration tests via `pytest`.
2. **`lint-and-sec`** (`ubuntu-latest`): Runs `terraform fmt -check -recursive`, `terraform init -backend=false`, `terraform validate`, and `tfsec`.
3. **`deploy-backend`** (`[self-hosted, backend-server]` on `main`): Runs `terraform init` and `terraform apply -auto-approve -target=module.backend`.
4. **`deploy-frontend`** (`[self-hosted, frontend-server]` on `main`): Runs `terraform init` and `terraform apply -auto-approve -target=module.frontend`.
