# Homebrew tap for HTTPWall

The HTTPWall script for Homebrew on Linux (x86_64 and arm64). HTTPWall is a Linux server product: there is no
macOS build.

```sh
brew install httpwall/tap/httpwall
httpwall --version
```

The formula installs the static release build from get.httpwall.com, checked by its SHA-256. For a server, the
packages from the signed repositories (`curl -fsSL https://get.httpwall.com | sh`) also add the services.

The script is freeware under its EULA.
