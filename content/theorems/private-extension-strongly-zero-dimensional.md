---
name: 'Strong zero-dimensionality of the private extension'
kind: transfer
operator: private-extension
rule: iff-all
property: strongly-zero-dimensional
status: lean
lean: TopologyByExample.PrivateExtension.stronglyZeroDimensional_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md) if and only if $X$ is.

## Proof

Projection is a continuous retraction onto the original copy of $X$. All added
points are isolated, so the [retract criterion](strong-zero-dimensionality-retract-isolated-complement.md)
applies. $\blacksquare$
