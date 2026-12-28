---
value: false
status: lean
lean: TopologyByExample.IsLuzinSet.not_projectivelyHurewicz
lean_proof: "TopologyByExample.IsLuzinSet.not_projectivelyHurewicz (TopologyByExample.GroupableLuzinSpace.isLuzinSet required_pos_ch) TopologyByExample.CountableDeletion.continuousOut (fun x ↦ ⟨TopologyByExample.CountableDeletion.mk x, rfl⟩)"
---
The identity onto the [original Luzin set](../groupable-luzin-set/index.md)
is continuous, since each original open set remains open. Its image is
separable and metrizable and [fails the Hurewicz property](../groupable-luzin-set/hurewicz.md).
$\blacksquare$
