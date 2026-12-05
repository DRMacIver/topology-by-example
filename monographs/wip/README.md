# Work-in-Progress Monographs

This directory holds **work-in-progress (WIP) monographs** that have not been
assigned a permanent volume number in the *Topology by Example* series.

## Conventions

- Every WIP monograph lives in its own subdirectory `monographs/wip/<slug>/`
  with a `monograph.yaml` carrying `status: wip`, no `volume` field, an explicit
  SemVer version (`0.x.y`), and an ISO date (`YYYY-MM-DD`).
- Titles follow the form **Topology by Example WIP: \<Topic\>** (for example,
  *Topology by Example WIP: Other Properties*).
- Unlike numbered series volumes, WIP monographs carry no stability promise:
  they are expected to be split apart, merged together, rewritten, or
  deprecated as the underlying classifications evolve rather than graduating
  mechanically into a single numbered volume.
