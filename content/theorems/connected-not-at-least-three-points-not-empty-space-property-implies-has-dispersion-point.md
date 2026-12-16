---
name: 'Dispersion points in spaces with at most two points'
kind: implication
hypotheses: [connected, ~at-least-three-points, ~empty-space-property]
conclusion: has-dispersion-point
status: lean
lean: TopologyByExample.SmallCardinalities.dispersion
cross_ids:
  pi-base: [T000429]
---
## Statement

Every nonempty connected space with fewer than three points has a dispersion point.

## Proof

Removing any point leaves at most one point, hence a totally disconnected subspace.
$\blacksquare$
