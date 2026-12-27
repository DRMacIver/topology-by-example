/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAssign

/-!
# Choosing close representatives of distinct fresh orbits

A finite pattern can be moved into distinct old orbits while
avoiding any given countable set and all its old images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

variable {G : Set Skew} {I : Type} {T : Set ℝ}

theorem ClosedGroup.reverse (h : ClosedGroup G) {x y : ℝ} (hy : y ∈ orbit G x) :
    x ∈ orbit G y := by
  obtain ⟨g, hg, rfl⟩ := hy
  exact ⟨_, h.symm hg, g.base.symm_apply_apply _⟩

private theorem change_coordinates (hc : ClosedGroup G) (hg : G.Countable)
    (ht : T.Countable) {A : Set I} (ha : A.Finite) {U : Set (I → ℝ)}
    (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ v ∈ U, (∀ i ∈ A, v i ∉ T) ∧ ∀ i ∈ A, ∀ j ∈ A, v j ∈ orbit G (v i) → i = j := by
  classical
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    obtain ⟨v, hv⟩ := hu
    exact ⟨v, hv, by simp⟩
  | @insert i A hi ha ih =>
    obtain ⟨v, hv, hn, hs⟩ := ih
    let f (x : ℝ) (j : I) := if j = i then x else v j
    have hf : Continuous f := by
      apply continuous_pi
      intro j
      by_cases he : j = i
      · simp only [f, he, ↓reduceIte]
        exact continuous_id
      simpa [f, he] using (continuous_const (X := ℝ) (y := v j))
    have he : f (v i) = v := by ext j; simp [f]; grind
    obtain ⟨a, b, h, hb⟩ := closed_interval (ho.preimage hf)
      ⟨v i, by rw [mem_preimage, he]; exact hv⟩
    let C := T ∪ ⋃ j ∈ A, orbit G (v j)
    have hC : C.Countable := ht.union (ha.countable.biUnion fun _ _ ↦ hg.image _)
    obtain ⟨x, hx, hx'⟩ := not_subset.mp
      (show ¬Icc a b ⊆ C from fun hl ↦ interval_uncountable h (hC.mono hl))
    have hm (j) (hj : j ∈ A) : f x j = v j := ite_eq_right (by rintro rfl; exact hi hj)
    have hz : f x i = x := ite_eq_left rfl
    have hw (j) (hj : j ∈ A) : x ∉ orbit G (v j) :=
      fun ho' ↦ hx' (Or.inr (mem_iUnion₂.mpr ⟨j, hj, ho'⟩))
    refine ⟨f x, hb hx, ?_, ?_⟩
    · rintro j (hji | hj)
      · rw [show j = i from hji, hz]
        exact fun h ↦ hx' (Or.inl h)
      rw [hm j hj]
      exact hn j hj
    rintro j (hji | hj) l (hli | hl) ho'
    · exact (show j = i from hji).trans (show l = i from hli).symm
    · rw [show j = i from hji, hz, hm l hl] at ho'
      exact (hw l hl (hc.reverse ho')).elim
    · rw [show l = i from hli, hz, hm j hj] at ho'
      exact (hw j hj ho').elim
    rw [hm j hj, hm l hl] at ho'
    exact hs j hj l hl ho'

theorem distinct_near [Finite I] (hc : ClosedGroup G) (hg : G.Countable)
    (ht : T.Countable) {z : I → ℝ} {U : Set (I → ℝ)} (hu : U ∈ 𝓝 z) :
    ∃ v ∈ U, Separate G v ∧ ∀ i, ∀ y ∈ orbit G (v i), y ∉ T := by
  have hC : (⋃ t ∈ T, orbit G t).Countable := ht.biUnion fun _ _ ↦ hg.image _
  obtain ⟨v, hv, hn, hs⟩ := change_coordinates hc hg hC finite_univ isOpen_interior
    ⟨z, mem_interior_iff_mem_nhds.mpr hu⟩
  exact ⟨v, interior_subset hv, fun i j ↦ hs i (mem_univ _) j (mem_univ _),
    fun i y hy hm ↦ hn i (mem_univ _) (mem_iUnion₂.mpr ⟨y, hm, hc.reverse hy⟩)⟩

end TopologyByExample.JonesGraph
