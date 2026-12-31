---
name: '$\alpha_1$ from weak first countability in finite-dimensional $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, t-half, finite-dimensional]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.IsolatesLimits.alpha
lean_proof: >-
  @TopologyByExample.WeakLimits.IsolatesLimits.alpha X t h1 (@TopologyByExample.WeakLimits.isolates_half_of_dimension X t h3 h2)
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$T_{1/2}$](../properties/t-half.md) space has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every infinite set has
[only finitely many limits](t-half-dimension-limits.md). Thus
[thinning](t-half-finite-limits-thinning.md) gives the isolation of
limits required by
[the saturated weak base argument](weak-base-saturated-limits.md).
$\blacksquare$
