/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.SeparableSlice
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.LocallyConvex.Separation

/-!
# Countable reduction for dentability

If there is no small slice, every point can be approximated by convex
combinations of points bounded away from it. Choose countably many
witnesses to this approximation and repeat at the chosen points. The
resulting countable subset cannot have arbitrarily small slices either.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A point in the closed convex hull is already in the closed convex
hull of some countable subset. -/
theorem exists_countable_subset_closure_convexHull {s : Set E} {x : E}
    (hx : x ∈ closure (convexHull ℝ s)) :
    ∃ t : Set E, t.Countable ∧ t ⊆ s ∧ x ∈ closure (convexHull ℝ t) := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
  have h (n : ℕ) : ∃ t : Finset E, ↑t ⊆ s ∧ u n ∈ convexHull ℝ (t : Set E) := by
    have hn := hu n
    rw [convexHull_eq_union_convexHull_finite_subsets] at hn
    obtain ⟨t, hts, ht⟩ := mem_iUnion₂.mp hn
    exact ⟨t, hts, ht⟩
  choose t hs hu' using h
  exact ⟨⋃ n, (t n : Set E), countable_iUnion fun n ↦ (t n).countable_toSet,
    iUnion_subset hs, mem_closure_iff_seq_limit.mpr ⟨u, fun n ↦
      convexHull_mono (subset_iUnion (fun i ↦ (t i : Set E)) n) (hu' n), ht⟩⟩

private theorem exists_denting_point {s : Set E} (hs : s.Nonempty) {ε : ℝ} (hε : 0 < ε)
    (h : ∀ t ⊆ s, t.Countable → t.Nonempty → HasSmallSlices t) :
    ∃ x ∈ s, x ∉ closure (convexHull ℝ (s \ ball x ε)) := by
  by_contra! hn
  have hstep (x : E) : ∃ t : Set E, t.Countable ∧ t ⊆ s \ ball x ε ∧
      (x ∈ s → x ∈ closure (convexHull ℝ t)) := by
    by_cases hx : x ∈ s
    · obtain ⟨t, ht, hts, hxt⟩ := exists_countable_subset_closure_convexHull (hn x hx)
      exact ⟨t, ht, hts, fun _ ↦ hxt⟩
    · exact ⟨∅, countable_empty, empty_subset _, fun h ↦ (hx h).elim⟩
  choose t ht hts ht' using hstep
  obtain ⟨x₀, hx₀⟩ := hs
  let U : ℕ → Set E := Nat.rec {x₀} (fun _ u ↦ ⋃ x ∈ u, t x)
  have hc (n : ℕ) : (U n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact ih.biUnion fun x _ ↦ ht x
  have hu (n : ℕ) : U n ⊆ s := by
    cases n with
    | zero => exact singleton_subset_iff.mpr hx₀
    | succ n => exact iUnion₂_subset fun x _ ↦ (hts x).trans sdiff_subset
  let T := ⋃ n, U n
  obtain ⟨f, a, ⟨x, hx, hfx⟩, hd⟩ := h T (iUnion_subset hu) (countable_iUnion hc)
    ⟨x₀, mem_iUnion.mpr ⟨0, mem_singleton _⟩⟩ ε hε
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  have hle : t x ⊆ {y | f y ≤ a} := by
    intro y hy
    change f y ≤ a
    apply le_of_not_gt
    intro hy'
    have hyT : y ∈ T := mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨x, hn, hy⟩⟩
    exact (hts x hy).2 (mem_ball.mpr (hd _ hyT hy' _ hx hfx))
  exact hfx.not_ge (closure_minimal (convexHull_min hle
    (convex_halfSpace_le f.toLinearMap.isLinear a)) (isClosed_le f.continuous continuous_const)
      (ht' x (hu n hn)))

/-- It suffices to find arbitrarily small slices on each nonempty countable subset. -/
theorem hasSmallSlices_of_forall_countable {s : Set E} (hs : s.Nonempty)
    (h : ∀ t ⊆ s, t.Countable → t.Nonempty → HasSmallSlices t) : HasSmallSlices s := by
  intro ε hε
  obtain ⟨x, hx, hn⟩ := exists_denting_point hs (half_pos hε) h
  obtain ⟨f, a, hlt, hfx⟩ := geometric_hahn_banach_closed_point
    (convex_convexHull ℝ _).closure isClosed_closure hn
  have hb (y : E) (hy : y ∈ s) (hfy : a < f y) : dist y x < ε / 2 := by
    by_contra h
    exact hfy.not_ge (hlt y (subset_closure (subset_convexHull _ _ ⟨hy, h⟩))).le
  exact ⟨f, a, ⟨x, hx, hfx⟩, fun y hy hfy z hz hfz ↦ (dist_triangle_right y z x).trans_lt
    (by linarith [hb y hy hfy, hb z hz hfz])⟩

end TopologyByExample.Banach
