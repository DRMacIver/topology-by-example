---
name: 'Paracompactness of the private sequence extension'
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: paracompact
status: lean
lean: TopologyByExample.FiniteLeafExtension.paracompact_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of $X$ is
[paracompact](../properties/paracompact.md) if and only if $X$ is.

## Proof

Projection sends each private sequence to its limit and fixes $X$.
It is a continuous retraction onto a closed subspace, with all points
outside that subspace isolated. Apply the
[covering theorem](covering-properties-retract-isolated-complement.md). $\blacksquare$
