---
name: 'Strict Fréchet selection in $\omega$-bounded $R_1$ spaces with $G_\delta$ closed sets and countable tightness'
kind: implication
hypotheses: [omega-bounded, gdelta-space, r1, countable-tightness]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.omega_closed
lean_proof: >-
  (@TopologyByExample.Alpha.omega_closed X t h3 h2 h1).2.2 h4
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md)
[$R_1$](../properties/r1.md) space
in which [closed sets are $G_\delta$](../properties/gdelta-space.md)
and [countable tightness](../properties/countable-tightness.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Each compact subspace is an $R_1$ space whose closed sets
are relatively $G_\delta$. It is therefore
[first countable](weakly-locally-compact-r1-gdelta-space-implies-first-countable.md).
The [selection theorem for $\omega$-bounded spaces](alpha-omega-bounded-compact-selection.md)
now applies. $\blacksquare$
