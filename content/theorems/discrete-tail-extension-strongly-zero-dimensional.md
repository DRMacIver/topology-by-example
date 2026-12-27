---
name: 'Strong zero-dimensionality of the discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: strongly-zero-dimensional
status: lean
lean: TopologyByExample.DiscreteTailExtension.stronglyZeroDimensional_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$ is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md) if and only if $X$ is.

## Proof

Projection onto the roots is a continuous retraction onto a closed copy
of $X$. The remaining points are isolated, so the
[strong zero-dimensionality criterion](strong-zero-dimensionality-retract-isolated-complement.md) applies. $\blacksquare$
