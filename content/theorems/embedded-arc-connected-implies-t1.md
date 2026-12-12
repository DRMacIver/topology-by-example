---
name: 'Spaces connected by embedded arcs are $T_1$'
kind: implication
hypotheses: [embedded-arc-connected]
conclusion: t1
status: lean
lean: TopologyByExample.EmbeddedArcs.t1
---
## Statement

Spaces connected by embedded arcs are $T_1$.

## Proof

For distinct points $x,y$, take an embedded arc joining them. Within
the arc there is an open neighbourhood of $x$ missing $y$. This is the
trace of an open set of the space containing $x$ and missing $y$. $\blacksquare$
