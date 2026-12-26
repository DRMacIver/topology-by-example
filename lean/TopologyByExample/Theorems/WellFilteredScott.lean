/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# Well-filtered C-spaces have the Scott topology

Well-filteredness makes each open set Scott-open. The C-space condition gives
the reverse inclusion. Both arguments work directly in the specialisation
preorder and do not require uniqueness of least upper bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {U : Set X}

/-- In a well-filtered space, an open set containing a least upper bound of a
nonempty directed set meets that directed set. -/
theorem WellFilteredSpace.isScottOpenSpec [WellFilteredSpace X] (hU : IsOpen U) :
    IsScottOpenSpec U := by
  refine ⟨IsOpen.isSaturated hU, fun D hD hd s hs hsu ↦ ?_⟩
  let up (d : X) := {z | SpecLE d z}
  have hdir : DirectedOn (· ⊇ ·) (up '' D) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hd a ha b hb
    exact ⟨up c, mem_image_of_mem _ hc, fun _ h ↦ hac.trans h, fun _ h ↦ hbc.trans h⟩
  have hcompact : ∀ K ∈ up '' D, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨d, _, rfl⟩
    rw [show up d = saturation {d} from (saturation_singleton_eq d).symm]
    exact ⟨isCompact_saturation_singleton d, isSaturated_saturation _⟩
  have hsub : ⋂₀ (up '' D) ⊆ U := by
    intro z hz
    have hsz := hs.2 z fun d hd ↦ hz (up d) (mem_image_of_mem _ hd)
    exact specLE_iff_forall_isOpen.mp hsz U hU hsu
  obtain ⟨_, ⟨d, hd, rfl⟩, h⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
    _ (hD.image up) hdir hcompact U hU hsub
  exact ⟨d, hd, h (specLE_refl d)⟩

/-- In a C-space, every Scott-open set of the specialisation preorder is open. -/
theorem CSpace.isOpen_of_isScottOpenSpec [CSpace X] (hU : IsScottOpenSpec U) :
    IsOpen U := by
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  let up (y : X) := {z | SpecLE y z}
  have le {y z : X} (h : z ∈ interior (up y)) : SpecLE y z :=
    show z ∈ up y from interior_subset h
  let D := {y : X | x ∈ interior (up y)}
  have meet (W : Set X) (hW : IsOpen W) (hw : x ∈ W) : ∃ y ∈ D, y ∈ W := by
    obtain ⟨y, hy, h⟩ := CSpace.exists_mem_interior_saturation W hW x hw
    rw [saturation_singleton_eq] at h
    exact ⟨y, h, hy⟩
  obtain ⟨a, ha, _⟩ := meet univ isOpen_univ (mem_univ _)
  have hd : DirectedOn SpecLE D := by
    intro y hy z hz
    obtain ⟨w, hw, hwy, hwz⟩ := meet (interior (up y) ∩ interior (up z))
      (isOpen_interior.inter isOpen_interior) ⟨hy, hz⟩
    exact ⟨w, hw, le hwy, le hwz⟩
  have hs : IsSpecLUB D x := by
    refine ⟨fun _ hy ↦ le hy, fun z hz ↦ specLE_iff_forall_isOpen.mpr ?_⟩
    intro W hW hw
    obtain ⟨y, hy, hyw⟩ := meet W hW hw
    exact specLE_iff_forall_isOpen.mp (hz y hy) W hW hyw
  obtain ⟨y, hy, hyu⟩ := hU.2 D ⟨a, ha⟩ hd x hs hx
  exact ⟨interior (up y), interior_subset.trans (isSaturated_iff_forall_specLE.mp hU.1 y hyu),
    isOpen_interior, hy⟩

/-- Every well-filtered C-space has the Scott topology of its specialisation preorder. -/
theorem scottTopologySpace_of_cSpace_of_wellFilteredSpace [CSpace X] [WellFilteredSpace X] :
    ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec _ :=
    ⟨WellFilteredSpace.isScottOpenSpec, CSpace.isOpen_of_isScottOpenSpec⟩

end TopologyByExample
