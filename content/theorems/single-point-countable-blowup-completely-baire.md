---
name: Complete Baireness and the countable single-point indiscrete blow-up
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.singlePointBy_iff
---
## Statement

A space $X$ is [completely Baire](../properties/completely-baire.md)
if and only if its [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) is completely Baire.

## Proof

The retraction onto $X$ is surjective and induces the topology
of the blow-up.
Apply the [inducing surjection theorem](completely-baire-inducing.md). $\blacksquare$
