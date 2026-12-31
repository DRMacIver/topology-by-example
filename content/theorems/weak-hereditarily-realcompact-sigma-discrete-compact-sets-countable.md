---
name: 'Countable compact subsets in weakly first countable hereditarily realcompact σ-discrete spaces'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-realcompact, sigma-discrete]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_of_real_layers
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
and [hereditarily realcompact](../properties/hereditarily-realcompact.md).
Then $X$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Hereditary realcompactness implies Hausdorffness, and it passes to
every compact subspace $K$. Taking $K$ itself as a compact set of
countable outer character shows that $K$ has pointwise countable type.
Thus $K$ is [Fréchet–Urysohn](hereditarily-realcompact-pointwise-countable-type-frechet.md)
and has [$\alpha_3$](hereditarily-realcompact-pointwise-countable-type-alpha-3.md),
hence [$\alpha_4$](alpha-3-implies-alpha-4.md).
Apply the [countability test by selection on compact subspaces](weak-r1-sigma-discrete-compact-selection.md). $\blacksquare$
