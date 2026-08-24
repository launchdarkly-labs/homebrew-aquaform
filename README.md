# Homebrew Tap for Aquaform

Aquaform moved to `launchdarkly/dev-tools`. Homebrew reads this tap's
`tap_migrations.json` and migrates existing installations during update:

```bash
brew update
brew upgrade aquaform
```

## New Installations

```bash
brew install launchdarkly/dev-tools/aquaform
```

[Aquaform](https://github.com/launchdarkly/aquaform) explains, proves, and
coordinates Terraform changes across repositories.
