# Working efficiently
Flutter in app, Worker in backend, Python imports in scripts. Validate each affected layer.
- Consult PROJECT_MAP.md only as needed. Start with git status --short, scoped git diff (include staged and untracked work) and targeted searches. Expand to dependencies and tests as needed. Skip unrelated generated files and large data.
- For noisy checks use bash .github/brief.sh <command> from root. Inspect full diagnostics when needed. Reuse results only for unchanged inputs and equivalent environments.
- Keep edits focused. Review the diff, run required checks and broaden for risk. Report changes, verification and gaps briefly. Avoid duplicate deploys.
