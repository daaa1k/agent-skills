# agent-skills

A collection of reusable Claude Code agent skills. New skills will be added over time as development workflows are standardized.

## Structure

```
.agents/
└── skills/
    └── <skill-name>/
        ├── SKILL.md        # Skill definition (frontmatter + instructions)
        └── assets/         # Template files and supporting resources
```

## Skills

### [`cdk-project-scaffold`](.agents/skills/cdk-project-scaffold/SKILL.md)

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

Copy or symlink the `.agents/` directory into your project, or reference individual skill files as needed for your Claude Code setup.

## Adding a New Skill

1. Create a directory under `.agents/skills/<skill-name>/`
2. Write `SKILL.md` with a YAML frontmatter block:
   ```yaml
   ---
   name: your-skill-name
   description: Short description of what this skill does.
   triggers:
     - "trigger phrase one"
     - "trigger phrase two"
   ---
   ```
3. Add any template files or assets under `assets/`
4. Update this README with the new skill entry
