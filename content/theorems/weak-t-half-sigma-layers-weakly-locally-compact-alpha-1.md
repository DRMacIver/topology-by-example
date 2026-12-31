---
name: '$\alpha_1$ from $\alpha_4$ in weakly locally compact, weakly first countable, weakly σ-discrete $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, weakly-locally-compact, t-half, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.RadialMore.Weak.local_half_compact
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_nonisolated X t h1
    (@TopologyByExample.RadialMore.Weak.local_half_compact X t h1 h2 h3 h4)).2 h5
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md) and
[$T_{1/2}$](../properties/t-half.md). If $X$ is [weakly locally compact](../properties/weakly-locally-compact.md)
and has [$\alpha_4$](../properties/alpha-4.md),
then it has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [nonisolated points](weak-base-on-closed-nonisolated-subspace.md)
form a closed $T_1$ subspace $Y$ retaining weak first countability
and weak σ-discreteness. Intersecting the compact neighbourhoods with the closed subspace
$Y$ gives compact neighbourhoods in $Y$. But [every compact subset
of $Y$ is countable](weakly-first-countable-t1-sigma-layers-weakly-locally-compact-compact-sets-countable.md),
so $Y$ is locally countable.

Apply the [$\alpha_4$ test](weak-base-near-nonisolated-points.md)
to $X$. $\blacksquare$
