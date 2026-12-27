/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionAlpha
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Representing a refined open set by one deletion

Countably many original pieces control the size of the deleted
set. Its nowhere denseness follows separately from the boundary
of the original interior.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

omit [TopologicalSpace X] in
theorem covered_size {ι : Type} {J : Set ι} (hj : J.Countable) {E : ι → Set X}
    (he : ∀ i, #(E i) ≤ max ℵ₀ κ) :
    #(⋃ i ∈ J, E i) ≤ max ℵ₀ κ :=
  (mk_biUnion_le E J).trans (Cardinal.mul_le_of_le (le_max_left _ _)
    ((le_aleph0_iff_set_countable.mpr hj).trans (le_max_left _ _)) (ciSup_le' fun i ↦ he i))

theorem difference [HereditarilyLindelofSpace X] {A : Set X}
    (ha : IsOpen (toBase (J := ideal X κ) ⁻¹' A)) :
    ∃ U E : Set X, IsOpen U ∧ E ∈ ideal X κ ∧ U \ E = A := by
  choose V hv hx N hn hs using fun x : A ↦ isOpen_iff.mp ha (toBase.symm x.val) x.property
  let U := ⋃ x, V x
  have hsub : A ⊆ U := fun x hy ↦ mem_iUnion.mpr ⟨⟨x, hy⟩, hx _⟩
  have hcl : U ⊆ closure (interior A) :=
    iUnion_subset fun x ↦ patch (hv x) (mem_ideal.mp (hn x)).1 (hs x)
  refine ⟨U, U \ A, isOpen_iUnion hv, ⟨trace hcl, ?_⟩,
    sdiff_sdiff_right_self.trans (inter_eq_self_of_subset_right hsub)⟩
  obtain ⟨J, hj, he⟩ := eq_open_union_countable V hv
  refine (mk_le_mk_of_subset ?_).trans
    (covered_size hj fun x ↦ (mem_ideal.mp (hn x)).2)
  intro y hy
  obtain ⟨x, hxj, hyx⟩ := mem_iUnion₂.mp (he.ge hy.1)
  exact mem_iUnion₂.mpr ⟨x, hxj, by_contra fun h ↦ hy.2 (hs x ⟨hyx, h⟩)⟩


theorem represent [HereditarilyLindelofSpace X] {A : Set (Space X κ)} (ha : IsOpen A) :
    ∃ V N : Set X, IsOpen V ∧ N ∈ ideal X κ ∧ A = toBase ⁻¹' (V \ N) := by
  let S := toBase '' A
  have he : toBase ⁻¹' S = A := preimage_image_eq _ toBase.injective
  obtain ⟨V, N, hv, hn, h⟩ := difference (show IsOpen (toBase ⁻¹' S) from he.symm ▸ ha)
  exact ⟨V, N, hv, hn, by rw [h, he]⟩


end TopologyByExample.ThinDeletion
