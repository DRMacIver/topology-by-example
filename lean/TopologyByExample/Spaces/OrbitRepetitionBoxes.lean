/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionTruncations

/-!
# Boxes in orbit repetition spaces

The intersection of a preconnected product with the orbit repetition
space is preconnected. Finite changes from any one of its points give
a dense preconnected subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- Coordinate restrictions on orbit-repeating tuples. -/
def box (s : ℕ → Set X) : Set (Space X) :=
  Subtype.val ⁻¹' univ.pi s

theorem box_univ : box (fun _ ↦ (univ : Set X)) = univ :=
  eq_univ_of_forall fun _ _ _ ↦ mem_univ _

/-- Any neighbourhood property admitting a basis in X, and holding on X
itself, can be imposed coordinatewise on a smaller box. -/
theorem exists_box (P : Set X → Prop) (h : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, P V ∧ V ⊆ U)
    (hp : P univ) {x : Space X} {W : Set (Space X)} (hw : W ∈ 𝓝 x) :
    ∃ s : ℕ → Set X, box s ∈ 𝓝 x ∧ (∀ i, P (s i)) ∧ box s ⊆ W := by
  classical
  obtain ⟨V, hv, hs⟩ := (mem_nhds_induced _ _ _).mp hw
  rw [nhds_pi, Filter.mem_pi] at hv
  obtain ⟨J, hj, t, ht, htv⟩ := hv
  choose u hu hup hut using fun i ↦ h (x.val i) (t i) (ht i)
  let s := J.piecewise u fun _ ↦ univ
  refine ⟨s, ?_, ?_, ?_⟩
  · apply continuous_subtypeVal.continuousAt.preimage_mem_nhds
    rw [univ_pi_piecewise_univ]
    exact set_pi_mem_nhds hj fun i _ ↦ hu i
  · intro i
    by_cases hi : i ∈ J
    · rw [show s i = u i from piecewise_eq_of_mem _ _ _ hi]
      exact hup i
    rw [show s i = univ from piecewise_eq_of_notMem _ _ _ hi]
    exact hp
  intro y hy
  apply hs
  apply htv
  intro i hi
  have hyi : y.val i ∈ s i := hy i trivial
  rw [show s i = u i from piecewise_eq_of_mem _ _ _ hi] at hyi
  exact hut i hyi

/-- The preconnected product argument still works on the repetition space. -/
theorem box_preconnected {s : ℕ → Set X} (hc : ∀ i, IsPreconnected (s i)) :
    IsPreconnected (box s) := by
  rcases eq_empty_or_nonempty (box s) with he | ⟨x, hx⟩
  · rw [he]
    exact isPreconnected_empty
  let D := fun n ↦ truncate x n '' univ.pi s
  have hD : IsPreconnected (⋃ n, D n) := by
    refine isPreconnected_iUnion ⟨x, mem_iInter.mpr fun n ↦ ⟨x.val, hx, truncate_self x n⟩⟩ ?_
    exact fun n ↦ (isPreconnected_univ_pi hc).image _ (continuous_truncate x n).continuousOn
  refine hD.subset_closure (iUnion_subset fun n ↦ ?_) ?_
  · rintro _ ⟨y, hy, rfl⟩ i _
    change (if i < n then y i else x.val i) ∈ s i
    split
    · exact hy i trivial
    exact hx i trivial
  intro y hy
  exact mem_closure_of_tendsto (tendsto_truncate x y) (.of_forall fun n ↦
    mem_iUnion.mpr ⟨n, y.val, hy, rfl⟩)

end TopologyByExample.OrbitRepetition
