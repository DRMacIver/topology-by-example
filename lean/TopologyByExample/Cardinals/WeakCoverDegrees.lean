/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Weak and almost Lindelöf degrees

For the weak degree take the closure after forming the union. For the
almost degree take closures before forming the union. The latter agrees
with the ordinary Lindelöf degree in regular spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- The least infinite bound on the number of members of an open cover
needed to have dense union. -/
def weakLindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  coverReduction (X := X) (fun U ↦ ⋃₀ U = univ) (fun V ↦ Dense (⋃₀ V))

/-- The least infinite bound on the number of members of an open cover
whose individual closures suffice to cover the space. -/
def almostLindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  coverReduction (X := X) (fun U ↦ ⋃₀ U = univ)
    (fun V ↦ ∀ x, ∃ v ∈ V, x ∈ closure v)

/-- The infinite minimum for the weak Lindelöf degree. -/
theorem aleph0_le_weakLindelofDegree (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ weakLindelofDegree X := le_max_left _ _

/-- The infinite minimum for the almost Lindelöf degree. -/
theorem aleph0_le_almostLindelofDegree (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ almostLindelofDegree X := le_max_left _ _

/-- Test the weak Lindelöf degree against any infinite bound. -/
theorem weakLindelofDegree_le_iff (hκ : ℵ₀ ≤ κ) :
    weakLindelofDegree X ≤ κ ↔ ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V ⊆ U, #V ≤ κ ∧ Dense (⋃₀ V) :=
  coverReduction_le_iff (fun _ h ↦ h.symm ▸ dense_univ) hκ

private theorem closures_cover {U : Set (Set X)} (h : ⋃₀ U = univ) :
    ∀ x, ∃ u ∈ U, x ∈ closure u := by
  intro x
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (h.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  exact ⟨u, hu, subset_closure hx⟩

/-- Test the almost Lindelöf degree against any infinite bound. -/
theorem almostLindelofDegree_le_iff (hκ : ℵ₀ ≤ κ) :
    almostLindelofDegree X ≤ κ ↔ ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V ⊆ U, #V ≤ κ ∧ ∀ x, ∃ v ∈ V, x ∈ closure v :=
  coverReduction_le_iff (fun _ ↦ closures_cover) hκ

/-- The countable case of the weak degree. -/
theorem weakLindelofDegree_eq_aleph0_iff :
    weakLindelofDegree X = ℵ₀ ↔ WeaklyLindelofSpace X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_weakLindelofDegree X),
    weakLindelofDegree_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-- The closure of a union contains the closure of every member. -/
theorem weakLindelofDegree_le_almostLindelofDegree (X : Type u) [TopologicalSpace X] :
    weakLindelofDegree X ≤ almostLindelofDegree X := by
  have hk := aleph0_le_almostLindelofDegree X
  refine (weakLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hm, he⟩ := (almostLindelofDegree_le_iff hk).mp le_rfl U ho hu
  refine ⟨V, hv, hm, fun x ↦ ?_⟩
  obtain ⟨v, hh, hx⟩ := he x
  exact closure_mono (subset_sUnion_of_mem hh) hx

/-- A subcover still covers after taking closures individually. -/
theorem almostLindelofDegree_le_lindelofDegree (X : Type u) [TopologicalSpace X] :
    almostLindelofDegree X ≤ lindelofDegree X := by
  have hk := aleph0_le_lindelofDegree X
  refine (almostLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hm, he⟩ := (lindelofDegree_le_iff hk).mp le_rfl U ho hu
  exact ⟨V, hv, hm, closures_cover he⟩

/-- Shrinking the cover pointwise makes selection by closures sufficient for a subcover. -/
theorem lindelofDegree_le_almostLindelofDegree (X : Type u) [TopologicalSpace X]
    [RegularSpace X] : lindelofDegree X ≤ almostLindelofDegree X := by
  have hk := aleph0_le_almostLindelofDegree X
  refine (lindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  let A := {v : Set X | IsOpen v ∧ ∃ u ∈ U, closure v ⊆ u}
  have hA : ⋃₀ A = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hm, hxu⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃₀ U)
    obtain ⟨C, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset ((ho _ hm).mem_nhds hxu)
    exact mem_sUnion.mpr ⟨interior C, ⟨isOpen_interior, u, hm,
      (closure_minimal interior_subset hc).trans hs⟩, mem_interior_iff_mem_nhds.mpr hn⟩
  obtain ⟨V, hv, hm, he⟩ := (almostLindelofDegree_le_iff hk).mp le_rfl A (fun _ h ↦ h.1) hA
  choose f hf hs using fun v : V ↦ (hv v.property).2
  refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hm, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨v, hh, hx⟩ := he x
  exact mem_sUnion.mpr ⟨_, mem_range_self _, hs ⟨v, hh⟩ hx⟩

/-- Take a maximal disjoint family of nonempty open sets refining the
cover. Its union is dense, and one original member per set suffices. -/
theorem weakLindelofDegree_le_cellularity (X : Type u) [TopologicalSpace X] :
    weakLindelofDegree X ≤ cellularity X := by
  have hk := aleph0_le_cellularity X
  refine (weakLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  let G := {v : Set X | IsOpen v ∧ v.Nonempty ∧ ∃ u ∈ U, v ⊆ u}
  obtain ⟨D, hD⟩ := zorn_subset {D : Set (Set X) | D ⊆ G ∧ D.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ h ↦ (hc h).2⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  have hm := (cellularity_le_iff hk).mp le_rfl D
    (fun _ h ↦ ⟨(hD.prop.1 h).1, (hD.prop.1 h).2.1⟩) hD.prop.2
  choose f hf hs using fun d : D ↦ (hD.prop.1 d.property).2.2
  refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hm, dense_iff_inter_open.mpr ?_⟩
  rintro W hw ⟨x, hx⟩
  obtain ⟨u, hU, hxu⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  by_contra h
  have hv : W ∩ u ∈ G := ⟨hw.inter (ho _ hU), ⟨x, hx, hxu⟩, u, hU, inter_subset_right⟩
  have hd : ∀ d ∈ D, Disjoint (W ∩ u) d := fun d hh ↦
    disjoint_left.mpr fun y hy hyd ↦ h ⟨y, hy.1, mem_sUnion.mpr
      ⟨f ⟨d, hh⟩, mem_range_self _, hs ⟨d, hh⟩ hyd⟩⟩
  have hi : insert (W ∩ u) D ⊆ G ∧ (insert (W ∩ u) D).PairwiseDisjoint id :=
    ⟨insert_subset hv hD.prop.1, hD.prop.2.insert fun d h _ ↦ hd d h⟩
  have hmem := hD.2 hi (subset_insert _ _) (mem_insert (W ∩ u) D)
  exact hv.2.1.ne_empty (disjoint_self.mp (hd _ hmem))

end TopologyByExample.Cardinals
