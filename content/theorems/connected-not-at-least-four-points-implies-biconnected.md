---
name: 'Connected spaces with at most three points are biconnected'
kind: implication
hypotheses: [connected, ~at-least-four-points]
conclusion: biconnected
status: lean
lean: TopologyByExample.SmallCardinalities.biconnected
cross_ids:
  pi-base: [T000433]
---
## Statement

Every connected space with fewer than four points is biconnected.

## Proof

In any partition into two sets at least one part has at most one point.
$\blacksquare$
