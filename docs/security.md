# Security Notes

RansomGuard is defensive-only and should be used only on systems and files you are authorized to manage.

## What The Tool Avoids

- Credential theft.
- Private key disclosure.
- Browser cookie collection.
- Persistence or evasion behavior.
- Destructive default actions.
- Automatic dependency installation.

## Operator Responsibilities

- Review commands before running them.
- Use dry-run mode first.
- Keep real configuration untracked.
- Protect generated reports, archives, and checksums.
- Rotate any credential that may have been exposed.
