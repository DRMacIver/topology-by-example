---
property: path-connected
value: false
when: [countable, infinite]
status: lean
lean: TopologyByExample.CofiniteTopology.not_forall_joined
lean_proof: "fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined"
---
The space is countable and [T₁](t1.md), so by the theorem that
[in a countable T₁ space only equal points are joined by a path](../../../theorems/countable-t1-paths-constant.md),
no path joins two distinct points, and an infinite set has two distinct points.
$\blacksquare$

So the space is not locally path connected either, since it is
[connected](connected.md) and
[connected, locally path connected spaces are path connected](../../../theorems/connected-locally-path-connected-implies-path-connected.md).
