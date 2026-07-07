# Godot PCK / GDEC Recovery Toolchain

This document records the reusable tool setup for Godot external reference recovery. Project-specific recovery steps should stay in the target project's SOP.

## Tool Order

1. Use `gdsdecomp` / GDRETools to list and recover a PCK.
2. If scripts remain as `.gde`, use `KeyDot` or a static extractor to find candidate keys.
3. Validate candidate keys against the GDEC header MD5 before claiming success.
4. If validation fails, inspect the exported executable for custom key transforms in `FileAccessEncrypted::open_and_parse`.
5. Re-run GDRETools with the verified effective key.

## Local Bootstrap

```powershell
powershell -ExecutionPolicy Bypass -File scripts/bootstrap.ps1
powershell -ExecutionPolicy Bypass -File scripts/verify.ps1
```

Downloaded tools are stored in `downloads/` and must remain untracked.

## Boundary

- This repo is for toolchain reproducibility, not for recovered game code.
- Do not commit encryption keys.
- Do not commit recovered scripts, scenes, textures, or third-party binaries.
- Respect each upstream license before redistributing assets or copying code.

## FarmGodot Reference

FarmGodot SOP:

- `docs/sops/sop-035-external-godot-reference-recovery.md`

Verified reference case:

- `Backpack Battles`, local output `E:\work\project\packBattle`

