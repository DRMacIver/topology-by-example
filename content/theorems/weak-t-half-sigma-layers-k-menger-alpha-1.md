---
name: '$\alpha_1$ from $\alpha_4$ in $k$-Menger, weakly first countable, weakly σ-discrete $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, k-menger, t-half, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.RadialMore.Weak.local_half_k_menger
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_nonisolated X t h1
    (@TopologyByExample.RadialMore.Weak.local_half_k_menger X t h1 h2 h4 h3)).2 h5
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md) and
[$T_{1/2}$](../properties/t-half.md). If $X$ has the [$k$-Menger property](../properties/k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md),
then it has [$\alpha_1$](../properties/alpha-1.md).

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

Apply the [$\alpha_4$ test](weak-base-near-nonisolated-points.md)
to $X$. $\blacksquare$
