---
name: The single-point indiscrete blow-up and local separability
kind: transfer
operator: single-point-blowup
rule: iff-all
property: locally-separable
status: lean
lean: TopologyByExample.SinglePointBlowUp.locallySeparableSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md)
of $X$ is [locally separable](../properties/locally-separable.md) if and only if $X$ is.

## Proof

The retraction fixes every point of $X$, so it is surjective.
It induces the topology of the blow-up by definition. Hence
[local separability holds in both spaces if it holds in either](local-networks-inducing-surjections.md).
$\blacksquare$
