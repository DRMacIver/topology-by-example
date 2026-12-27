---
name: Complete Baireness and the single-point indiscrete blow-up
kind: transfer
operator: single-point-blowup
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.singlePoint_iff
---
## Statement

A space $X$ is [completely Baire](../properties/completely-baire.md)
if and only if its [single-point indiscrete blow-up](../operators/single-point-blowup.md) is completely Baire.

## Proof

The retraction onto $X$ is surjective and induces the topology
of the blow-up.
Apply the [inducing surjection theorem](completely-baire-inducing.md). $\blacksquare$
