---
name: The single-point indiscrete blow-up and the local countable chain condition
kind: transfer
operator: single-point-blowup
rule: iff-all
property: locally-ccc
status: lean
lean: TopologyByExample.SinglePointBlowUp.locallyCCCSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md)
of $X$ is [locally ccc](../properties/locally-ccc.md) if and only if $X$ is.

## Proof

The retraction onto $X$ is surjective and induces the topology of the
blow-up. The [local countable chain condition is invariant under such maps](local-networks-inducing-surjections.md).
$\blacksquare$
