---
name: 'Countable metacompactness of the discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.DiscreteTailExtension.countablyMetacompact_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$ is
[countably metacompact](../properties/countably-metacompact.md) if and only if $X$ is.

## Proof

Projection onto the roots is a continuous retraction onto a closed copy
of $X$. The remaining points are isolated, so the
[covering theorem](covering-properties-retract-isolated-complement.md) applies. $\blacksquare$
