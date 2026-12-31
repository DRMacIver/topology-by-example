---
name: 'First countability from weak first countability and a countable homeomorphism group in well-filtered hereditarily paracompact $R_0$ Fréchet–Urysohn spaces'
kind: implication
hypotheses: [hereditarily-paracompact, well-filtered, r0, weakly-first-countable, countable-homeomorphism-group, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.WeakLimits.first_of_finite_fibres
lean_proof: >-
  @TopologyByExample.WeakLimits.first_of_finite_fibres X t h1 h2 h3 h6
  (@TopologyByExample.KolmogorovQuotient.weak_countable_group X t h4 h5)
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[well-filtered](../properties/well-filtered.md),
[$R_0$](../properties/r0.md) and
[weakly first countable](../properties/weakly-first-countable.md).
Suppose its [homeomorphism group is countable](../properties/countable-homeomorphism-group.md).
If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then
it is [first countable](../properties/first-countable.md).

## Proof

The Kolmogorov quotient $Q$ is
[$T_1$](kolmogorov-quotient-r0.md),
[hereditarily paracompact](kolmogorov-quotient-hereditarily-paracompact.md)
and [well-filtered](kolmogorov-quotient-well-filtered.md).
The homeomorphism group condition ensures that the quotient map has
[finite fibres](kolmogorov-quotient-weak-finite-fibres.md), so $Q$ also
has a weak base. It [inherits the Fréchet–Urysohn property](kolmogorov-quotient-frechet-urysohn.md).
Thus $Q$ is [first countable](weak-hereditarily-paracompact-filtered-first.md),
which [lifts to $X$](kolmogorov-quotient-first-countable.md). $\blacksquare$
