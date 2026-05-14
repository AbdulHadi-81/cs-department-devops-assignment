# Lab Assignment 3+4 Submission Details

## Student Information

| Sr # | Name | Roll Number | Role Assigned | Workflow | Web Page Created |
| --- | --- | --- | --- | --- | --- |
| 1 | Abdul Hadi | FA23-BCS-012 | Team Lead | Git Flow, CI/CD, Docker, Render Environments | Home Page |

## Repository and Environment URLs

Fill these after pushing the project to GitHub and creating Render services:

| Required Field | Value |
| --- | --- |
| Group Repository URL | `PASTE_PUBLIC_GITHUB_REPOSITORY_URL_HERE` |
| Production Environment Website URL | `PASTE_RENDER_PRODUCTION_URL_HERE` |
| QA Environment Website URL | `PASTE_RENDER_STAGING_URL_HERE` |
| Development Environment Website URL | `PASTE_RENDER_DEVELOPMENT_URL_HERE` |

## Completed Requirements

| Requirement | Status |
| --- | --- |
| Public GitHub repository ready | Prepared locally; push to GitHub required |
| Git Flow branches | Use `develop`, `release`, and `production` |
| Static website pages | Completed |
| Home page assigned to Abdul Hadi | Completed |
| Dockerfile for static website | Completed |
| Separate CI workflows | Completed |
| Separate CD workflows | Completed |
| Three GitHub Environments | Configure in GitHub settings |
| Render environment secrets | Add deploy hook URLs as environment secrets |

## Commands to Create Branches

Run these after creating the GitHub repository:

```bash
git branch develop
git branch release
git branch production
git push -u origin develop
git push -u origin release
git push -u origin production
```

## Required GitHub Environment Secret

Add the same secret name separately inside each GitHub environment:

```text
RENDER_DEPLOY_HOOK_URL
```

The value must be different for development, staging, and production because each Render service has its own deploy hook.

