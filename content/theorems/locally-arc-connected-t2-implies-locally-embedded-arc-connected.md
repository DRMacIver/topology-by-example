---
name: 'Locally arc connected Hausdorff spaces are locally connected by embedded arcs'
kind: implication
hypotheses: [locally-arc-connected, t2]
conclusion: locally-embedded-arc-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.of_local_arc
---
## Statement

Locally arc connected Hausdorff spaces are locally connected by embedded arcs.

## Proof

Every basic arc connected open set is itself Hausdorff. Each injective
path in it is an embedding, since it takes closed sets to compact sets
and these are closed. $\blacksquare$
