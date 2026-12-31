---
name: '$\alpha_1$ from $\alpha_4$ in σ-relatively compact, weakly first countable, weakly σ-discrete $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, sigma-relatively-compact, t-half, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.RadialMore.Weak.local_half_sigma
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_nonisolated X t h1
    (@TopologyByExample.RadialMore.Weak.local_half_sigma X t h1 h2 h3 h4)).2 h5
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md) and
[$T_{1/2}$](../properties/t-half.md). If $X$ is [σ-relatively compact](../properties/sigma-relatively-compact.md)
and has [$\alpha_4$](../properties/alpha-4.md),
then it has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [nonisolated points](weak-base-on-closed-nonisolated-subspace.md)
form a closed $T_1$ subspace $Y$ retaining weak first countability
and weak σ-discreteness. The relatively compact pieces restrict to relatively compact pieces
of $Y$. Indeed, lift an open cover of $Y$ to open sets in $X$ and
adjoin $X\setminus Y$. A finite selection covering the original piece
then covers its trace after restriction. Thus the
[countability criterion for relatively compact pieces](weakly-first-countable-t1-sigma-layers-sigma-relatively-compact-countable.md)
makes $Y$ countable.

Apply the [$\alpha_4$ test](weak-base-near-nonisolated-points.md)
to $X$. $\blacksquare$
