# Configuration

RansomGuard can run with command-line flags only. A local config file is optional.

## Example Config

Copy the safe example file when local defaults are useful:

`ash
cp config/config.example.env config/config.env
`

config/config.env is intentionally ignored by Git. Keep real paths, remotes, webhook URLs, and credentials out of version control.

## Common Settings

- LOG_LEVEL: logging level such as INFO or DEBUG.
- ALLOW_ROOT: set to 1 only when root execution is required and understood.
- DEFAULT_OUTPUT_DIR: local output directory used by some workflows.
- Tool-specific values should use placeholders in committed examples.

## Dependency Notes

Dependencies are checked at runtime. Install optional tools such as OpenSSL, rclone, ssh-keygen, or network utilities through your operating system package manager when the selected workflow needs them.
