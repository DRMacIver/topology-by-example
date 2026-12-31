---
name: Local σ-compactness of a single-point indiscrete blow-up
kind: transfer
operator: single-point-blowup
rule: iff-all
property: locally-sigma-compact
status: lean
lean: TopologyByExample.SinglePointBlowUp.locallySigmaCompactSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md)
of $X$ is [locally σ-compact](../properties/locally-sigma-compact.md)
if and only if $X$ is.

## Proof

Every open set in the blow-up is the inverse image of an open set
of $X$ under the retraction. Thus [σ-compact neighbourhoods pass both ways](clopens-and-sigma-compact-neighbourhoods-under-inducing-surjections.md).
$\blacksquare$
