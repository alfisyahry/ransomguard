# Contributing

Thank you for considering a contribution to RansomGuard.

## How To Contribute

- Open an issue for bugs, documentation gaps, and small feature proposals.
- Keep changes focused and easy to review.
- Preserve the defensive-only scope of the project.
- Avoid adding large dependencies unless there is a clear maintenance benefit.

## Development Setup

`ash
git clone https://github.com/alfisyahry/ransomguard.git
cd ransomguard
chmod +x install.sh uninstall.sh bin/ransomguard tests/*.sh examples/*.sh
`

Optional tools:

- shellcheck for shell linting.
- ash for syntax checks and tests.

## Code Style

- Use Bash with clear functions and readable control flow.
- Prefer set -Eeuo pipefail for executable scripts when appropriate.
- Quote variables unless word splitting is intentional.
- Validate paths before file operations.
- Keep logging clear and avoid printing sensitive values.
- Keep examples safe by default.

## Testing

Run syntax checks:

`ash
bash -n install.sh
bash -n uninstall.sh
find . -name "*.sh" -print0 | xargs -0 -I {} bash -n "{}"
`

Run project tests:

`ash
find tests -name "smoke-test.sh" -exec bash {} \;
find tests -name "safety-test.sh" -exec bash {} \;
`

If available, run:

`ash
shellcheck $(find . -name "*.sh")
`

## Pull Request Checklist

- [ ] The change is defensive-only.
- [ ] Documentation is updated when behavior changes.
- [ ] Example configuration contains only placeholder values.
- [ ] No secrets, tokens, private keys, dumps, or real local config files are included.
- [ ] Shell syntax checks pass.
- [ ] Smoke and safety tests pass or the limitation is documented.

## Security Contribution Rules

Do not contribute exploit code, credential collection, persistence, evasion, destructive defaults, or instructions for unauthorized activity. Security-related contributions must improve defensive behavior, safety validation, documentation, or test coverage.
