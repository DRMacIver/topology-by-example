---
name: '$\alpha_1$ from weak first countability in well-filtered coherent $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, t-half, well-filtered, coherent]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.IsolatesLimits.alpha
lean_proof: >-
  @TopologyByExample.WeakLimits.IsolatesLimits.alpha X t h1 (@TopologyByExample.WeakLimits.isolates_half_of_coherent X t h3 h4 h2)
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[well-filtered](../properties/well-filtered.md)
[coherent](../properties/coherent.md)
[$T_{1/2}$](../properties/t-half.md) space has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

If an infinite set $S$ converges to $x$ and misses the saturation of
$\{x\}$, no infinite subset of $S$ can converge to another point.
Otherwise [almost all of that subset](t-half-coherent-common-limits.md)
would lie in this saturation. Thus we may retain all of $S$ and take
the neighbourhood to be the whole space in
[the saturated weak base argument](weak-base-saturated-limits.md).
$\blacksquare$
