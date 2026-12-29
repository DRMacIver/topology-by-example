---
name: Normal pseudocompact spaces are strongly star-compact
kind: implication
hypotheses: [normal, pseudocompact]
conclusion: strongly-star-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.of_normal_pseudocompact
---
## Statement

Every [normal](../properties/normal.md)
[pseudocompact](../properties/pseudocompact.md) space is
[strongly star-compact](../properties/strongly-star-compact.md).

## Proof

For an open cover $\mathcal U$, choose a
[set $D$ with full star](separated-star-selection.md) that meets
each member of $\mathcal U$ at most once. The closures of its
singletons form a [discrete family](discrete-closures-of-separated-set.md)
of nonempty closed sets. Hence some closed subspace maps onto $D$ by
a [locally constant map](discrete-family-closed-surjection.md).
Its domain is [pseudocompact](pseudocompact-closed-subspaces-of-normal-spaces.md),
so its [range is finite](pseudocompact-locally-constant-finite.md).
Thus $D$ is the required finite set. $\blacksquare$
