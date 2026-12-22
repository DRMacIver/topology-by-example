---
name: Scatteredness of private sequence extensions
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.FiniteLeafExtension.scattered_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
is scattered if and only if $X$ is scattered.

## Proof

Any subset containing an added point has an isolated point. The
remaining subsets are precisely the subsets of the original copy of
$X$, with their original subspace topologies. $\blacksquare$
