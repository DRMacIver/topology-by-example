---
name: '$T_{1/2}$ spaces are $T_D$'
kind: implication
hypotheses: [t-half]
conclusion: t-d
status: lean
lean: TopologyByExample.THalfSpace.td
---
## Statement

Every [$T_{1/2}$](../properties/t-half.md) space is [$T_D$](../properties/t-d.md).

## Proof

Each singleton is open or closed. Intersecting it with the whole space,
which is both open and closed, writes it as the intersection of an open set
and a closed set. $\blacksquare$
