---
name: Complete Baireness and the double-power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.singlePointBy_iff
---
## Statement

A space $X$ is [completely Baire](../properties/completely-baire.md)
if and only if its [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) is completely Baire.

## Proof

The retraction onto $X$ is surjective and induces the topology
of the blow-up.
Apply the [inducing surjection theorem](completely-baire-inducing.md). $\blacksquare$
