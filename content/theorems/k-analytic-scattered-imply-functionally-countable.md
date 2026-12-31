---
name: Scattered K-analytic spaces are functionally countable
kind: implication
hypotheses: [k-analytic, scattered]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CompactlyAnalytic.functionallyCountable_of_scattered
---
## Statement

Every [scattered](../properties/scattered.md)
[K-analytic](../properties/k-analytic.md) space is
[functionally countable](../properties/functionally-countable.md).

## Proof

A continuous real-valued function with uncountable range would have
[uncountable range on some compact subspace](k-analytic-uncountable-compact-image.md).
That subspace is scattered, since every nonempty subset of it
still has an isolated point in its relative topology. But every
[σ-compact scattered space has only countable real images](sigma-compact-scattered-implies-functionally-countable.md).
$\blacksquare$
