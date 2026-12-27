---
name: 'The Kolmogorov quotient and σ-locally finite $\pi$-bases'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.KolmogorovQuotient.sigmaLocallyFinitePiBase_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if $X$ does.

## Proof

Every open set of $X$ is a union of indistinguishability classes,
so is the preimage of an open set of the quotient.
Apply [invariance under inducing surjections](sigma-locally-finite-pi-base-inducing-surjections.md). $\blacksquare$
