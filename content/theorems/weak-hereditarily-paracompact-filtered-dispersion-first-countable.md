---
name: 'First countability from weak first countability and countable dispersion with $\alpha_4$ in well-filtered hereditarily paracompact $R_0$ Fréchet–Urysohn spaces'
kind: implication
hypotheses: [hereditarily-paracompact, well-filtered, r0, weakly-first-countable, has-countable-dispersion-set, alpha-4, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.WeakLimits.first_of_dispersion
lean_proof: "@TopologyByExample.WeakLimits.first_of_dispersion X t h1 h2 h3 h4 h5 h6 h7"
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[well-filtered](../properties/well-filtered.md),
[$R_0$](../properties/r0.md) and
[weakly first countable](../properties/weakly-first-countable.md).
Assume $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [$\alpha_4$](../properties/alpha-4.md).
If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then
it is [first countable](../properties/first-countable.md).

## Proof

The Kolmogorov quotient $Q$ is
[$T_1$](kolmogorov-quotient-r0.md),
[hereditarily paracompact](kolmogorov-quotient-hereditarily-paracompact.md)
and [well-filtered](kolmogorov-quotient-well-filtered.md).
By the [filter theorem](hereditarily-paracompact-finite-filter-limits.md)
each infinite set in $Q$ has finitely many limits. Each fibre meets the
complement of a countable dispersion set at most once, since this
complement is $T_1$. Hence $Q$ has
[countable $cs^*$-character](weak-finite-limit-quotient-cs-star.md).
It inherits [$\alpha_4$](kolmogorov-quotient-alpha-4.md) and the
[Fréchet–Urysohn property](kolmogorov-quotient-frechet-urysohn.md).
The [selection theorem](alpha-4-countable-cs-star.md) gives
first countability in $Q$. This
[lifts to $X$](kolmogorov-quotient-first-countable.md). $\blacksquare$
