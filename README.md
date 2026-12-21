# homebrew-tap

Homebrew formulas for the [Elsefind CLI](https://github.com/elsefind/elsefind-cli) and the [dir2mcp server](https://github.com/elsefind/dir2mcp).

## Install

```sh
brew tap elsefind/tap
brew trust elsefind/tap
```

The `brew trust` step is required. Homebrew 6 and later refuse to load formulae
from an untrusted third-party tap, and `brew install elsefind/tap/dir2mcp` reads
the sibling `dir2mcp-full` formula while resolving, so **the lean install fails
too** without it (#42). Older Homebrew has no `trust` subcommand and needs
nothing here.

To search three sample archives on your computer, run

```sh
brew install elsefind/tap/elsefind
elsefind demo
```

This installs the Elsefind CLI, the lean `dir2mcp` server and Python 3.
Open the local URL printed by the demo. Press Ctrl-C to stop the servers
and delete the temporary data. For an automated check, run `elsefind demo --check`.

To install just the lean MCP server, run

```sh
brew install dir2mcp
```

Install the full runtime with bundled Docling dependencies:

```sh
brew install dir2mcp-full
```

### Choosing a track

`dir2mcp` and `dir2mcp-full` both provide the `dir2mcp` command, so they conflict
and cannot be linked at the same time. Installing one over the other fails until
the first is unlinked (#43):

```sh
brew unlink dir2mcp && brew install dir2mcp-full   # lean  -> full
brew unlink dir2mcp-full && brew install dir2mcp   # full  -> lean
```

`brew unlink` keeps the other version on disk, so switching back is fast. Use
`brew uninstall` instead if you want the space returned.

**The full track is large** (#45). Measured on the released 0.10.0:

| Platform | Installed size | Files | Install time |
| --- | --- | --- | --- |
| macOS 26 arm64 | 1.1 GB | 38,718 | ~4m30s |
| Linux x86_64 | 6.3 GB | 39,137 | ~3m20s |

Both numbers are the same tree; Linux carries much larger native wheels. The
bulk is an isolated Python 3.12 environment with docling, torch, torchvision,
scipy and shapely. Choose the lean track unless you need document extraction.

The historical `dirstral` formula installs the pre-split terminal client.
To install the older client, run

```sh
brew install dirstral
```

### The Linux sandbox warning

Installing on Linux may print:

```
Warning: Sandbox unavailable: building without sandboxing!
```

This is a property of the host, not of these formulae, and the install is
otherwise unaffected (#44). Homebrew's Linux build sandbox runs through rootless
Bubblewrap, which needs unprivileged user namespaces. Several distributions
restrict those by default, so the sandbox cannot start even with `bubblewrap`
installed. Our own CI hits the same limit on GitHub-hosted runners and sets
`HOMEBREW_NO_SANDBOX_LINUX=1` for that reason.

To see whether your host allows them:

```sh
sysctl kernel.unprivileged_userns_clone 2>/dev/null
sysctl kernel.apparmor_restrict_unprivileged_userns 2>/dev/null
unshare --user --map-root-user true && echo "user namespaces work"
```

The last command is the one that matters: if it fails, Bubblewrap cannot start
and the warning is expected. Whether to relax that restriction is a decision
about your host's security posture, so we do not recommend a setting here. To
silence the warning without changing anything, set `HOMEBREW_NO_SANDBOX_LINUX=1`
and accept that the build is unsandboxed either way.

## Upgrade

```sh
brew upgrade elsefind
brew upgrade dir2mcp
brew upgrade dirstral
```

## Formulas

| Formula | Description |
|---------|-------------|
| `elsefind` | Search across independent archives and launch the three-archive demo. |
| `dir2mcp` | Index any local directory and serve it as a private MCP knowledge server with RAG, citations, and optional x402 payment gating. |
| `dir2mcp-full` | Full runtime variant of `dir2mcp` that bundles an isolated Python Docling environment for document ingestion. |
| `dirstral` | Interactive TUI client for dir2mcp knowledge bases. |

## Source

Download releases and checksums from [elsefind-cli](https://github.com/elsefind/elsefind-cli/releases) and [dir2mcp](https://github.com/elsefind/dir2mcp/releases).
