---
name: 'Countable compact subsets in weakly first countable hereditarily realcompact scattered spaces'
kind: implication
hypotheses: [weakly-first-countable, scattered, hereditarily-realcompact]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_of_real_scattered
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[scattered](../properties/scattered.md)
and [hereditarily realcompact](../properties/hereditarily-realcompact.md).
Then $X$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Hereditary realcompactness implies Hausdorffness, and it passes to
every compact subspace $K$. Taking $K$ itself as a compact set of
countable outer character shows that $K$ has pointwise countable type.
Thus $K$ is [Fréchet–Urysohn](hereditarily-realcompact-pointwise-countable-type-frechet.md).
Apply the [countability test by selection on compact subspaces](weak-t2-scattered-compact-selection.md). $\blacksquare$
