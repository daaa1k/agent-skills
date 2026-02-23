# agent-skills

A collection of reusable agent skills compatible with the [skills CLI](https://github.com/vercel-labs/skills) (`npx skills`). New skills will be added over time as development workflows are standardized.

## Structure

```
skills/
└── <skill-name>/
    ├── SKILL.md        # Skill metadata (frontmatter) and summary
    ├── AGENTS.md       # Full skill instructions for agents
    └── assets/         # Template files and supporting resources
```

## Skills

### [`cdk-project-scaffold`](skills/cdk-project-scaffold/SKILL.md)

Scaffolds a new AWS CDK project with a standardized TypeScript toolchain.

**Triggers:** "create CDK project", "scaffold CDK", "new CDK project", "initialize CDK"

**Toolchain:**

| Tool | Role |
|------|------|
| mise | Runtime version management (Node, pnpm, AWS CLI) |
| pnpm | Package manager |
| TypeScript | Type-safe development (ES2020 / NodeNext) |
| oxlint / oxfmt | Fast Rust-based linter and formatter |
| vitest | Unit testing |
| knip | Unused code and dependency detection |
| prek | Pre-commit hook manager |
| aws-cdk | AWS CDK framework v2 |

**Parameters:**

| Parameter | Required | Default |
|-----------|----------|---------|
| `PROJECT_NAME` | Yes | — |
| `AWS_REGION` | No | `us-east-1` |

## Installation

Install a skill into your project using the skills CLI:

```bash
npx skills add daaa1k/agent-skills@cdk-project-scaffold
```

Or install all skills globally:

```bash
npx skills add daaa1k/agent-skills -g
```

## Adding a New Skill

1. Create a directory under `skills/<skill-name>/`
2. Write `SKILL.md` with YAML frontmatter:
   ```yaml
   ---
   name: your-skill-name
   description: Short description of what this skill does.
   license: MIT
   metadata:
     author: your-name
     version: "1.0.0"
   ---
   ```
3. Write `AGENTS.md` with the full skill instructions for agents
4. Add any template files or assets under `assets/`
5. Update this README with the new skill entry
