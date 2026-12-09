# Companion Works

This directory holds **companion monographs** to the *Topology by Example*
series—standalone, formally verified works providing shared mathematical
foundations (such as set-theoretic forcing, large cardinals, and independence
proofs) that support multiple numbered volumes.

## Conventions

- Every companion monograph lives in its own subdirectory
  `monographs/companions/<slug>/` with a `monograph.yaml` carrying
  `status: companion`, no `volume` field, an explicit SemVer version
  (`MAJOR.MINOR.PATCH`), and an ISO date (`YYYY-MM-DD`).
- Companion works are versioned, Lean-verified, and compiled alongside the
  numbered series volumes by `monographs/build.py`.
