---
name: 'Strict Fréchet selection in $\omega$-bounded $k_1$-Hausdorff spaces with $G_\delta$ points and countable tightness'
kind: implication
hypotheses: [omega-bounded, gdelta-points, k1-hausdorff, countable-tightness]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.omega_points
lean_proof: >-
  (@TopologyByExample.Alpha.omega_points X t h3 h1 h2).2.2 h4
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space
with [$G_\delta$ points](../properties/gdelta-points.md)
and [countable tightness](../properties/countable-tightness.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Every compact subspace is Hausdorff and inherits $G_\delta$
points. Thus it is [first countable](weakly-locally-compact-t2-gdelta-points-implies-first-countable.md).
The [selection theorem for $\omega$-bounded spaces](alpha-omega-bounded-compact-selection.md)
now applies. $\blacksquare$
