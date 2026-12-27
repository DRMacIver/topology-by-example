/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreLiveTopology
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Components as finite powers of the group

For finite centre activity all live sets are finite. Restriction to
those coordinates identifies a component with a finite power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

namespace LiveBlock

variable {I G : Type} [One G] [TopologicalSpace G] [PreconnectedSpace G] {L : Set I}

/-- Coordinates for a component with finitely many active positions. -/
def componentPower (x : Mixed G L) (hf : (live x).Finite) :
    (live x → G) ≃ₜ connectedComponent x where
  toFun v := ⟨write hf v x, (component_iff x _).mpr fun i ↦ by
    by_cases hi : i ∈ live x
    · exact (write_mem hf v x i hi).trans (live_bit x i)
    rw [write_off hf v x hi]⟩
  invFun y := read (live x) y.val
  left_inv v := read_write hf Subset.rfl v x
  right_inv y := by
    have h := (component_iff x _).mp y.property
    have hp : y.val ∈ pattern G L (live x) (live x) :=
      fun i _ ↦ (h i).trans (live_bit _ _).symm
    refine Subtype.ext (write_read hf hp fun i hi ↦ ?_)
    have hy : i ∉ live y.val := fun he ↦ hi ((h i).symm.trans he)
    rw [outside_live x hi, outside_live y.val hy]
  continuous_toFun := (continuous_write hf continuous_id continuous_const).subtype_mk _
  continuous_invFun := continuous_read.comp continuous_subtypeVal

theorem orbit_necessary (hl : L.Finite) {x y : Mixed G L}
    (he : ∃ f : Mixed G L ≃ₜ Mixed G L, f x = y) :
    Nonempty ((live x → G) ≃ₜ (live y → G)) := by
  obtain ⟨f, rfl⟩ := he
  have h (z : Mixed G L) : z ∈ connectedComponent x ↔ f z ∈ connectedComponent (f x) := by
    refine ⟨fun hz ↦ f.continuous.mapsTo_connectedComponent _ hz, fun hz ↦ ?_⟩
    simpa only [f.symm_apply_apply] using f.symm.continuous.mapsTo_connectedComponent _ hz
  exact ⟨((componentPower x (live_finite hl x)).trans (f.subtype h)).trans
    (componentPower (f x) (live_finite hl _)).symm⟩

end LiveBlock

end TopologyByExample.WeakProduct.Switch
