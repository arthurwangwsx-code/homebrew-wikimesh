# WikiMesh Skill 0.7.0

[Download the Skill](https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.7.0/wikimesh-0.7.0.zip) · [SHA-256 file](https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.7.0/wikimesh-0.7.0.zip.sha256)

Use Node.js 22+ to check a Markdown knowledge base offline. The ZIP contains one Skill, five optional template packs and a bundled JavaScript checker. Git is optional. No daemon, Rust, npm install or global wk required.

Download both assets to a clean folder. Verify the ZIP, extract it, then verify its contents.

```sh
shasum -a 256 -c wikimesh-0.7.0.zip.sha256
unzip -q wikimesh-0.7.0.zip
(cd wikimesh && shasum -a 256 -c SHA256SUMS && node scripts/check.mjs --version)
```

Place the entire `wikimesh` folder in your agent's skills directory, following the host's local policy. Reload the host. For a direct check from the extracted folder, run `node scripts/check.mjs /path/to/notes --json`. Structure checks cannot verify factual accuracy.

ZIP SHA-256 `b9a8fd9a282a11720908b364cfb6b6764b0a7e4658b81254cd02de5ffa09ce2c`

The Homebrew formula still installs the legacy 0.5.1 CLI. The Skill is distributed separately. Use the ZIP above instead of GitHub's automatic source archives.

---

# Legacy CLI 0.5.1

Local Markdown search and graph queries for macOS and Linux. The CLI and local daemon ship as one binary. No Rust installation or online account is required at runtime.

## Upgrading to 0.5

Stop each existing daemon with the old CLI before upgrading. Protocol 3 requires matching clients and daemons. The default now reads Markdown only. Directory metadata, facets and custom relations require an explicit model. Validate older models against engine 0.5 in a separate WK_HOME before switching.

New registrations discover a trusted root's `.wikimesh/model.yaml`. To keep the model outside the indexed directory, use `wk vault add notes /path/to/data --template /path/to/model.yaml`. Check the model with `wk template check /path/to/model.yaml`. Inspect active mappings with `wk template info --json` and read named parts with `wk read ID --part ROLE`.

## Homebrew

```sh
brew install arthurwangwsx-code/wikimesh/wikimesh
wk --version
```

To try it with a directory you control, replace the example path below. The default model is built in. Use a dedicated directory containing only files you want indexed.

```sh
wk vault add notes "$HOME/notes"
wk start
wk --vault notes stats
wk --vault notes map --budget 2000
wk --vault notes map --roots --relation links_to
wk --vault notes search "example"
wk stop
```

Stop your instance before upgrading or uninstalling.

```sh
brew update
brew upgrade arthurwangwsx-code/wikimesh/wikimesh
wk start
```

```sh
wk stop
brew uninstall arthurwangwsx-code/wikimesh/wikimesh
```

Uninstalling leaves your registered directories and local settings intact. Use `wk vault remove notes` to unregister a directory without deleting it. The default state directory is `~/.wikimesh`. Multiple clients sharing a state directory use the same daemon.

## Standalone

Download the matching archive and SHA256SUMS from [Releases](https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases). Use macos-arm64 for Apple Silicon, macos-x86_64 for Intel Macs, linux-arm64 for AArch64 Linux or linux-x86_64 for x86-64 Linux.

Example for Apple Silicon, from a fresh download directory with no existing wk file, after checking the release and publisher:

```sh
pkg=wikimesh-0.5.1-macos-arm64.tar.gz
grep -F "  $pkg" SHA256SUMS | shasum -a 256 -c - && tar -xzf "$pkg" wk && ./wk --version
```

Use `sha256sum -c -` on Linux. The standalone archive contains only wk. Keep it on your PATH and remove that file to uninstall. Checksums verify download integrity. The macOS binaries are not Developer ID notarized. Follow your device policy.

Support: arthur.wang.wsx@gmail.com

## Output in 0.5

Queries default to compact text. For automation, pass `--json` or `--format json`. Use `--detail brief` for navigation or `--detail full` for all fields. Markdown is available with `--format markdown`. Only map supports Mermaid. Plain read returns the source verbatim. Existing models declaring `^0.3` remain supported. Restart the daemon on upgrade.

## Offline authoring checks

Run `wk inspect` and `wk check` in the vault root without registration. To review a change, save `wk snapshot --json` to a new private file outside the vault before editing, then run `wk diff /path/to/baseline.json`. Use `wk affected ID` before renaming a document. Existing literal `^0.4` models remain supported. Optional scenario packages and AI skills are separate from the binary.

## Evidence in 0.5.1

Use `wk evidence ID` for verified source text and incident edges in one response. Use `--links-only` to skip bodies. Omitting IDs is allowed for up to four indexed nodes. Check truncation before relying on the result.
