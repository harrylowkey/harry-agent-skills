# Harry's Agent Skills

Personal AI agent skills for Claude Code, tailored to my stack:

- **Languages**: TypeScript, Python
- **Frameworks**: NestJS, FastAPI
- **Infrastructure**: AWS, Docker, Kubernetes
- **Database**: PostgreSQL (TypeORM/Prisma, SQLAlchemy)

## Skills (10)

| Skill | Description |
|-------|-------------|
| `code-review` | Review TS/Python code for bugs, security, maintainability — NestJS/FastAPI patterns |
| `architect` | Design microservices with NestJS/FastAPI on AWS/K8s |
| `debug` | Debug NestJS/FastAPI services, Docker containers, K8s pods |
| `test-writer` | Write tests with Jest/supertest (NestJS) and Pytest/httpx (FastAPI) |
| `db-design` | Design Postgres schemas with TypeORM/Prisma/SQLAlchemy |
| `devops` | AWS infrastructure, Dockerfiles, K8s manifests, CI/CD |
| `security-review` | OWASP review for NestJS/FastAPI, container & IAM security |
| `api-design` | REST APIs with NestJS controllers and FastAPI routers, OpenAPI |
| `performance` | Profile Node.js event loop, Python async, query optimization, K8s tuning |
| `refactor` | Refactor NestJS modules and FastAPI routers safely |

## Sync

```bash
# Sync new skills to Claude Code (global)
./sync.sh

# Sync to a specific project (workspace)
./sync.sh --scope workspace
```

> Only adds new skills — existing skills in the target are not overwritten.

## Usage

In Claude Code, invoke skills with:
```
/code-review
/architect
/debug
/test-writer
/db-design
/devops
/security-review
/api-design
/performance
/refactor
```

## Structure

Each skill follows the format:
```
skills/
  skill-name/
    SKILL.md    # Skill definition with YAML frontmatter
```

## Customization

Edit any `SKILL.md` to adapt to your specific needs. The YAML frontmatter must include:
```yaml
---
name: skill-name        # Must match directory name
description: Short description of what the skill does
---
```
