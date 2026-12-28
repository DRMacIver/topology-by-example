---
name: Complete Baireness in the extension by two isolated points
kind: transfer
operator: two-open-points
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.TwoOpenPoints.completelyBaire_iff
---
## Statement

The [extension by two isolated points](../operators/two-open-points.md)
of $X$ is [completely Baire](../properties/completely-baire.md)
if and only if $X$ is.

## Proof

The original space is a closed subspace with isolated complement, so
the claim follows from the
[isolated complement criterion](completely-baire-isolated-complement.md).
$\blacksquare$
