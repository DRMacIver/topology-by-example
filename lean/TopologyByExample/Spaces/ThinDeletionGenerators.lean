/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionExtent

/-!
# Generating families of deletions

At the countable bound one can use all permitted deletions.
At the full bound closed nowhere dense supersets suffice,
provided the centre of each neighbourhood is retained.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
  {κ : Cardinal.{0}}

/-- A cofinal family of deletions of size at most continuum. -/
def Controlled (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) : Prop :=
  ∃ C : Set (Set X), #C ≤ 𝔠 ∧ (∀ F ∈ C, F ∈ ideal X κ) ∧
    ∀ E ∈ ideal X κ, ∃ F ∈ C, E ⊆ F

omit [TopologicalSpace X] [SecondCountableTopology X] in
theorem small_sets (h : #X ≤ 𝔠) : #{F : Set X | #F ≤ ℵ₀} ≤ 𝔠 :=
  (mk_bounded_set_le X ℵ₀).trans
    ((power_le_power_right (max_le h aleph0_le_continuum)).trans_eq continuum_power_aleph0)

omit [SecondCountableTopology X] in
theorem control_small (h : #X ≤ 𝔠) : Controlled X ℵ₀ := by
  refine ⟨{E | E ∈ ideal X ℵ₀}, (mk_le_mk_of_subset ?_).trans (small_sets h),
    fun _ hx ↦ hx, fun E he ↦ ⟨E, he, Subset.rfl⟩⟩
  exact fun _ he ↦ (mem_ideal.mp he).2.trans (max_le le_rfl le_rfl)

theorem control_full (h : #X ≤ 𝔠) (hk : #X ≤ κ) : Controlled X κ := by
  let C : Set (Set X) := {F | IsClosed F ∧ IsNowhereDense F}
  refine ⟨C, ?_, fun _ he ↦ full_mem hk he.2, fun E he ↦
    ⟨closure E, ⟨isClosed_closure, (mem_ideal.mp he).1.closure⟩, subset_closure⟩⟩
  let S : Set (Set X) := {F | #F ≤ ℵ₀}
  have hs : C ⊆ closure '' S := by
    rintro F ⟨hc, -⟩
    obtain ⟨D, hd, hm, hs⟩ := exists_countable_dense_subset F
    exact ⟨D, le_aleph0_iff_set_countable.mpr hd, (closure_minimal hm hc).antisymm hs⟩
  exact (mk_le_mk_of_subset hs).trans (mk_image_le.trans (small_sets h))

end TopologyByExample.ThinDeletion
