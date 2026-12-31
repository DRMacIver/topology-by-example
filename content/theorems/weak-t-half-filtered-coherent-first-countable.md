---
name: 'First countability from weak first countability in well-filtered coherent $T_{1/2}$ Fréchet–Urysohn spaces'
kind: implication
hypotheses: [weakly-first-countable, t-half, well-filtered, coherent, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.WeakLimits.IsolatesLimits.first
lean_proof: >-
  @TopologyByExample.WeakLimits.IsolatesLimits.first X t h1 h5 (@TopologyByExample.WeakLimits.isolates_half_of_coherent X t h3 h4 h2)
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[well-filtered](../properties/well-filtered.md)
[coherent](../properties/coherent.md)
[$T_{1/2}$](../properties/t-half.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space has
[first countability](../properties/first-countable.md).

## Proof

If an infinite set $S$ converges to $x$ and misses the saturation of
$\{x\}$, no infinite subset of $S$ can converge to another point.
Otherwise [almost all of that subset](t-half-coherent-common-limits.md)
would lie in this saturation. Thus we may retain all of $S$ and take
the neighbourhood to be the whole space in
[the saturated weak base argument](weak-frechet-saturated-limits.md).
$\blacksquare$
