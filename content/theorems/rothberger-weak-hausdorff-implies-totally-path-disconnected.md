---
name: 'Paths in weak Hausdorff Rothberger spaces'
kind: implication
hypotheses: [rothberger, weak-hausdorff]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.no_paths_rothberger
cross_ids:
  pi-base: [T000587]
---
## Statement

Every weak Hausdorff Rothberger space is totally path disconnected.

## Proof

A path between distinct points would give a closed copy of the unit
interval by [erasing loops](path-connected-weak-hausdorff-implies-embedded-arc-connected.md)
in its Hausdorff image. Closed subspaces inherit the Rothberger property,
whereas the interval fails it. Indeed, cover the interval at each stage
by intervals whose lengths are bounded by a positive number chosen for
that stage, with the bounds summing to less than one. No selection of
one interval at each stage can cover the unit interval.
$\blacksquare$
