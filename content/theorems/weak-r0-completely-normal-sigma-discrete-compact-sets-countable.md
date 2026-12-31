---
name: 'Countable compact subsets in weakly first countable completely normal $R_0$ σ-discrete spaces'
kind: implication
hypotheses: [weakly-first-countable, r0, completely-normal, sigma-discrete]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_of_normal_layers
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[$\sigma$-discrete](../properties/sigma-discrete.md),
[$R_0$](../properties/r0.md) and [completely normal](../properties/completely-normal.md).
Then $X$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Complete normality and $R_0$ imply $R_1$. Indeed, distinguishable
points have disjoint singleton closures by $R_0$, and normality
separates these closed sets. Each compact subspace $K$ is completely
normal, $R_0$ and $\sigma$-discrete. Taking $K$ itself as a compact
set of countable outer character shows that $K$ has pointwise
countable type. Thus $K$ is
[Fréchet–Urysohn](completely-normal-r0-sigma-discrete-pointwise-countable-type-frechet.md)
and has [$\alpha_3$](completely-normal-r0-sigma-discrete-pointwise-countable-type-alpha-3.md),
hence [$\alpha_4$](alpha-3-implies-alpha-4.md).
Apply the [countability test by selection on compact subspaces](weak-r1-sigma-discrete-compact-selection.md). $\blacksquare$
