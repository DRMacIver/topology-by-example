---
name: 'Hausdorffness of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: t2
status: lean
lean: TopologyByExample.DiscreteTailExtension.t2_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [Hausdorff](../properties/t2.md) if and only if $X$ is.

## Proof

If $X$ is Hausdorff, separate distinct roots by the inverse images of
disjoint open neighbourhoods under projection. A leaf and any other
point are separated by the leaf singleton and its complement.
Conversely the subspace of roots inherits Hausdorffness. $\blacksquare$
