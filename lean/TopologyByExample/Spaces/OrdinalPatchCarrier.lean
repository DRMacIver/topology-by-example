/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchOrdinary

/-!
# One closed carrier

Keeping the original topology on a closed set and isolating its complement
is a special case of coherent compact patches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System

open Set Filter Topology

variable {P : System} {A : Set OmegaOne}

/-- The patches come from one closed set with a discrete complement. -/
structure Carrier (P : System) (A : Set OmegaOne) : Prop where
  closed : IsClosed A
  inside : ∀ a ∈ A, P.patch a = Iic a ∩ A
  outside : ∀ a ∉ A, P.patch a = {a}

/-- The patch system associated to a closed carrier. -/
def isolate (A : Set OmegaOne) (h : IsClosed A) : System := by
  classical
  refine ⟨fun a ↦ if a ∈ A then Iic a ∩ A else {a}, ?_, ?_, ?_, ?_⟩
  · intro a
    split
    · exact ⟨mem_Iic.mpr le_rfl, ‹a ∈ A›⟩
    exact mem_singleton _
  · intro a
    split
    · exact inter_subset_left
    exact singleton_subset_iff.mpr (mem_Iic.mpr le_rfl)
  · intro a
    split
    · exact (OmegaOne.isCompact_Iic a).inter_right h
    exact isCompact_singleton
  intro a x hx
  by_cases ha : a ∈ A
  · rw [ite_eq_left ha] at hx
    rw [ite_eq_left ha, ite_eq_left hx.2]
    rw [nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds
      ((OmegaOne.isOpen_Iic a).mem_nhds hx.1))]
    exact (nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds
      ((OmegaOne.isOpen_Iic x).mem_nhds (mem_Iic.mpr le_rfl)))).symm
  rw [ite_eq_right ha, mem_singleton_iff] at hx
  rw [hx]

theorem carrier_isolate (h : IsClosed A) : (isolate A h).Carrier A := by
  classical
  exact ⟨h, fun _ ha ↦ ite_eq_left ha, fun _ ha ↦ ite_eq_right ha⟩

namespace Carrier

variable (h : P.Carrier A)

include h

theorem isolated {x} (hx : x ∉ A) : IsOpen ({P.point x} : Set P.Space) := by
  simpa only [h.outside x hx, image_singleton] using P.open_patch x

theorem clopen : IsClopen (P.point '' A) := by
  refine ⟨(P.point.image_eq_preimage_symm A).symm ▸ h.closed.preimage
    (show Continuous P.point.symm from continuous_val), open_iff.mpr ?_⟩
  intro a ha
  rw [← mem_preimage, preimage_image_eq _ P.point.injective] at ha
  rw [preimage_image_eq _ P.point.injective, h.inside a ha]
  exact mem_nhdsWithin_inter_self

theorem continuous : ContinuousOn P.point A := by
  intro x hx
  rw [ContinuousWithinAt, P.nhds_eq, h.inside x hx,
    nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds
      ((OmegaOne.isOpen_Iic x).mem_nhds (mem_Iic.mpr le_rfl)))]
  exact tendsto_map

/-- The carrier has exactly its ordinal topology. -/
def homeo (h : P.Carrier A) : A ≃ₜ P.point '' A :=
  { P.point.image A with
    continuous_toFun := (continuousOn_iff_continuous_domRestrict.mp h.continuous).subtype_mk _
    continuous_invFun := (continuous_val.comp continuous_subtypeVal).subtype_mk _ }

theorem discrete_compl : DiscreteTopology (↥(P.point '' A)ᶜ) := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  have hx : x.val.val ∉ A := fun ha ↦ x.property ⟨_, ha, rfl⟩
  have he : ({x} : Set (↥(P.point '' A)ᶜ)) =
      Subtype.val ⁻¹' ({P.point x.val.val} : Set P.Space) := by
    ext y
    exact ⟨fun e ↦ congrArg Subtype.val (mem_singleton_iff.mp e), fun e ↦ Subtype.ext e⟩
  rw [he]
  exact (h.isolated hx).preimage continuous_subtypeVal

end Carrier

end TopologyByExample.OrdinalPatches.System
