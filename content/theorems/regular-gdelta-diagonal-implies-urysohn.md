---
name: "Urysohn separation from a regular Gδ-diagonal"
kind: implication
hypotheses: [regular-gdelta-diagonal]
conclusion: urysohn
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.urysohn
---
## Statement

A space with [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md) is [Urysohn](../properties/urysohn.md).

## Proof

For $x\ne y$ some open neighbourhood $W$ of the diagonal has
$(x,y)\notin\overline W$. Take an open rectangle $U\times V$ about
$(x,y)$ missing $\overline W$. Its closure $\overline U\times\overline V$
misses the open set $W$, hence the diagonal. Thus the two closures
$\overline U,\overline V$ are disjoint. $\blacksquare$
