---
name: '$\alpha_1$ from weak first countability and countable dispersion with $\alpha_4$ in well-filtered hereditarily paracompact $R_0$ spaces'
kind: implication
hypotheses: [hereditarily-paracompact, well-filtered, r0, weakly-first-countable, has-countable-dispersion-set, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.alpha_of_dispersion
lean_proof: "@TopologyByExample.WeakLimits.alpha_of_dispersion X t h1 h2 h3 h4 h5 h6"
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[well-filtered](../properties/well-filtered.md),
[$R_0$](../properties/r0.md) and
[weakly first countable](../properties/weakly-first-countable.md).
Assume $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [$\alpha_4$](../properties/alpha-4.md).
Then $X$ has [$\alpha_1$](../properties/alpha-1.md).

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
It inherits [$\alpha_4$](kolmogorov-quotient-alpha-4.md).
The [selection theorem](alpha-4-countable-cs-star.md) gives
$\alpha_1$ in $Q$. This
[lifts to $X$](kolmogorov-quotient-alpha-1.md). $\blacksquare$
