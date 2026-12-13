---
name: 'Spaces locally connected by embedded arcs are locally arc connected'
kind: implication
hypotheses: [locally-embedded-arc-connected]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.local_arc
---
## Statement

Spaces locally connected by embedded arcs are locally arc connected.

## Proof

Each basic open set connected by embedded arcs is arc connected,
since every embedding is continuous and injective. $\blacksquare$
