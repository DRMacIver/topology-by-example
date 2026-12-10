/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.BranchingTree.Basic
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Every compact subset of the branching tree has empty interior

In each open ball one can find a point on a finite edge. Infinitely many
children start at the same rational position arbitrarily near that point.
Traveling a fixed positive distance along each of those children yields an
infinite uniformly separated sequence in the ball.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter Function Metric

namespace TopologyByExample.OpenProblems.Solutions.BranchingTree

private theorem rational_near (t : unitInterval) {r : ℝ} (hr : 0 < r) :
    ∃ q : {z : ℚ // 0 < z ∧ z < 1}, |(q.val : ℝ) - t| < r := by
  have h : max 0 ((t : ℝ) - r) < min 1 ((t : ℝ) + r) := by
    rw [max_lt_iff, lt_min_iff, lt_min_iff]
    constructor <;> constructor <;> linarith [t.property.1, t.property.2]
  obtain ⟨q, hl, hu⟩ := exists_rat_btwn h
  obtain ⟨hq0, hqt₁⟩ := max_lt_iff.mp hl
  obtain ⟨hq1, hqt₂⟩ := lt_min_iff.mp hu
  exact ⟨⟨q, by exact_mod_cast hq0, by exact_mod_cast hq1⟩, abs_lt.2 ⟨by linarith, by linarith⟩⟩

private theorem child_dist (w : Word) (q : {z : ℚ // 0 < z ∧ z < 1}) {m n : ℕ} (hmn : m ≠ n)
    (s : unitInterval) :
    scale ((q, m) :: w) * (s : ℝ) ≤ dist (point ((q, m) :: w) s) (point ((q, n) :: w) s) := by
  let a : Word := (q, m) :: w
  let b : Word := (q, n) :: w
  have hab : a ≠ b := by simpa [a, b] using hmn
  have h := lp.norm_apply_le_norm (E := fun _ : Word ↦ ℝ) ENNReal.top_ne_zero
    (edge a s - edge b s) a
  change |edge a s a - edge b s a| ≤ _ at h
  rw [edge_self, edge_coord_zero _ (show b.length ≤ a.length from le_rfl) hab,
    sub_zero, abs_of_nonneg (mul_nonneg (scale_pos _).le s.property.1)] at h
  change scale a * (s : ℝ) ≤ dist (edge a s) (edge b s)
  rwa [dist_eq_norm]

private theorem no_compact_ball (K : Set Space) (hK : IsCompact K) (w : Word) (t : unitInterval)
    {r : ℝ} (hr : 0 < r) (hball : ball (point w t) r ⊆ K) : False := by
  obtain ⟨q, hq⟩ := rational_near t (half_pos hr)
  let u : unitInterval := ⟨(q.val : ℝ), by exact_mod_cast q.property.1.le,
    by exact_mod_cast q.property.2.le⟩
  let s : unitInterval := ⟨min 1 (r / 4), le_min zero_le_one (by positivity), min_le_left ..⟩
  have hs : 0 < (s : ℝ) := lt_min (by norm_num) (by positivity)
  let z (n : ℕ) := point ((q, n) :: w) s
  have hstart (n : ℕ) : point ((q, n) :: w) 0 = point w u := by
    apply Subtype.ext; change edge _ 0 = _; rw [edge_zero, base_cons]; rfl
  have hmem (n : ℕ) : z n ∈ K := by
    apply hball
    apply (dist_triangle (z n) (point w u) (point w t)).trans_lt
    have h₁ : dist (z n) (point w u) ≤ r / 4 := by
      rw [← hstart n]; change dist (edge _ (s : ℝ)) (edge _ 0) ≤ _
      rw [edge_dist, sub_zero, abs_of_pos hs]
      exact (mul_le_of_le_one_left s.property.1 (scale_le_one _)).trans (min_le_right ..)
    have h₂ : dist (point w u) (point w t) < r / 2 := by
      change dist (edge w u) (edge w t) < _; rw [edge_dist]
      exact (mul_le_of_le_one_left (abs_nonneg _) (scale_le_one _)).trans_lt hq
    linarith
  let δ := scale ((q, 0) :: w) * (s : ℝ)
  have hδ : 0 < δ := mul_pos (scale_pos _) hs
  obtain ⟨a, _, φ, hφ, hlim⟩ := hK.tendsto_subseq hmem
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hlim (δ / 2) (half_pos hδ)
  have hdist := dist_triangle_right (z (φ N)) (z (φ (N+1))) a
  have hsep : δ ≤ dist (z (φ N)) (z (φ (N+1))) := child_dist w q (hφ (Nat.lt_succ_self N)).ne s
  have h₁ := hN N le_rfl
  have h₂ := hN (N+1) (Nat.le_succ _)
  change dist (z (φ N)) a < δ / 2 at h₁
  change dist (z (φ (N+1))) a < δ / 2 at h₂
  linarith

/-- No point of the complete branching tree has a compact neighborhood. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_⟩
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.1 (isOpen_interior.mem_nhds hx)
  obtain ⟨y, hy, hd⟩ := Metric.mem_closure_iff.1 x.property (r / 2) (half_pos hr)
  obtain ⟨w, t, rfl⟩ := mem_iUnion.1 hy
  apply no_compact_ball K hK w t (half_pos hr)
  intro z hz
  apply interior_subset (hsub ?_)
  have hdist : dist x (point w t) < r / 2 := hd
  exact (dist_triangle_right z x (point w t)).trans_lt (by linarith [mem_ball.1 hz])

/-- By the Baire category theorem, the complete branching tree is not σ-compact. -/
theorem not_sigmaCompact : ¬ SigmaCompactSpace Space := by
  intro h
  have : NowhereLocallyCompactSpace Space := nowhereLocallyCompact
  exact (PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty (X := Space)).false
    (point [] 0)

end TopologyByExample.OpenProblems.Solutions.BranchingTree
