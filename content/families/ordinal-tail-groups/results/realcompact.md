---
name: 'Realcompactness'
order: 11
status: lean
lean: TopologyByExample.OrdinalTail.realcompact_iff
---
## Statement

The group $G$ is realcompact if and only if
$\operatorname{cf} I\le\aleph_1$.

## Proof

*From the cofinality bound to realcompactness.* The group is then
[ultraparacompact](kernels.md) and has [Lindelöf degree](degree.md)
at most $\aleph_1$. Since it is Hausdorff with a clopen base,
the [small degree criterion](../../../theorems/ultraparacompact-small-degree-realcompact.md)
applies.

*From realcompactness to the cofinality bound.* If
$\operatorname{cf} I>\aleph_1$, then $G$ is a proper
[dense subgroup](ambient.md) of $E$ and is
[$C$-embedded](extension.md) there. If $G$ were realcompact,
embed it as a closed subspace of a power of the real line.
Extend each coordinate continuously to $E$. By density the
extended map takes values in the same closed subspace, giving
a retraction of $E$ onto $G$. The fixed points of a continuous
self-map of a Hausdorff space are closed, a contradiction. $\blacksquare$
