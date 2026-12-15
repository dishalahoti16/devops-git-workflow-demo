# DevOps Git Workflow Demo

![Git](https://img.shields.io/badge/Git-Version%20Control-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-Pull%20Requests-181717?style=for-the-badge&logo=github&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Nginx%20Alpine-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![AWS EC2](https://img.shields.io/badge/AWS-EC2%20Linux-FF9900?style=for-the-badge&logo=amazonec2&logoColor=white)

A version-controlled DevOps project created for **Elevate Labs DevOps Internship – Task 4**, demonstrating Git best practices including multi-branch isolation (`main`, `dev`, `feature/*`), Pull Request reviews, semantic release tagging (`v1.0.0`), `.gitignore` repository hygiene, and Markdown documentation.

---

## 1. Git Branching & Commit History Diagram

```mermaid
gitGraph
    commit id: "chore: init .gitignore & README"
    branch dev
    checkout dev
    commit id: "chore: setup dev branch"
    branch feature/docker-deploy-setup
    checkout feature/docker-deploy-setup
    commit id: "feat: add index.html & Dockerfile"
    commit id: "feat: add deploy.sh script"
    checkout dev
    merge feature/docker-deploy-setup tag: "PR #1"
    branch feature/add-documentation
    checkout feature/add-documentation
    commit id: "docs: add WORKFLOW.md & README"
    checkout dev
    merge feature/add-documentation tag: "PR #2"
    checkout main
    merge dev tag: "PR #3 (v1.0.0)"
```

---

## 2. End-to-End Pull Request & Release Pipeline

```mermaid
flowchart LR
    A[AWS EC2 Terminal<br/>vi Editor & Git CLI] -->|git push| B(feature/* Branch<br/>on GitHub)
    B -->|Pull Request #1 & #2| C{dev Branch<br/>Integration}
    C -->|Pull Request #3| D[(main Branch<br/>Production)]
    D -->|git tag -a v1.0.0| E[Release v1.0.0]
```

---

## 3. Repository & Application Architecture

```mermaid
flowchart TB
    subgraph Repo["GitHub Repository: devops-git-workflow-demo"]
        R1[README.md & docs/WORKFLOW.md]
        R2[.gitignore]
        R3[Dockerfile & app/index.html]
        R4[scripts/deploy.sh]
    end

    subgraph Runtime["Container Runtime (Docker)"]
        C1[Nginx Alpine Image<br/>devops-git-workflow-demo:v1.0.0]
        C2[Port Mapping 8080:80]
    end

    R3 --> C1
    R4 -->|Builds & Runs| C1
    C1 --> C2
```

---

## 4. Repository Structure

```text
devops-git-workflow-demo/
├── app/
│   └── index.html          # Static web page served by Nginx
├── docs/
│   └── WORKFLOW.md         # Detailed step-by-step Git & PR execution log
├── scripts/
│   └── deploy.sh           # Automated Docker image build & container run script
├── .gitignore              # Excludes secrets, keys, logs, swap files, and state artifacts
├── Dockerfile              # Lightweight Nginx Alpine container definition
└── README.md               # Project overview, diagrams, and documentation
```

---

## 5. Git Workflow Summary

| Stage | Branch / Target | Action Performed |
| :--- | :--- | :--- |
| **1. Initialization** | `main` | Initialized repository on AWS EC2, added `.gitignore` and starter `README.md`, and pushed to GitHub. |
| **2. Integration Setup** | `dev` | Branched `dev` from `main` to serve as the pre-production integration branch. |
| **3. Feature Development** | `feature/docker-deploy-setup` | Created `app/index.html`, `Dockerfile`, and `scripts/deploy.sh` using `vi`, committed, and pushed. |
| **4. Code Review (PR #1)** | `feature/docker-deploy-setup` -> `dev` | Opened Pull Request #1 on GitHub, merged into `dev`, and deleted the merged feature branch. |
| **5. Documentation** | `feature/add-documentation` | Created `docs/WORKFLOW.md` and added Mermaid diagrams to `README.md`. |
| **6. Code Review (PR #2)** | `feature/add-documentation` -> `dev` | Merged documentation updates into `dev` via Pull Request #2. |
| **7. Production Release** | `dev` -> `main` (PR #3) | Promoted verified `dev` changes to `main` via Pull Request #3 and tagged release `v1.0.0`. |

---

## 6. Key Commands Executed

```bash
# Initialize repository and push main
git init
git branch -M main
git add .
git commit -m "chore: initialize repository with .gitignore and README"
git remote add origin https://github.com/dishalahoti16/devops-git-workflow-demo.git
git push -u origin main

# Create dev and feature branches
git checkout -b dev
git push -u origin dev
git checkout -b feature/docker-deploy-setup

# Sync main and create annotated release tag
git checkout main
git pull origin main
git tag -a v1.0.0 -m "Release v1.0.0: Initial DevOps deployment setup and documentation"
git push origin v1.0.0
```

---

## 7. Quick Start

```bash
git clone -b v1.0.0 https://github.com/dishalahoti16/devops-git-workflow-demo.git
cd devops-git-workflow-demo
chmod +x scripts/deploy.sh
./scripts/deploy.sh
curl -I http://localhost:8080
```
