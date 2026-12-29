/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAffineCones
import Mathlib.Tactic.Positivity
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Approximation on compact sets by functions affine in pieces

Take the minimum of finitely many cones in each coordinate and trim
the result. This preserves zeros and does not increase the maximum
norm of the value at any point of the given compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {ι : Type*} [Finite ι] [Nonempty ι]
local notation "V" => ι → ℝ

private theorem approximate_cones {K : Set (V)} (hK : IsCompact K)
    {a : (V) → ℝ} (ha : ContinuousOn a K) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : (V) → ℝ, Continuous p ∧ AffineAlongLines p ∧ ∀ y ∈ K, |p y - a y| < ε := by
  classical
  let := Fintype.ofFinite ι
  rcases K.eq_empty_or_nonempty with rfl | ⟨o, ho⟩
  · refine ⟨fun _ ↦ 0, continuous_const, fun _ _ ↦ ?_, fun _ h ↦ h.elim⟩
    exact ⟨{(0, 0)}, finite_singleton _, fun _ ↦ ⟨(0, 0), rfl, by simp⟩⟩
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn ha
  have hm := (norm_nonneg _).trans (hM o ho)
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.mp
    (hK.uniformContinuousOn_of_continuous ha) (ε / 2) (half_pos hε)
  let L := (2 * M + 1) / δ
  have hL : 0 < L := by unfold L; positivity
  let q (z y : V) := a z + L * dist y z
  have hq (z : V) : Continuous (q z) := by unfold q; fun_prop
  obtain ⟨s, hs, hs'⟩ := hK.elim_nhds_subcover
    (fun z ↦ ball z (min δ (ε / 2 / L))) (fun _ _ ↦ ball_mem_nhds _ (by positivity))
  obtain ⟨z, hz, -⟩ := mem_iUnion₂.mp (hs' ho)
  have hn : s.Nonempty := ⟨z, hz⟩
  let p := fun y ↦ s.inf' hn (fun i ↦ q i y)
  refine ⟨p, Continuous.finset_inf'_apply (f := q) hn (fun i _ ↦ hq i),
    affineAlongLines_cones s hn id a L, fun y hy ↦ ?_⟩
  rw [abs_lt]
  constructor
  · obtain ⟨j, hj, he⟩ := Finset.exists_mem_eq_inf' hn fun w ↦ q w y
    change p y = a j + L * dist y j at he
    rcases lt_or_ge (dist y j) δ with h | h
    · have hd := hu y hy j (hs _ hj) h
      rw [Real.dist_eq, abs_lt] at hd
      linarith only [he, hd.2, hε, mul_nonneg hL.le (dist_nonneg (x := y) (y := j))]
    have hd := mul_le_mul_of_nonneg_left h hL.le
    have hL' : L * δ = 2 * M + 1 := div_mul_cancel₀ _ hδ.ne'
    have hu₁ := hM y hy
    have hu₂ := hM j (hs _ hj)
    rw [Real.norm_eq_abs, abs_le] at hu₁ hu₂
    linarith only [he, hd, hL', hu₁.2, hu₂.1, hε]
  · obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hs' hy)
    rw [mem_ball, lt_min_iff, lt_div_iff₀ hL] at h
    have hd := hu y hy i (hs _ hi) h.1
    rw [Real.dist_eq, abs_lt] at hd
    have hp : p y ≤ a i + L * dist y i := Finset.inf'_le (fun z ↦ q z y) hi
    linarith only [h.2, hp, hd.1]

/-- Approximate a continuous vector-valued function on a compact set by
a continuous one given by finitely many affine rules on each line.
The value at each point of that set can only decrease in norm. -/
theorem approximate_affine {K : Set (V)} (hK : IsCompact K) {J : Type*} [Fintype J]
    {a : (V) → J → ℝ} (ha : ContinuousOn a K) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : (V) → J → ℝ, Continuous p ∧ AffineAlongLines p ∧
      ∀ y ∈ K, ‖p y‖ ≤ ‖a y‖ ∧ dist (p y) (a y) < ε := by
  choose q hq hf he using fun j ↦ approximate_cones hK
    (continuousOn_pi.mp ha j) (half_pos hε)
  let p (x : V) (j : J) := trim (ε / 2) (q j x)
  refine ⟨p, continuous_pi fun j ↦ (continuous_trim _).comp (hq j),
    .pi (fun j ↦ (hf j).trim (half_pos hε)), fun y hy ↦ ?_⟩
  have hb (j : J) := trim_estimates (half_pos hε) (he j y hy)
  rw [pi_norm_le_iff_of_nonneg (norm_nonneg _), dist_pi_lt_iff hε]
  constructor
  · intro j
    exact le_trans (show ‖p y j‖ ≤ ‖a y j‖ by
      simpa only [Real.norm_eq_abs] using (hb j).1) (norm_le_pi_norm _ _)
  · intro j
    rw [Real.dist_eq]
    exact (hb j).2.trans_eq (add_halves ε)

end TopologyByExample.FixedPointIndex
