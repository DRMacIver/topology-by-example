---
name: 'First countability from countable fan tightness in weakly locally compact, weakly first countable, weakly σ-discrete $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, weakly-locally-compact, t-half, countable-fan-tightness]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.local_half_compact
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_nonisolated X t h1
    (@TopologyByExample.RadialMore.Weak.local_half_compact X t h1 h2 h3 h4)).1 h5
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md) and
[$T_{1/2}$](../properties/t-half.md). If $X$ is [weakly locally compact](../properties/weakly-locally-compact.md)
and has [countable fan tightness](../properties/countable-fan-tightness.md),
then it is [first countable](../properties/first-countable.md).

## Proof

The [nonisolated points](weak-base-on-closed-nonisolated-subspace.md)
form a closed $T_1$ subspace $Y$ retaining weak first countability
and weak σ-discreteness. Intersecting the compact neighbourhoods with the closed subspace
$Y$ gives compact neighbourhoods in $Y$. But [every compact subset
of $Y$ is countable](weakly-first-countable-t1-sigma-layers-weakly-locally-compact-compact-sets-countable.md),
so $Y$ is locally countable.

Apply the [fan tightness test](weak-base-near-nonisolated-points.md)
to $X$. $\blacksquare$
