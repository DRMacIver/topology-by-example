---
name: Artinian spaces and the double-power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.singlePointBlowUpBy_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md)
$\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ is [Artinian](../properties/artinian.md) if and only if $X$ is.

## Proof

The retraction onto $X$ is surjective and induces the topology of the
blow-up. This also holds for $X=\emptyset$, when the retraction is the
identity of the empty space. Apply the
[indiscrete fibre criterion](artinian-indiscrete-fibres.md). $\blacksquare$
