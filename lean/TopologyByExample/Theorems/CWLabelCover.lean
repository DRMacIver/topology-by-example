/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Displacement and local labels on a compact CW complex

Use a shrinking of a finite ball cover of bounded order. A Lebesgue number
allows a point to be labelled by a set containing a whole ball around it.
Thus the labels of any small cluster are among the sets containing its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private theorem cover {d : ℕ} (hd : CoveringDimLe X d) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (m : ℕ) (b : Fin m → X) (v : X → Fin m) (r : ℝ), 0 < r ∧
      (∀ x y, dist x y < r → dist x (b (v y)) < δ) ∧
      ∀ x, (v '' ball x r).ncard ≤ d + 1 := by
  classical
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : X ↦ ball x δ)
    (fun _ ↦ isOpen_ball) (fun x _ ↦ Set.mem_iUnion.mpr ⟨x, mem_ball_self hδ⟩)
  let b : Fin (Fintype.card s) → X := fun i ↦ (Fintype.equivFin s).symm i
  have hc : (⋃ i, ball (b i) δ) = Set.univ := by
    refine Set.eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hx⟩ := Set.mem_iUnion₂.mp (hs (Set.mem_univ x))
    exact Set.mem_iUnion.mpr ⟨Fintype.equivFin s ⟨y, hy⟩, by simpa [b] using hx⟩
  obtain ⟨V, hVo, hsub, hcov, hord⟩ := hd _ _ (fun _ ↦ isOpen_ball) hc
  obtain ⟨r, hr, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hVo hcov.ge
  choose v hv using fun y : X ↦ hball y (Set.mem_univ y)
  refine ⟨_, b, v, r, hr, fun x y h ↦ hsub _ (hv y h), fun x ↦ ?_⟩
  refine (Set.ncard_le_ncard ?_).trans (hord x)
  rintro _ ⟨y, hy, rfl⟩
  exact hv y (mem_ball_comm.mp hy)

private theorem displacement (f : C(X, X)) (hf : ∀ x, f x ≠ x) :
    ∃ r : ℝ, 0 < r ∧ ∀ x, r ≤ dist (f x) x := by
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨1, zero_lt_one, isEmptyElim⟩
  | inr h =>
    obtain ⟨x, _, hx⟩ := isCompact_univ.exists_isMinOn Set.univ_nonempty
      (f.continuous.dist continuous_id).continuousOn
    exact ⟨_, dist_pos.mpr (hf x), fun y ↦ hx (Set.mem_univ y)⟩

/-- A fixed-point-free map moves each point a uniformly positive distance. At any
scale `δ`, pick labels approximating the points to that scale, so that at most
`d + 1` labels occur in any sufficiently small ball, independently of `δ`. -/
theorem label_cover [CWComplexSpace X] (f : C(X, X)) (hf : ∀ x, f x ≠ x) :
    ∃ ε : ℝ, 0 < ε ∧ (∀ x, ε ≤ dist x (f x)) ∧ ∃ d : ℕ, ∀ δ : ℝ, 0 < δ →
      ∃ (m : ℕ) (b : Fin m → X) (v : X → Fin m) (r : ℝ), 0 < r ∧
        ∀ n : ℕ, ∀ w : Fin (n + 1) → Fin m, StrictMono w → ∀ y : X,
          (∀ i, ∃ z, dist z y < r ∧ v z = w i) → n ≤ d ∧ ∀ i, dist (b (w i)) y < δ := by
  obtain ⟨ε, hε, hmove⟩ := displacement f hf
  obtain ⟨d, hd⟩ := (cw_compact_finiteDimensional (X := X)).out
  refine ⟨ε, hε, fun x ↦ by rw [dist_comm]; exact hmove x, d, fun δ hδ ↦ ?_⟩
  obtain ⟨m, b, v, r, hr, hclose, hcount⟩ := cover hd hδ
  refine ⟨m, b, v, r, hr, fun n w hw y hy ↦ ⟨?_, fun i ↦ ?_⟩⟩
  · have hsub : Set.range w ⊆ v '' ball y r := by
      rintro _ ⟨i, rfl⟩
      exact hy i
    have hle := (Set.ncard_le_ncard hsub).trans (hcount y)
    simpa [Set.ncard_range_of_injective hw.injective] using hle
  · obtain ⟨z, hz, hv⟩ := hy i
    rw [← hv, dist_comm]
    exact hclose y z (by rwa [dist_comm])

end TopologyByExample.CWComplexes.Lefschetz
