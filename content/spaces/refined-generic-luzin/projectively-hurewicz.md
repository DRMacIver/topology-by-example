---
value: false
status: lean
lean: TopologyByExample.IsLuzinSet.not_projectivelyHurewicz
lean_proof: "TopologyByExample.IsLuzinSet.not_projectivelyHurewicz (TopologyByExample.GenericLuzinSpace.isLuzinSet required_pos_ch) TopologyByExample.LuzinDeletion.continuous_forget (fun x ↦ ⟨x, rfl⟩)"
---
The identity onto the [original Luzin set](../generic-luzin-set/index.md)
is continuous, since each original open set remains open. Its image is
separable and metrizable and [fails the Hurewicz property](../generic-luzin-set/hurewicz.md).
$\blacksquare$
