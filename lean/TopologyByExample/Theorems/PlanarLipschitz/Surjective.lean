/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Sequences
import Mathlib.Topology.Sequences
import Mathlib.Tactic.Linarith

/-!
# Nonexpansive maps are isometries on their surjective parts

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private theorem close_pair (u v : ℕ → X) {ε : ℝ} (hε : 0 < ε) :
    ∃ i j, i < j ∧ dist (u i) (u j) < ε ∧ dist (v i) (v j) < ε := by
  obtain ⟨_, -, φ, hφ, ht⟩ := isCompact_univ.tendsto_subseq
    (x := fun n ↦ (u n, v n)) fun _ ↦ mem_univ _
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp ht.cauchySeq ε hε
  refine ⟨φ N, φ (N + 1), hφ (Nat.lt_succ_self N), ?_⟩
  simpa only [Function.comp_apply, Prod.dist_eq, max_lt_iff] using hN N le_rfl (N + 1) N.le_succ

/-- A nonexpansive map of a compact metric space preserves distances
between any two points that admit preimages of all orders. -/
theorem isometric_on_all_ranges {f : X → X} (hf : ∀ x y, dist (f x) (f y) ≤ dist x y)
    {x y : X} (hx : ∀ n : ℕ, x ∈ range f^[n]) (hy : ∀ n : ℕ, y ∈ range f^[n]) :
    dist (f x) (f y) = dist x y := by
  refine le_antisymm (hf x y) ?_
  by_contra! h
  let ε := (dist x y - dist (f x) (f y)) / 2
  have hp : 0 < ε := half_pos (sub_pos.mpr h)
  choose u hu using hx
  choose v hv using hy
  have hi (n : ℕ) (z w : X) : dist (f^[n] z) (f^[n] w) ≤ dist z w := by
    induction n with
    | zero => exact le_rfl
    | succ n ih =>
      rw [iterate_succ_apply', iterate_succ_apply']
      exact (hf _ _).trans ih
  obtain ⟨i, j, hij, hu', hv'⟩ := close_pair u v hp
  have h₁ := (hi (i + 1) (u i) (u j)).trans_lt hu'
  have h₂ := (hi (i + 1) (v i) (v j)).trans_lt hv'
  rw [iterate_succ_apply', hu] at h₁
  rw [iterate_succ_apply', hv] at h₂
  have h₃ := hi (j - (i + 1)) (f^[i + 1] (u j)) (f^[i + 1] (v j))
  rw [← iterate_add_apply, ← iterate_add_apply, Nat.sub_add_cancel hij, hu, hv] at h₃
  have h₄ := dist_triangle4 (f^[i + 1] (u j)) (f x) (f y) (f^[i + 1] (v j))
  unfold ε at h₁ h₂
  linarith [dist_comm (f x) (f^[i + 1] (u j)), dist_comm (f y) (f^[i + 1] (v j))]

/-- It is enough that the points lie in a set covered by its own
image. The set need not be closed. -/
theorem isometric_of_surjOn {f : X → X} (hf : ∀ x y, dist (f x) (f y) ≤ dist x y)
    {A : Set X} (ha : SurjOn f A A) {x y : X} (hx : x ∈ A) (hy : y ∈ A) :
    dist (f x) (f y) = dist x y := by
  have hi (n : ℕ) : SurjOn f^[n] A A := by
    induction n with
    | zero => exact surjOn_id _
    | succ n ih => exact ih.comp ha
  exact isometric_on_all_ranges hf (fun n ↦ image_subset_range _ _ (hi n hx))
    (fun n ↦ image_subset_range _ _ (hi n hy))

end TopologyByExample.PlanarLipschitz
