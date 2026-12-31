---
name: '$\alpha_1$ from weak first countability in well-filtered hereditarily paracompact $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, t-half, well-filtered, hereditarily-paracompact]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.IsolatesLimits.alpha
lean_proof: >-
  @TopologyByExample.WeakLimits.IsolatesLimits.alpha X t h1 (@TopologyByExample.WeakLimits.isolates_half_of_paracompact X t h3 h4 h2)
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[well-filtered](../properties/well-filtered.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_{1/2}$](../properties/t-half.md) space has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The limits of an infinite set are nonisolated limits of its cofinite
filter, so [there are only finitely many](t-half-hereditarily-paracompact-filter-limits.md).
Thus [thinning](t-half-finite-limits-thinning.md) gives the hypothesis of
[the saturated weak base argument](weak-base-saturated-limits.md).
$\blacksquare$
