---
name: 'The manifold condition'
order: 10
status: lean
lean: TopologyByExample.Pruefer.manifold_iff
---
## Statement

The surface $P_A$ is a
[topological manifold with boundary](../../../properties/topological-manifold-with-boundary.md)
if and only if $A$ is countable.

## Proof

*If $A$ is countable.* Combine the [countable base](../values/second-countable.md)
with the [half-space charts](../values/locally-n-euclidean-half-space.md)
and the [Hausdorff property](../values/t2.md).

*If the surface is a manifold with boundary.* It has a countable
base, hence is [metrizable](../../../theorems/regular-t2-second-countable-implies-metrizable.md)
by [local compactness](../values/locally-compact.md) and the
[Hausdorff property](../values/t2.md). Apply the
[metrizability criterion](metrizability.md). $\blacksquare$
