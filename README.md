# Ergohaven Homebrew tap

Install Entropy on macOS with Homebrew:

```sh
brew install --cask ergohaven/tap/entropy
```

Homebrew selects the DMG for Apple Silicon or Intel and installs `Entropy.app`
in Applications. The cask uses the same files as the public Entropy release.

## Updates

Quit Entropy with **⌘Q**, then run:

```sh
brew update
brew upgrade --cask ergohaven/tap/entropy
```

To uninstall the app:

```sh
brew uninstall --cask ergohaven/tap/entropy
```

The cask does not delete layouts or settings, modify macOS permissions, or
remove quarantine. Entropy is self-signed, not Apple-notarized. If macOS blocks
the first launch, open **System Settings → Privacy & Security**, choose
**Open Anyway**, and confirm. See Entropy's README for Text Expander permissions.

## Maintenance

The Entropy repository owns `scripts/update_homebrew.py` and the cask template.
Its release publisher updates `Casks/entropy.rb` only after the stable release
has been published and its public downloads verified. Drafts, prereleases,
source pushes and release preparation do not update this tap.

The updater downloads both public DMGs and `SHA256SUMS.txt`, checks their actual
bytes against the GitHub digests and published checksums, then writes the cask
with fixed version, architecture-specific URL and SHA-256. It refuses older or
same-version replacement files and concurrent cask edits. Updates use
`kissetfall <j@ergohaven.xyz>` as author and committer and require that GitHub
account as the authenticated actor.

The existing Entropy `ERGOHAVEN_RELEASE_TOKEN` secret must have Contents write
access to this repository as well as its existing release access. Do not add
credentials to this tap. If a tap update fails after publication, the Entropy
release remains public; the failed step must be repaired without rebuilding or
republishing the app.

From a checkout of `ergohaven/entropy`, using the authorized account, retry only
the tap update for the current stable Latest release:

```sh
python3 scripts/update_homebrew.py --tag v0.7 --publish
```

Replace `v0.7` with that release's actual tag. For a read-only rehearsal, use
`--output /path/to/new/entropy.rb` instead of `--publish`; the output path must
not exist. A repeated publish of an identical cask does not create a commit.
