---
name: '$\alpha_1$ from weak first countability and a countable homeomorphism group in well-filtered hereditarily paracompact $R_0$ spaces'
kind: implication
hypotheses: [hereditarily-paracompact, well-filtered, r0, weakly-first-countable, countable-homeomorphism-group]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.alpha_of_finite_fibres
lean_proof: >-
  @TopologyByExample.WeakLimits.alpha_of_finite_fibres X t h1 h2 h3
  (@TopologyByExample.KolmogorovQuotient.weak_countable_group X t h4 h5)
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[well-filtered](../properties/well-filtered.md),
[$R_0$](../properties/r0.md) and
[weakly first countable](../properties/weakly-first-countable.md).
Suppose its [homeomorphism group is countable](../properties/countable-homeomorphism-group.md).
Then $X$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The Kolmogorov quotient $Q$ is
[$T_1$](kolmogorov-quotient-r0.md),
[hereditarily paracompact](kolmogorov-quotient-hereditarily-paracompact.md)
and [well-filtered](kolmogorov-quotient-well-filtered.md).
The homeomorphism group condition ensures that the quotient map has
[finite fibres](kolmogorov-quotient-weak-finite-fibres.md), so $Q$ also
has a weak base.
Thus $Q$ has [$\alpha_1$](weak-hereditarily-paracompact-filtered-alpha-1.md),
which [lifts to $X$](kolmogorov-quotient-alpha-1.md). $\blacksquare$
