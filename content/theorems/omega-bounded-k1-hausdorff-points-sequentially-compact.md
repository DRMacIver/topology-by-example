---
name: 'Sequential compactness in $\omega$-bounded $k_1$-Hausdorff spaces with $G_\delta$ points'
kind: implication
hypotheses: [k1-hausdorff, omega-bounded, gdelta-points]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.Alpha.omega_points
lean_proof: >-
  (@TopologyByExample.Alpha.omega_points X t h1 h2 h3).2.1
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space
with [$G_\delta$ points](../properties/gdelta-points.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Every compact subspace is Hausdorff and inherits $G_\delta$
points. Thus it is [first countable](weakly-locally-compact-t2-gdelta-points-implies-first-countable.md).
The [selection theorem for $\omega$-bounded spaces](alpha-omega-bounded-compact-selection.md)
now applies. $\blacksquare$
