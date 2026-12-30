---
name: 'First countability in finite dimension with $\alpha_4$ and a countable dispersion set'
kind: implication
hypotheses: [weakly-first-countable, r0, has-countable-dispersion-set, alpha-4, finite-dimensional, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.KolmogorovQuotient.first_dispersion
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.first_dispersion X t h1 h3 h2 h4 h6 (.inl h5)
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[$R_0$](../properties/r0.md), [Fréchet–Urysohn](../properties/frechet-urysohn.md)
and [finite-dimensional](../properties/finite-dimensional.md).
If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [$\alpha_4$](../properties/alpha-4.md), then it is
[first countable](../properties/first-countable.md).

## Proof

As in the [weak base transfer](kolmogorov-quotient-weak-dispersion.md),
the Kolmogorov quotient is $T_1$ and has countable $cs^*$-character
by the [bound on simultaneous limits](weak-quotient-bounded-limits.md).
It retains [$\alpha_4$](kolmogorov-quotient-alpha-4.md) and the
[Fréchet–Urysohn property](kolmogorov-quotient-frechet-urysohn.md).
The [countable $cs^*$-character theorem](alpha-4-countable-cs-star.md)
gives first countability there, which
[lifts to $X$](kolmogorov-quotient-first-countable.md). $\blacksquare$
