---
name: 'Complete normality of the private sequence extension'
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: completely-normal
status: lean
lean: TopologyByExample.FiniteLeafExtension.completelyNormal_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of $X$ is
[completely normal](../properties/completely-normal.md) if and only if $X$ is.

## Proof

Projection sends each private sequence to its limit and fixes $X$.
It is a continuous retraction onto a closed subspace, with all points
outside that subspace isolated. Apply the
[normality criterion](normality-retract-isolated-complement.md). $\blacksquare$
