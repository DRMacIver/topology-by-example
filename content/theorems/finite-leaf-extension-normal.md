---
name: 'Normality of the private sequence extension'
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: normal
status: lean
lean: TopologyByExample.FiniteLeafExtension.normal_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of $X$ is
[normal](../properties/normal.md) if and only if $X$ is.

## Proof

Projection sends each private sequence to its limit and fixes $X$.
It is a continuous retraction onto a closed subspace, with all points
outside that subspace isolated. Apply the
[normality criterion](normality-retract-isolated-complement.md). $\blacksquare$
