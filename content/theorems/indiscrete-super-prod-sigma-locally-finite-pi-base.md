---
name: 'The double-power-continuum indiscrete product and σ-locally finite $\pi$-bases'
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.IndiscreteProd.sigmaLocallyFinitePiBase_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) of $X$
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if $X$ does.

## Proof

The projection onto $X$ is surjective since the extra factor is
nonempty. Every nonempty open rectangle contains all points of the
indiscrete factor over each point of its projection. Thus all open
sets of the product are preimages of open sets of $X$.
Apply [invariance under inducing surjections](sigma-locally-finite-pi-base-inducing-surjections.md). $\blacksquare$
