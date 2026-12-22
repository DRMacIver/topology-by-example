---
name: Permutations in the double-power-continuum indiscrete product
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~result.abelian-homeomorphism-group]
  - [~result.torsion-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.IndiscreteProd.infinite_actions
---
## Statement

For nonempty $X$, the homeomorphism group of the
[double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak c}}}$
is [nonabelian](../properties/abelian-homeomorphism-group.md) and
contains an [element of infinite order](../properties/torsion-homeomorphism-group.md).

## Proof

Over a fixed $x\in X$ every permutation of the fibre extends by the
identity elsewhere to a homeomorphism, since open sets are unions
of fibres. Two transpositions sharing just one point do not commute.
On a copy of the integers in the fibre, translation by one, extended
by the identity, gives a homeomorphism of infinite order. $\blacksquare$
