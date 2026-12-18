---
name: 'Locally injectively path connected Hausdorff spaces are locally arc connected'
kind: implication
hypotheses: [locally-injectively-path-connected, t2]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.of_local_arc
---
## Statement

Locally injectively path connected Hausdorff spaces are locally arc connected.

## Proof

Every basic injectively path connected open set is itself Hausdorff. Each injective
path in it is an embedding, since it takes closed sets to compact sets
and these are closed. $\blacksquare$
