---
name: 'The double-power-continuum single-point indiscrete blow-up and σ-locally finite $\pi$-bases'
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.sigmaLocallyFinitePiBase_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) of $X$
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if $X$ does.

## Proof

The map collapsing the extra copies onto the original point is
surjective, and the open sets are exactly the preimages of open
sets under this map.
Apply [invariance under inducing surjections](sigma-locally-finite-pi-base-inducing-surjections.md). $\blacksquare$
