---
name: 'Volterra spaces with $G_\delta$ points and a σ-locally finite $\pi$-base are Baire'
kind: implication
hypotheses: [volterra, sigma-locally-finite-pi-base, gdelta-points]
conclusion: baire
status: lean
lean: TopologyByExample.VolterraSpace.baire
---
## Statement

A [Volterra space](../properties/volterra.md) with
[a σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
and [$G_\delta$ points](../properties/gdelta-points.md)
is a [Baire space](../properties/baire.md).

## Proof

Every nonempty open subspace is
[weakly Volterra](volterra-iff-open-weakly-volterra.md) and
[inherits a σ-locally finite $\pi$-base](sigma-locally-finite-pi-base-open-subspace.md).
The singletons remain $G_\delta$ sets in the subspace, so it
is of [second category](weakly-volterra-sigma-locally-finite-pi-base-gdelta-points-imply-second-category.md).
A countable union of closed nowhere dense sets with nonempty
interior would give an open subspace violating this conclusion,
since the traces of these sets in the interior remain closed and
nowhere dense. $\blacksquare$
