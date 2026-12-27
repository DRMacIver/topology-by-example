---
name: 'Strong zero-dimensionality of the private sequence extension'
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: strongly-zero-dimensional
status: lean
lean: TopologyByExample.FiniteLeafExtension.stronglyZeroDimensional_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of $X$ is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md) if and only if $X$ is.

## Proof

Projection is a continuous retraction onto the original copy of $X$. All added
points are isolated, so the [retract criterion](strong-zero-dimensionality-retract-isolated-complement.md)
applies. $\blacksquare$
