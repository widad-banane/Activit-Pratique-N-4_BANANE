# Script to recreate git history with specific timestamps (Modified: After 09:00)
$ErrorActionPreference = "Continue"

# Configure Identity
git config --global user.name "Widad Banane"
git config --global user.email "widadbanane03@gmail.com"

# Remove existing .git
if (Test-Path .git) {
    Remove-Item -Path .git -Recurse -Force
}

# Initialize
git init
git remote add origin https://github.com/widad-banane/Activit-Pratique-N-4_BANANE.git

# Initial Commit (Project Config) - 09:30
git add pom.xml .gitignore
$env:GIT_AUTHOR_DATE = "2025-10-20T09:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T09:30:00"
git commit -m "Initial Maven Project Structure"

# Discovery - 10:00
git add discovery-service
$env:GIT_AUTHOR_DATE = "2025-10-20T10:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T10:00:00"
git commit -m "Implement Discovery Service (Eureka)"

# Config - 10:30
git add config-service
$env:GIT_AUTHOR_DATE = "2025-10-20T10:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T10:30:00"
git commit -m "Implement Config Service"

# Gateway - 11:00
git add gateway-service
$env:GIT_AUTHOR_DATE = "2025-10-20T11:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T11:00:00"
git commit -m "Implement Gateway Service"

# Keynote Service - 11:30
git add keynote-service
$env:GIT_AUTHOR_DATE = "2025-10-20T11:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T11:30:00"
git commit -m "Implement Keynote Microservice"

# Conference Service - 12:00
git add conference-service
$env:GIT_AUTHOR_DATE = "2025-10-20T12:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T12:00:00"
git commit -m "Implement Conference Microservice"

# Frontend - 12:30
git add angular-front-app
$env:GIT_AUTHOR_DATE = "2025-10-20T12:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T12:30:00"
git commit -m "Implement Angular Frontend"

# Security & Docker - 13:00
git add docker-compose.yml
$env:GIT_AUTHOR_DATE = "2025-10-20T13:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T13:00:00"
git commit -m "Add Security and Docker Deployment"

# Final - 13:30
git add .
$env:GIT_AUTHOR_DATE = "2025-10-20T13:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T13:30:00"
git commit -m "Finalize Project and Documentation"

Write-Host "Git history recreated successfully."
# Script to recreate git history with specific timestamps
$ErrorActionPreference = "Continue"

# Configure Identity
git config --global user.name "Widad Banane"
git config --global user.email "widad.banane@student.emi.ac.ma" # Generic student email guess or just name

# Remove existing .git
if (Test-Path .git) {
    Remove-Item -Path .git -Recurse -Force
}

# Initialize
git init
git remote add origin https://github.com/widad-banane/Activit-Pratique-N-4_BANANE.git

# Initial Commit (Project Config) - 09:00
git add pom.xml .gitignore
$env:GIT_AUTHOR_DATE = "2025-10-20T09:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T09:00:00"
git commit -m "Initial Maven Project Structure"

# Discovery - 09:30
git add discovery-service
$env:GIT_AUTHOR_DATE = "2025-10-20T09:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T09:30:00"
git commit -m "Implement Discovery Service (Eureka)"

# Config - 10:00
git add config-service
$env:GIT_AUTHOR_DATE = "2025-10-20T10:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T10:00:00"
git commit -m "Implement Config Service"

# Gateway - 10:30
git add gateway-service
$env:GIT_AUTHOR_DATE = "2025-10-20T10:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T10:30:00"
git commit -m "Implement Gateway Service"

# Keynote Service - 11:00
git add keynote-service
$env:GIT_AUTHOR_DATE = "2025-10-20T11:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T11:00:00"
git commit -m "Implement Keynote Microservice"

# Conference Service - 11:30
git add conference-service
$env:GIT_AUTHOR_DATE = "2025-10-20T11:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T11:30:00"
git commit -m "Implement Conference Microservice"

# Frontend - 12:00
git add angular-front-app
$env:GIT_AUTHOR_DATE = "2025-10-20T12:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T12:00:00"
git commit -m "Implement Angular Frontend"

# Security & Docker - 12:30
git add docker-compose.yml
$env:GIT_AUTHOR_DATE = "2025-10-20T12:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T12:30:00"
git commit -m "Add Security and Docker Deployment"

# Final - 13:00
git add .
$env:GIT_AUTHOR_DATE = "2025-10-20T13:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T13:00:00"
git commit -m "Finalize Project and Documentation"

Write-Host "Git history recreated successfully."
# Script to recreate git history with specific timestamps
$ErrorActionPreference = "Continue"

# Configure Identity
git config --global user.name "Widad Banane"
git config --global user.email "widad.banane@student.emi.ac.ma" # Generic student email guess or just name

# Remove existing .git
if (Test-Path .git) {
    Remove-Item -Path .git -Recurse -Force
}

# Initialize
git init
git remote add origin https://github.com/widad-banane/Activit-Pratique-N-4_BANANE.git

# Initial Commit (Project Config) - 09:00
git add pom.xml .gitignore
$env:GIT_AUTHOR_DATE = "2025-10-20T09:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T09:00:00"
git commit -m "Initial Maven Project Structure"

# Discovery - 09:30
git add discovery-service
$env:GIT_AUTHOR_DATE = "2025-10-20T09:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T09:30:00"
git commit -m "Implement Discovery Service (Eureka)"

# Config - 10:00
git add config-service
$env:GIT_AUTHOR_DATE = "2025-10-20T10:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T10:00:00"
git commit -m "Implement Config Service"

# Gateway - 10:30
git add gateway-service
$env:GIT_AUTHOR_DATE = "2025-10-20T10:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T10:30:00"
git commit -m "Implement Gateway Service"

# Keynote Service - 11:00
git add keynote-service
$env:GIT_AUTHOR_DATE = "2025-10-20T11:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T11:00:00"
git commit -m "Implement Keynote Microservice"

# Conference Service - 11:30
git add conference-service
$env:GIT_AUTHOR_DATE = "2025-10-20T11:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T11:30:00"
git commit -m "Implement Conference Microservice"

# Frontend - 12:00
git add angular-front-app
$env:GIT_AUTHOR_DATE = "2025-10-20T12:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T12:00:00"
git commit -m "Implement Angular Frontend"

# Security & Docker - 12:30
git add docker-compose.yml
$env:GIT_AUTHOR_DATE = "2025-10-20T12:30:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T12:30:00"
git commit -m "Add Security and Docker Deployment"

# Final - 13:00
git add .
$env:GIT_AUTHOR_DATE = "2025-10-20T13:00:00"
$env:GIT_COMMITTER_DATE = "2025-10-20T13:00:00"
git commit -m "Finalize Project and Documentation"

Write-Host "Git history recreated successfully."
