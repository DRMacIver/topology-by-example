# Companion Works

This directory holds **companion monographs** to the *Topology by Example*
series—standalone, formally verified works providing shared mathematical
foundations that support multiple numbered volumes.

The former companion work *Set Theory by Example* has been subsumed and
replaced by **Volume 5**, [*Set-Theoretic Universes for Topology*](../05-set-theoretic-universes-for-topology/).

## Conventions

- Every companion monograph lives in its own subdirectory
  `monographs/companions/<slug>/` with a `monograph.yaml` carrying
  `status: companion`, no `volume` field, an explicit SemVer version
  (`MAJOR.MINOR.PATCH`), and an ISO date (`YYYY-MM-DD`).
- Companion works are versioned, Lean-verified, and compiled alongside the
  numbered series volumes by `monographs/build.py`.
