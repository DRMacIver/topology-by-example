---
name: Countable compact subsets via metric images
kind: general
concerns: {properties: [metrizable, contains-cantor-set, compact-sets-countable]}
status: lean
lean: TopologyByExample.CompactSetsCountable.of_injective_no_cantor
---
## Statement

Suppose $X$ admits a continuous injection into a [metrizable](../properties/metrizable.md) space.
If $X$ contains no [Cantor set](../properties/contains-cantor-set.md), then $X$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

The injection restricts on each compact subset to a homeomorphism
onto a metrizable subspace. An uncountable compact subset would therefore
[contain a Cantor set](uncountable-compact-metrizable-cantor.md). $\blacksquare$
