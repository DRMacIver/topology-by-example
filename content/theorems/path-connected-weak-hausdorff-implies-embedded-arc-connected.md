---
name: 'Embedded arcs in weak Hausdorff spaces'
kind: implication
hypotheses: [path-connected, weak-hausdorff]
conclusion: embedded-arc-connected
status: lean
lean: TopologyByExample.embedded_of_weak
cross_ids:
  pi-base: [T000240]
---
## Statement

Every path connected weak Hausdorff space is connected by embedded arcs.

## Proof

The image of a path in a weak Hausdorff space is Hausdorff, so between
distinct endpoints we can erase loops to obtain an injective path.
The resulting map is closed, since each closed subset of the interval
is compact Hausdorff and therefore has closed image. Hence it is an embedding.
$\blacksquare$
