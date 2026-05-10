#!/usr/bin/env bash
set -e

PROJECT_NAME="master-ai-cloud-project"

echo "🚀 Initializing project: $PROJECT_NAME"
mkdir -p "$PROJECT_NAME"
cd "$PROJECT_NAME"

# Helper function to create files safely
create_file() {
  mkdir -p "$(dirname "$1")"
  touch "$1"
}

echo "📁 Creating project structure..."

# ROOT FILES
create_file README.md
create_file .gitignore

# DOCUMENTATION
create_file docs/architecture/diagrams/architecture.png
create_file docs/architecture/technical-decisions.md
create_file docs/ai/model.md
create_file docs/ai/data.md
create_file docs/ai/evaluation.md
create_file docs/deployment/strategy.md
create_file docs/deployment/cicd-flow.md
create_file docs/operations/monitoring.md
create_file docs/operations/logging.md
create_file docs/operations/incident-management.md
create_file docs/costs/budgets.md
create_file docs/costs/optimisation.md
create_file docs/project-report.md

# INFRASTRUCTURE (TERRAFORM)
create_file infra/README.md
create_file infra/.terraform.lock.hcl
create_file infra/globals/locals.tf

MODULES=("network" "iam" "registry" "cloud-run" "monitoring")
for module in "${MODULES[@]}"; do
  create_file "infra/modules/$module/main.tf"
  create_file "infra/modules/$module/variables.tf"
  create_file "infra/modules/$module/outputs.tf"
done

ENVIRONMENTS=("dev" "prod")
for env in "${ENVIRONMENTS[@]}"; do
  create_file "infra/envs/$env/main.tf"
  create_file "infra/envs/$env/backend.tf"
  create_file "infra/envs/$env/variables.tf"
  create_file "infra/envs/$env/terraform.tfvars"
  create_file "infra/envs/$env/versions.tf"
done

# APPLICATION (AI CODEBASE)
create_file app/README.md
create_file app/Dockerfile
create_file app/requirements.txt
create_file app/src/main.py
create_file app/src/model.py
create_file app/tests/test_api.py

# CI/CD DOCUMENTATION
create_file cicd/overview.md
create_file cicd/infrastructure-pipeline.md
create_file cicd/application-pipeline.md

# CI/CD IMPLEMENTATION (GITHUB ACTIONS)
create_file .github/workflows/ci.yml
create_file .github/workflows/terraform-plan.yml
create_file .github/workflows/terraform-apply-dev.yml
create_file .github/workflows/build-and-push-image.yml
create_file .github/workflows/deploy-cloud-run.yml

# MONITORING
create_file monitoring/metrics.md
create_file monitoring/alerts.md
mkdir -p monitoring/dashboards

# COST MANAGEMENT
create_file cost-management/budgets.md
create_file cost-management/alerts.md

# SECURITY
create_file security/iam.md
create_file security/secrets.md
create_file security/hardening.md

# SCRIPTS
create_file scripts/deploy-local.sh
create_file scripts/terraform-init.sh
create_file scripts/destroy-dev.sh

echo "✅ Project structure successfully created."
echo "👉 Recommended next steps:"
echo "   cd $PROJECT_NAME"
echo "   git init"
echo "   git add ."
echo "   git commit -m 'Initial project skeleton'"