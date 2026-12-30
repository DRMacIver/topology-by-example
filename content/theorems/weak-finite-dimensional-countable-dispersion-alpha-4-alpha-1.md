---
name: '$\alpha_1$ in finite dimension with $\alpha_4$ and a countable dispersion set'
kind: implication
hypotheses: [weakly-first-countable, r0, has-countable-dispersion-set, alpha-4, finite-dimensional]
conclusion: alpha-1
status: lean
lean: TopologyByExample.KolmogorovQuotient.alpha_dispersion
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.alpha_dispersion X t h1 h3 h2 h4 (.inl h5)
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[$R_0$](../properties/r0.md)
and [finite-dimensional](../properties/finite-dimensional.md).
If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [$\alpha_4$](../properties/alpha-4.md), then it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

As in the [weak base transfer](kolmogorov-quotient-weak-dispersion.md),
the Kolmogorov quotient is $T_1$ and has countable $cs^*$-character
by the [bound on simultaneous limits](weak-quotient-bounded-limits.md).
It retains [$\alpha_4$](kolmogorov-quotient-alpha-4.md).
The [countable $cs^*$-character theorem](alpha-4-countable-cs-star.md)
gives $\alpha_1$ there, which
[lifts to $X$](kolmogorov-quotient-alpha-1.md). $\blacksquare$
