---
name: 'Spaces locally connected by embedded arcs are $T_1$'
kind: implication
hypotheses: [locally-embedded-arc-connected]
conclusion: t1
status: lean
lean: TopologyByExample.EmbeddedArcs.local_t1
---
## Statement

Spaces locally connected by embedded arcs are $T_1$.

## Proof

For distinct points $x,y$, take an open neighbourhood of $x$ connected
by embedded arcs. If it contains $y$, an arc in it from $x$ to $y$
has a relatively open set containing $x$ and missing $y$. Lift that
set to an open set in the neighbourhood, hence in the whole space. $\blacksquare$
