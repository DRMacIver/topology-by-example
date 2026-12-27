---
name: 'Scatteredness of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.DiscreteTailExtension.scattered_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [scattered](../properties/scattered.md) if and only if $X$ is.

## Proof

Any subspace containing a leaf has an isolated point. The remaining
subspaces are precisely the subspaces of the copy of $X$. $\blacksquare$
