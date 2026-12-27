---
name: 'A saturation test for the almost P property'
kind: general
concerns:
  properties: [sigma-locally-finite-pi-base, almost-p-space]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.almostP_iff
---
## Statement

A space with a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
is an [almost P-space](../properties/almost-p-space.md) if and only if
the saturation $\uparrow x$ of each singleton has nonempty interior.

## Proof

In an almost P-space the [pointwise saturation result](sigma-locally-finite-pi-base-saturation.md)
applies to every $x$. Conversely, every $G_\delta$ set containing $x$
contains $\uparrow x$, since it is an intersection of open sets
containing $x$. $\blacksquare$
