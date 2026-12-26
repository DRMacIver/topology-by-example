/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Mesh
public import TopologyByExample.Theorems.PathAmenability.Words
public import TopologyByExample.Theorems.PathAmenability.Mean
public import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Tactic.Linarith

/-!
# Comparison of translated paths and translated samples

If a Lipschitz path approximates the requested translation, its mesh values change
slowly enough to keep the sampled increments small. The translated sample and the
translation of the original interpolant are then uniformly close.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology unitInterval
open scoped NNReal

namespace TopologyByExample.PathAmenability

variable {K : Type} [Group K] [MetricSpace K] [IsTopologicalGroup K]
  [IsIsometricSMul K K] [IsIsometricSMul Kᵐᵒᵖ K]

omit [IsIsometricSMul K K] in
/-- Right uniform continuity implies uniform continuity in the supremum distance. -/
theorem tolerance (f : Test C(I, K)) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ p q, dist p q < δ → |f.val p - f.val q| < ε := by
  obtain ⟨U, hU, h1, h⟩ := f.property.1 ε hε
  obtain ⟨δ, hδ, hsub⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds h1)
  refine ⟨δ, hδ, fun p q hp ↦ h _ _ (hsub ?_)⟩
  refine lt_of_le_of_lt (ContinuousMap.dist_le_iff_of_nonempty.mpr fun t ↦ ?_) hp
  change dist (p t * (q t)⁻¹) 1 ≤ dist p q
  rw [← dist_mul_right _ _ (q t), inv_mul_cancel_right, one_mul]
  exact ContinuousMap.dist_apply_le_dist _

omit [Group K] [IsTopologicalGroup K] [IsIsometricSMul K K] [IsIsometricSMul Kᵐᵒᵖ K] in
/-- Consecutive samples of a Lipschitz path differ by at most the Lipschitz constant
times the mesh width. -/
theorem slow {a : C(I, K)} {L : ℝ≥0} (ha : LipschitzWith L a) (n : ℕ) :
    ∀ i < n, dist (a (grid n i)) (a (grid n (i + 1))) ≤ L / (n : ℝ) := by
  intro i hi
  refine (ha.dist_le_mul _ _).trans_eq ?_
  rw [grid_dist hi, ← mul_div_assoc, mul_one]

/-- The discrepancy on a supported sample is controlled by the path approximation
and interpolation errors. -/
theorem path_comparison {n : ℕ} (hn : 0 < n) {r d : ℝ} (hr : 0 < r) (hd : r ≤ d)
    (s : Word K n → C(I, K)) (hs : ∀ w, Short w (r + r) → Follows (s w) n (vertex w) (2 * d))
    (g a : C(I, K)) {L : ℝ≥0} (ha : LipschitzWith L a) (hL : L / (n : ℝ) ≤ r)
    (hag : ∀ t, dist (a t) (g t) ≤ d)
    (w : Word K n) (hw : Short w r) :
    dist (g * s w) (s (shiftWord (fun i ↦ a (grid n i)) w)) ≤ 6 * d := by
  let b (i : ℕ) := a (grid n i)
  have hw' : Short (shiftWord b w) (r + r) :=
    hw.shift b fun i hi ↦ (slow ha n i hi).trans hL
  have hw0 : Short w (r + r) :=
    fun i hi ↦ (hw i hi).trans (lt_add_of_pos_right _ hr)
  refine ContinuousMap.dist_le_iff_of_nonempty.mpr fun t ↦ ?_
  obtain ⟨i, hi, h, h', hm⟩ := mesh hn t
  have hb : dist (a t) (b i) ≤ d := by
    refine (ha.dist_le_mul _ _).trans
      ((mul_le_mul_of_nonneg_left hm L.coe_nonneg).trans ?_)
    rw [← mul_div_assoc, mul_one]
    exact hL.trans hd
  have h1 := hs w hw0 i hi t h h'
  have h2 := hs _ hw' i hi t h h'
  rw [vertex_shift _ _ hi.le] at h2
  change dist (g t * s w t) (s (shiftWord b w) t) ≤ _
  refine (dist_triangle4 _ (g t * vertex w i) (b i * vertex w i) _).trans ?_
  rw [dist_mul_left, dist_mul_right, dist_comm _ (s _ t)]
  linarith [dist_triangle_left (g t) (b i) (a t), hag t]

end TopologyByExample.PathAmenability
