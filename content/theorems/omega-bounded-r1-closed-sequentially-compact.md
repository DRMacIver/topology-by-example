---
name: 'Sequential compactness in $\omega$-bounded $R_1$ spaces with $G_\delta$ closed sets'
kind: implication
hypotheses: [omega-bounded, gdelta-space, r1]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.Alpha.omega_closed
lean_proof: >-
  (@TopologyByExample.Alpha.omega_closed X t h3 h2 h1).2.1
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md)
[$R_1$](../properties/r1.md) space
in which [closed sets are $G_\delta$](../properties/gdelta-space.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Each compact subspace is an $R_1$ space whose closed sets
are relatively $G_\delta$. It is therefore
[first countable](weakly-locally-compact-r1-gdelta-space-implies-first-countable.md).
The [selection theorem for $\omega$-bounded spaces](alpha-omega-bounded-compact-selection.md)
now applies. $\blacksquare$
