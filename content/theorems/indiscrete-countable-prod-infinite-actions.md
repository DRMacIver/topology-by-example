---
name: Permutations in the countable indiscrete product
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [~result.abelian-homeomorphism-group]
  - [~result.torsion-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.IndiscreteProd.infinite_actions
---
## Statement

For nonempty $X$, the homeomorphism group of the
[countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$
is [nonabelian](../properties/abelian-homeomorphism-group.md) and
contains an [element of infinite order](../properties/torsion-homeomorphism-group.md).

## Proof

Over a fixed $x\in X$ every permutation of the fibre extends by the
identity elsewhere to a homeomorphism, since open sets are unions
of fibres. Two transpositions sharing just one point do not commute.
On a copy of the integers in the fibre, translation by one, extended
by the identity, gives a homeomorphism of infinite order. $\blacksquare$
