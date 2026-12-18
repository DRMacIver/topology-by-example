---
name: 'Locally arc connected spaces are locally injectively path connected'
kind: implication
hypotheses: [locally-arc-connected]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.local_arc
---
## Statement

Locally arc connected spaces are locally injectively path connected.

## Proof

Each arc connected basic open set is injectively path connected,
since every embedding is continuous and injective. $\blacksquare$
