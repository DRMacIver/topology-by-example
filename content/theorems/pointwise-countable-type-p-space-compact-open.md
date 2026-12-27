---
name: Compact open neighbourhoods in P-spaces of pointwise countable type
kind: general
concerns:
  properties: [pointwise-countable-type, p-space, weakly-locally-compact]
status: lean
lean: TopologyByExample.PointwiseCountableType.compact_open_of_pSpace
---
## Statement

In a [P-space](../properties/p-space.md)
[of pointwise countable type](../properties/pointwise-countable-type.md),
every point belongs to a compact open set.

## Proof

Choose a compact set $K$ of countable character through the given point.
The intersection $L$ of a countable outer base is open by the P-space
property. It is compact, since finitely many members of any open cover
of $L$ cover $K$, and their union contains some member of the outer base
and hence contains $L$. $\blacksquare$
