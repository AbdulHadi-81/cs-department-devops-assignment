# Computer Science Department Website

Static departmental website prepared for **DevOps for Cloud Computing Lab Assignment 3+4**.

## Student Details

| Field | Value |
| --- | --- |
| Name | Abdul Hadi |
| Roll Number | FA23-BCS-012 |
| Role Assigned | Team Lead |
| Web Page Created | Home Page |

## Website Pages

- `index.html` - Department overview, mission, highlights, and navigation
- `courses.html` - Offered courses with descriptions and semester availability
- `faculty.html` - Faculty profiles, designations, specializations, and office hours
- `admissions.html` - Admission criteria, steps, deadlines, and programs
- `contact.html` - Department details, office hours, and contact form

## Local Run

Open `index.html` directly in a browser, or run with Docker:

```bash
docker build -t cs-department-site .
docker run --rm -p 8080:80 cs-department-site
```

Then visit:

```text
http://localhost:8080
```

## Quality Checks

```bash
npm install
npm run lint
docker build -t cs-department-site .
```

## Git Flow

The repository should use these branches:

| Branch | Purpose | Environment |
| --- | --- | --- |
| `develop` | Active development integration | Development |
| `release` | QA and staging validation | Staging/QA |
| `production` | Production-ready release | Production |

Recommended flow:

1. Create feature branches from `develop`.
2. Merge completed work into `develop`.
3. Promote stable work from `develop` to `release`.
4. Promote approved release work from `release` to `production`.

## GitHub Environments

Create these GitHub environments in repository settings:

- `development`
- `staging`
- `production`

Each environment should contain this secret:

```text
RENDER_DEPLOY_HOOK_URL
```

Use a different Render deploy hook URL for each environment.

## CI/CD Pipelines

This project includes separate workflow files for each environment:

| Environment | CI Workflow | CD Workflow | Trigger Branch |
| --- | --- | --- | --- |
| Development | `.github/workflows/ci-development.yml` | `.github/workflows/cd-development.yml` | `develop` |
| Staging/QA | `.github/workflows/ci-staging.yml` | `.github/workflows/cd-staging.yml` | `release` |
| Production | `.github/workflows/ci-production.yml` | `.github/workflows/cd-production.yml` | `production` |

CI performs:

- HTML linting
- CSS linting
- Docker image build

CD performs:

- Render deployment through the environment-specific deploy hook secret

## Render Deployment

Create three separate Render Web Services from the same public GitHub repository:

| Render Service | Branch |
| --- | --- |
| `cs-department-development` | `develop` |
| `cs-department-staging` | `release` |
| `cs-department-production` | `production` |

Use Docker as the runtime. Render will build the included `Dockerfile`.

