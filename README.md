# Game Recovery Toolchain

Public control repository for external game recovery and decompilation tools used as local references.

This repo does not vendor third-party source code or binaries. It records upstream projects, mirrors/forks, pinned versions, release assets, checksums, and bootstrap scripts so the toolchain remains reproducible if upstream projects move or disappear.

## Policy

- Third-party source code stays in dedicated forks under `faizlee-labs`.
- This control repo stores manifests, scripts, checksums, and documentation.
- Downloaded binaries go under local `downloads/` and are not committed.
- Decompiled game code, assets, encryption keys, and recovered output are not committed.
- Missing or unknown license metadata must be treated as review-required before redistribution.

## Current Godot Recovery Tools

| Tool | Upstream | Mirror |
| --- | --- | --- |
| GDRETools / gdsdecomp | https://github.com/GDRETools/gdsdecomp | https://github.com/faizlee-labs/gdsdecomp |
| KeyDot | https://github.com/Titoot/KeyDot | https://github.com/faizlee-labs/KeyDot |
| Godot-AES-key-extractor | https://github.com/Vealending/Godot-AES-key-extractor | https://github.com/faizlee-labs/Godot-AES-key-extractor |
| gdke | https://github.com/char-ptr/gdke | https://github.com/faizlee-labs/gdke |
| godot-key-extract | https://github.com/char-ptr/godot-key-extract | https://github.com/faizlee-labs/godot-key-extract |

## Usage

```powershell
powershell -ExecutionPolicy Bypass -File scripts/bootstrap.ps1
powershell -ExecutionPolicy Bypass -File scripts/verify.ps1
```

See `docs/godot-recovery.md` for the Godot PCK / GDEC workflow.

