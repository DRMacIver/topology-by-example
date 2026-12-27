---
name: 'Metacompactness of the discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: metacompact
status: lean
lean: TopologyByExample.DiscreteTailExtension.metacompact_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$ is
[metacompact](../properties/metacompact.md) if and only if $X$ is.

## Proof

Projection onto the roots is a continuous retraction onto a closed copy
of $X$. The remaining points are isolated, so the
[covering theorem](covering-properties-retract-isolated-complement.md) applies. $\blacksquare$
