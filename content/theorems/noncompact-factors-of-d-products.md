---
name: 'Noncompact factors of a D-space'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.few
concerns:
  properties: [van-douwen-d-space, t1, compact]
---
## Statement

If a nonempty product of $T_1$ spaces is a
[D-space](../properties/van-douwen-d-space.md), fewer than
$\mathfrak c$ factors are noncompact.

## Proof

Each factor occurs as a closed subspace. As in the
[power criterion](large-power-d-property.md), each noncompact
factor therefore contains a closed copy of the discrete naturals.
Take the product of these copies, fixing one point in every
remaining factor. The resulting closed subspace would violate
the same criterion if there were at least $\mathfrak c$
noncompact factors. $\blacksquare$
