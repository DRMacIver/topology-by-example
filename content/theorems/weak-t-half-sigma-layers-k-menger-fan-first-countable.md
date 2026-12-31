---
name: 'First countability from countable fan tightness in $k$-Menger, weakly first countable, weakly σ-discrete $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, k-menger, t-half, countable-fan-tightness]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.local_half_k_menger
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_nonisolated X t h1
    (@TopologyByExample.RadialMore.Weak.local_half_k_menger X t h1 h2 h4 h3)).1 h5
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md) and
[$T_{1/2}$](../properties/t-half.md). If $X$ has the [$k$-Menger property](../properties/k-menger.md)
and has [countable fan tightness](../properties/countable-fan-tightness.md),
then it is [first countable](../properties/first-countable.md).

## Proof

The [nonisolated points](weak-base-on-closed-nonisolated-subspace.md)
form a closed $T_1$ subspace $Y$ retaining weak first countability
and weak σ-discreteness. The $k$-Menger property restricts to a closed subspace. Lift the
members of its $k$-covers to open sets and adjoin the complement of
the subspace. Every compact set meets the closed subspace in a compact
set, so these are $k$-covers of the ambient space. The finite selections
restrict back to the given covers. Hence the
[$k$-Menger countability criterion](weakly-first-countable-t1-sigma-layers-k-menger-countable.md)
makes $Y$ countable.

Apply the [fan tightness test](weak-base-near-nonisolated-points.md)
to $X$. $\blacksquare$
