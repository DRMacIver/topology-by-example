---
name: Countable compact subspaces in a $k_1$-Hausdorff space
kind: implication
hypotheses: [k1-hausdorff, compact-sets-countable]
conclusion: punctiform
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.punctiform_of_compactSetsCountable
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space in which
[every compact subset is countable](../properties/compact-sets-countable.md)
is [punctiform](../properties/punctiform.md).

## Proof

Let $K$ be a compact connected subspace. It is countable and Hausdorff.
All its compact subsets are countable, so it is
[punctiform](compact-sets-countable-t2-punctiform.md).
Applying this to $K$ itself gives the result. $\blacksquare$
