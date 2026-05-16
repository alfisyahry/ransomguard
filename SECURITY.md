# Security Policy

## Supported Versions

This project is an early-version utility. Security fixes are applied to the current main branch.

## Defensive-Use Statement

RansomGuard is intended only for defensive administration, backup, verification, local audit, and authorized incident response workflows. Do not use it against systems, files, accounts, or networks you do not own or have permission to manage.

## Data Handling

- The tool operates locally unless the user explicitly configures a remote workflow.
- It should not collect passwords, private keys, browser cookies, or unrelated credential material.
- Reports and backup artifacts may contain sensitive metadata or file contents depending on user input.
- Store generated artifacts in protected locations and remove them when no longer needed.

## Secrets Handling

- Do not commit real .env files, rclone configuration, API tokens, passwords, private keys, certificates, or production paths.
- Use config/config.example.env only as a safe template.
- Keep real configuration in untracked local files.
- Rotate any secret that may have been committed or exposed.

## Reporting Vulnerabilities

Open a GitHub issue with a clear description of the risk, affected command path, and safe reproduction steps. Do not include real secrets, private keys, production data, or exploit material in public reports.

## Safe Usage Guidelines

- Run --dry-run first.
- Test with disposable files before using important data.
- Read the command help and documentation before enabling remote transfer or deletion behavior.
- Review generated reports and artifacts before sharing them.
- Keep dependencies updated through your operating system package manager.

## Known Risks

- Incorrect paths can target the wrong data if operator input is wrong.
- Backup archives and reports can contain sensitive data.
- Remote copy behavior depends on local rclone configuration.
- Early versions may have limited edge-case handling.
