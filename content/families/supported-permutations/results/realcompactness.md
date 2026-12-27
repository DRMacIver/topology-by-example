---
name: 'Realcompactness of the finitary and full groups'
order: 26
status: lean
lean: TopologyByExample.PointwisePerm.Data.realcompactness
---
## Statement

For both $\operatorname{Fin}(I)$ and $\operatorname{Sym}(I)$,
realcompactness is equivalent to $|I|$ being
[below every measurable cardinal](../../../properties/below-measurable.md).
The cardinal bound is necessary for every $G$.

## Proof

*The bound suffices for both groups.* A discrete set of this
cardinality is realcompact. The [closed representation](pairs.md)
therefore exhibits the full group as a closed subspace of a product
of realcompact spaces. The finitary group is
[ultraparacompact](../values/ultraparacompact.md), Hausdorff and
[of size $|I|$](sizes.md), so the
[paracompactness criterion](../../../theorems/paracompact-hausdorff-below-measurable-implies-realcompact.md)
applies.

*Necessity.* Every $G$ contains a
[closed discrete copy of $I$](global-cardinals.md). If $G$ is
realcompact then this copy is realcompact, which
[forces the bound](../../../theorems/discrete-realcompact-implies-below-measurable.md). $\blacksquare$
