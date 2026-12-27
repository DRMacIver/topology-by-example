---
name: Recovering homeomorphisms from global cocountable coarsenings
kind: general
concerns:
  properties: [sequential, unique-sequential-limits, homeomorphism-fixed-point-property]
  operators: [global-cocountable-coarsening]
status: lean
lean: TopologyByExample.CocountableOpens.homeomorphEquiv
---
## Statement

Let $X$ and $Y$ be [sequential](../properties/sequential.md)
spaces with [unique sequential limits](../properties/unique-sequential-limits.md).
A bijection $X\to Y$ is a homeomorphism if and only if it is a
homeomorphism between their
[global cocountable coarsenings](../operators/global-cocountable-coarsening.md).

## Proof

A homeomorphism preserves open sets and countability of complements
in both directions. Conversely a homeomorphism of the coarsenings
preserves [convergent sequences and their limits](global-cocountable-coarsening-sequences.md)
in both directions for the original topologies. Sequentiality now
gives continuity of the two maps. $\blacksquare$

## Consequence

Taking $Y=X$ gives the same group of permutations of the underlying set.
In particular the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
is unchanged.
