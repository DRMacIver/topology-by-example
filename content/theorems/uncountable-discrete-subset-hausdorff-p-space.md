---
name: Uncountable subsets of a Hausdorff P-space contain uncountable discrete subsets
kind: general
concerns: {properties: [t2, p-space, countable-spread]}
status: lean
lean: TopologyByExample.ColourGraph.uncountable_discrete
---
## Statement

Every uncountable subset of a [Hausdorff](../properties/t2.md)
[P-space](../properties/p-space.md) contains an uncountable
[discrete](../properties/discrete.md) subset.

## Proof

Otherwise the subspace on that subset would have
[countable spread](../properties/countable-spread.md), hence satisfy
the [countable chain condition](countable-spread-implies-countable-chain-condition.md).
It is again a Hausdorff P-space, so it is
[Alexandrov](r1-ccc-p-space-implies-alexandrov.md). A $T_1$ Alexandrov
space is discrete, so this uncountable subspace would be discrete,
contradicting countable spread. $\blacksquare$
