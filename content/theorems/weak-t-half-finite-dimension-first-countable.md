---
name: 'First countability from weak first countability in finite-dimensional $T_{1/2}$ Fréchet–Urysohn spaces'
kind: implication
hypotheses: [weakly-first-countable, t-half, finite-dimensional, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.WeakLimits.IsolatesLimits.first
lean_proof: >-
  @TopologyByExample.WeakLimits.IsolatesLimits.first X t h1 h4 (@TopologyByExample.WeakLimits.isolates_half_of_dimension X t h3 h2)
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$T_{1/2}$](../properties/t-half.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space has
[first countability](../properties/first-countable.md).

## Proof

Every infinite set has
[only finitely many limits](t-half-dimension-limits.md). Thus
[thinning](t-half-finite-limits-thinning.md) gives the isolation of
limits required by
[the saturated weak base argument](weak-frechet-saturated-limits.md).
$\blacksquare$
