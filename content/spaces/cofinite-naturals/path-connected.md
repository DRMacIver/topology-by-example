---
value: false
status: lean
lean: TopologyByExample.CofiniteNat.not_forall_joined
lean_proof: "fun h ↦ TopologyByExample.CofiniteNat.not_forall_joined h.joined"
---
The space is countable and [T₁](t1.md), so by the theorem that
[in a countable T₁ space only equal points are joined by a path](../../theorems/countable-t1-paths-constant.md),
no path joins $0$ to $1$. $\blacksquare$

So the space is not locally path connected either, since it is connected and
[connected, locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md).
