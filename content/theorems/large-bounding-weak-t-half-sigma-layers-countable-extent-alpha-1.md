---
name: '$\alpha_1$ from $\alpha_4$ in weakly first countable, weakly σ-discrete $T_{1/2}$ spaces of countable extent when $\mathfrak b>\aleph_1$'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, countable-extent, t-half, alpha-4]
conclusion: alpha-1
axioms: ['~bounding-number-aleph-one']
status: lean
lean: TopologyByExample.RadialMore.Weak.local_half_extent
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_nonisolated X t h1
    (@TopologyByExample.RadialMore.Weak.local_half_extent X t h1 h2 h4 h3 a1)).2 h5
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md) and
[$T_{1/2}$](../properties/t-half.md). If $X$ has [countable extent](../properties/countable-extent.md)
and has [$\alpha_4$](../properties/alpha-4.md),
then it has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [nonisolated points](weak-base-on-closed-nonisolated-subspace.md)
form a closed $T_1$ subspace $Y$ retaining weak first countability
and weak σ-discreteness. Countable extent passes to $Y$ since each closed discrete subset
of $Y$ is closed and discrete in $X$. Now [the bounding number
argument](large-bounding-weakly-first-countable-t1-sigma-layers-countable-extent-countable.md)
makes $Y$ countable.

Apply the [$\alpha_4$ test](weak-base-near-nonisolated-points.md)
to $X$. $\blacksquare$
