/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StarMaps
public import TopologyByExample.Cardinals.AlmostHereditaryMaps
import Mathlib.Tactic.TypeStar

/-!
# Six covering bounds for unions of continuous images

For each bound, make selections on each image and combine them.
The weak Lindelöf degree requires only that the union of the images
be dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

open StarCover

universe u

variable {ι X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Cover a continuous image using at most the Lindelöf degree of the source. -/
theorem lindelofDegree_on_image {f : Y → X} (hf : Continuous f) {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    ∃ V ⊆ U, #V ≤ lindelofDegree Y ∧ ∀ y, f y ∈ ⋃₀ V := by
  obtain ⟨h₁, h₂⟩ := preimage_open_cover hf ho hu
  obtain ⟨A, ha, hm, he⟩ := exists_subcover_mk_le_lindelofDegree h₁ h₂
  obtain ⟨V, hv, hc, rfl⟩ := lift_subfamily ha
  rw [sUnion_image, ← preimage_sUnion] at he
  exact ⟨V, hv, hc.trans hm, fun y ↦ show y ∈ f ⁻¹' ⋃₀ V from he.symm ▸ mem_univ y⟩

variable {Z : ι → Type u} [∀ i, TopologicalSpace (Z i)] {f : ∀ i, Z i → X}
  {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hi : #ι ≤ κ) (hf : ∀ i, Continuous (f i))

include hk hi hf

/-- The union of the images need only be dense for the weak Lindelöf degree. -/
theorem weakLindelofDegree_le_of_ranges (hc : Dense (⋃ i, range (f i)))
    (hl : ∀ i, weakLindelofDegree (Z i) ≤ κ) : weakLindelofDegree X ≤ κ := by
  refine (weakLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  choose V hv hm he using fun i ↦ weakLindelofDegree_on_image (hf i) ho hu
  refine ⟨⋃ i, V i, iUnion_subset hv, mk_iUnion_le_of_bounds hk hi
    (fun i ↦ (hm i).trans (hl i)), fun x ↦ closure_minimal ?_ isClosed_closure (hc x)⟩
  refine iUnion_subset fun i ↦ range_subset_iff.mpr fun z ↦ ?_
  exact closure_mono (sUnion_mono (subset_iUnion V i)) (he i z)

variable (hc : (⋃ i, range (f i)) = univ)

include hc

/-- Lindelöf degree on a union of images. -/
theorem lindelofDegree_le_of_ranges (hl : ∀ i, lindelofDegree (Z i) ≤ κ) :
    lindelofDegree X ≤ κ := by
  refine (lindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  choose V hv hm he using fun i ↦ lindelofDegree_on_image (hf i) ho hu
  refine ⟨⋃ i, V i, iUnion_subset hv, mk_iUnion_le_of_bounds hk hi
    (fun i ↦ (hm i).trans (hl i)), eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, z, rfl⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, range (f i))
  exact sUnion_mono (subset_iUnion V i) (he i z)

/-- Almost Lindelöf degree on a union of images. -/
theorem almostLindelofDegree_le_of_ranges (hl : ∀ i, almostLindelofDegree (Z i) ≤ κ) :
    almostLindelofDegree X ≤ κ := by
  refine (almostLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  choose V hv hm he using fun i ↦ almostLindelofDegree_on_image (hf i) ho hu
  refine ⟨⋃ i, V i, iUnion_subset hv, mk_iUnion_le_of_bounds hk hi
    (fun i ↦ (hm i).trans (hl i)), fun x ↦ ?_⟩
  obtain ⟨i, z, rfl⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, range (f i))
  obtain ⟨v, h, hz⟩ := he i z
  exact ⟨v, subset_iUnion V i h, hz⟩

/-- Almost hereditary Lindelöf degree on a union of images. -/
theorem almostHereditaryLindelof_le_of_ranges (hl : ∀ i, almostHereditaryLindelof (Z i) ≤ κ) :
    almostHereditaryLindelof X ≤ κ := by
  refine (almostHereditaryLindelof_le_iff hk).mpr fun U ho ↦ ?_
  choose V hv hm he using fun i ↦ almostHereditaryLindelof_select_image (hf i) ho
  refine ⟨⋃ i, V i, iUnion_subset hv, mk_iUnion_le_of_bounds hk hi
    (fun i ↦ (hm i).trans (hl i)), fun x hx ↦ ?_⟩
  obtain ⟨i, z, rfl⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, range (f i))
  obtain ⟨v, h, hz⟩ := mem_iUnion₂.mp (he i z hx)
  exact mem_iUnion₂.mpr ⟨v, subset_iUnion V i h, hz⟩

/-- Weak extent on a union of images. -/
theorem weakExtent_le_of_ranges (hl : ∀ i, weakExtent (Z i) ≤ κ) :
    weakExtent X ≤ κ := by
  refine (weakExtent_le_iff hk).mpr fun U ho hu ↦ ?_
  choose A hm he using fun i ↦ weakExtent_on_image (hf i) ho hu
  refine ⟨⋃ i, A i, mk_iUnion_le_of_bounds hk hi
    (fun i ↦ (hm i).trans (hl i)), eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, z, rfl⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, range (f i))
  exact star_mono (subset_iUnion A i) (he i z)

/-- Star-Lindelöf degree on a union of images. -/
theorem starLindelofDegree_le_of_ranges (hl : ∀ i, starLindelofDegree (Z i) ≤ κ) :
    starLindelofDegree X ≤ κ := by
  refine (starLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  choose A hm hv he using fun i ↦ starLindelofDegree_on_image (hf i) ho hu
  refine ⟨⋃ i, A i, mk_iUnion_le_of_bounds hk hi (fun i ↦ (hm i).trans (hl i)),
    iUnion_subset hv, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, z, rfl⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, range (f i))
  exact star_mono (sUnion_mono (subset_iUnion A i)) (he i z)

end TopologyByExample.Cardinals
