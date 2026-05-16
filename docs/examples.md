# Examples

## Basic Dry Run

`ash
ransomguard --watch ./data --threshold 100 --dry-run
`

## Help And Version

`ash
ransomguard --help
ransomguard --version
`

## With Config

`ash
cp config/config.example.env config/config.env
ransomguard --config config/config.env --dry-run
`

Use disposable test paths while learning the tool. Avoid pointing early test runs at important production data.
