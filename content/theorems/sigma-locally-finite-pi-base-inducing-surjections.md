---
name: 'Inducing surjections preserve and reflect σ-locally finite $\pi$-bases'
kind: general
concerns:
  properties: [sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.induced_iff
---
## Statement

Let $f\colon X\to Y$ be a surjection, with the open sets of $X$
precisely the preimages of open sets of $Y$. Then $X$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if $Y$ does.

## Proof

Preimages give a bijection between the open sets of $Y$ and
those of $X$. This bijection preserves and reflects inclusion,
nonemptiness and intersection. An open neighbourhood of $y$ meeting
only finitely many members of a family therefore corresponds to
such an open neighbourhood of any $x$ over $y$, and conversely. $\blacksquare$
