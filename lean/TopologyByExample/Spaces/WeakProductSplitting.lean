/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductLocalPositions
public import TopologyByExample.Spaces.WeakProductReading

/-!
# Separating the status from the list of entries by a homeomorphism

Both readings are continuous because the finitely many earlier
statuses determine which coordinate is consulted.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G]

theorem continuous_status : Continuous (status (G := G) (L := L)) := by
  apply Continuous.subtype_mk
  exact continuous_pi fun i ↦ active_continuous.comp (continuous_coord (b := base G L) i)

namespace Blocks

variable (d : Blocks L)

theorem continuous_entries : Continuous (d.entries (G := G)) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro p
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  have hc := value_continuous.comp (continuous_coord (b := base G L) (d.place (status x) p))
  apply hc.continuousAt.congr
  filter_upwards [(continuous_status.tendsto x).eventually (d.place_local _ p)] with y hy
  change value (y.val (d.place (status x) p)) = value (y.val (d.place (status y) p))
  rw [hy]

theorem continuous_assemble : Continuous (d.assemble (G := G)) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  let v : Status L × Values G I → G := fun w ↦ w.2.val (d.position z.1 i)
  have hv : Continuous v := (continuous_coord (b := fun _ ↦ (1 : G)) _).comp continuous_snd
  apply ((slot_continuous (z.1.val i)).comp hv).continuousAt.congr
  have hf : Continuous (Prod.fst : Status L × Values G I → Status L) := continuous_fst
  filter_upwards [(hf.tendsto z).eventually (bit_local z.1 i),
    (hf.tendsto z).eventually (d.position_local z.1 i)] with w hw hw'
  change slot (z.1.val i) (w.2.val (d.position z.1 i)) =
    slot (w.1.val i) (w.2.val (d.position w.1 i))
  rw [hw, hw']

/-- The status can be prescribed independently of the group entries. -/
def split : Mixed G L ≃ₜ Status L × Values G I where
  toFun x := (status x, d.entries x)
  invFun := d.assemble
  left_inv := d.assemble_entries
  right_inv z := Prod.ext (d.status_assemble z) (d.entries_assemble z)
  continuous_toFun := continuous_status.prodMk d.continuous_entries
  continuous_invFun := d.continuous_assemble

end Blocks

end Switch

end TopologyByExample.WeakProduct
