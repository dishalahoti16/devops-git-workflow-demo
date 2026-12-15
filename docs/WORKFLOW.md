
# Git Workflow & Task Execution Documentation

## Branching Model
- `main`: Production-ready releases tagged with semantic versions (`v1.0.0`).
- `dev`: Integration branch where feature branches are merged and verified.
- `feature/*`: Short-lived branches (`feature/docker-deploy-setup`, `feature/add-workflow-doc`) merged via Pull Requests.

## Execution Summary
1. Initialized Git repository on `main` with `.gitignore` and `README.md`.
2. Created `dev` branch and `feature/docker-deploy-setup` containing `app/index.html`, `Dockerfile`, and `scripts/deploy.sh`.
3. Merged feature branches into `dev` via Pull Requests, promoted `dev` to `main`, and tagged `v1.0.0`.
