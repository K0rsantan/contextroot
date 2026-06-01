# Security And Privacy

ContextRoot is meant to store working context, not sensitive data.

## Do Store

- Stable project preferences.
- Repeatable workflows.
- Folder ownership and routing rules.
- Validation steps.
- Non-sensitive lessons from previous work.

## Do Not Store

- API keys, passwords, tokens, or credentials.
- Private customer data.
- Personal identifiers that do not need to be part of the workflow.
- One-off chat details that will not help future work.
- Proprietary business logic in public templates.

## Publishing Guidance

Before publishing a ContextRoot workspace:

1. Review every root instruction file.
2. Review every `.agent/` file.
3. Remove personal paths, account names, customer names, and private process details.
4. Publish templates and examples instead of live operating folders.
