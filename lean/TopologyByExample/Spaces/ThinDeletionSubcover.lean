/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionDifference
public import TopologyByExample.Cardinals.SparseTwin002

/-!
# A subcover bound for every subspace

Countably many original open parts cover the subspace.
One extra choice per omitted point costs at most the
deletion bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals IdealRefinement

variable {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X]
  {κ : Cardinal.{0}}

theorem subcover_bound : hereditaryLindelof (Space X κ) ≤ max ℵ₀ κ := by
  classical
  have hκ : ℵ₀ ≤ max ℵ₀ κ := le_max_left _ _
  refine (hereditaryLindelof_le_iff hκ).mpr fun S ↦
    (lindelofDegree_le_iff hκ).mpr fun 𝒰 ho he ↦ ?_
  let p : S → X := fun x ↦ toBase x.val
  have hi : Injective p := toBase.injective.comp Subtype.val_injective
  have hm (U : 𝒰) : ∃ V N : Set X, IsOpen V ∧ N ∈ ideal X κ ∧
      U.val = p ⁻¹' (V \ N) := by
    obtain ⟨A, ha, hs⟩ := isOpen_induced_iff.mp (ho _ U.property)
    obtain ⟨V, N, hv, hn, h⟩ := represent ha
    exact ⟨V, N, hv, hn, by rw [← hs, h]; rfl⟩
  choose V N hv hn hs using hm
  obtain ⟨J, hj, hJ⟩ := eq_open_union_countable V hv
  have pick (x : S) : ∃ U : 𝒰, x ∈ U.val := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by rw [he]; exact mem_univ _)
    exact ⟨⟨U, hu⟩, hx⟩
  choose U hU using pick
  let R := p ⁻¹' ⋃ i ∈ J, N i
  have hr : #R ≤ max ℵ₀ κ := (mk_preimage_of_injective p _ hi).trans
    (covered_size hj fun i ↦ (mem_ideal.mp (hn i)).2)
  let B := J ∪ U '' R
  have hb : #B ≤ max ℵ₀ κ := (mk_union_le _ _).trans (Cardinal.add_le_of_le hκ
    ((le_aleph0_iff_set_countable.mpr hj).trans hκ) (mk_image_le.trans hr))
  refine ⟨Subtype.val '' B, Subtype.coe_image_subset _ _, mk_image_le.trans hb,
    eq_univ_of_forall fun x ↦ ?_⟩
  by_cases hx : x ∈ R
  · have h : U x ∈ B := .inr (mem_image_of_mem _ hx)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ h, hU x⟩
  have hu := hU x
  rw [hs] at hu
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hJ.ge (mem_iUnion.mpr ⟨U x, hu.1⟩))
  have hb' : i ∈ B := .inl hi
  refine mem_sUnion.mpr ⟨_, mem_image_of_mem _ hb', ?_⟩
  rw [hs]
  exact ⟨hxi, fun h ↦ hx (mem_iUnion₂.mpr ⟨i, hi, h⟩)⟩

end TopologyByExample.ThinDeletion
