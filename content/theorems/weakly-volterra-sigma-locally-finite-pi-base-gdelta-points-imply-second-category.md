---
name: 'Weakly Volterra spaces with $G_\delta$ points and a σ-locally finite $\pi$-base are of second category'
kind: implication
hypotheses: [weakly-volterra, sigma-locally-finite-pi-base, gdelta-points]
conclusion: second-category
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.secondCategory
---
## Statement

Every [weakly Volterra](../properties/weakly-volterra.md) space
with [a σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
and [$G_\delta$ points](../properties/gdelta-points.md)
is of [second category](../properties/second-category.md).

## Proof

The [selection argument for dense $G_\delta$ points](weakly-volterra-dense-gdelta-points-second-category.md)
applies because every point is a $G_\delta$ point. $\blacksquare$
