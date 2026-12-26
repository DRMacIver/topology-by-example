/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.Admissible
import TopologyByExample.Theorems.Banach.Covariant.HilbertMinimum
import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# Averaging opposite translates

For a covariant pair of orthogonal actions, averaging two opposite
translates preserves the quadratic estimates after an increase in the
error parameter proportional to the squared length of the translation.
Projection yields an invariant vector satisfying a comparison inequality
with every such average.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set WithLp

namespace TopologyByExample.Banach.OrbitSmoothing

variable {G K V : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup K] [InnerProductSpace ℝ K] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  {π : UniformlyBoundedAction G K} {U : IsometricRepresentation K V}
  {R : StrongLinearAction G V} {v : V} {ε C a L : ℝ}

/-- Averaging opposite translates adds only a quadratic error. -/
theorem average_mem (h : π.Covariant U R) (hC : 0 ≤ C) (hL : 0 ≤ L)
    (he : a * L = C * π.bound ^ 2) {z : WithLp 2 (V × ℝ)}
    (hz : z ∈ admissible U R v ε C a) (x : K) :
    toLp 2 ((1 / 2 : ℝ) • (U.act x z.fst + U.act (-x) z.fst), z.snd + L * ‖x‖ ^ 2)
      ∈ admissible U R v ε C a := by
  refine ⟨add_nonneg hz.1 (mul_nonneg hL (sq_nonneg _)), fun g t ↦ ?_⟩
  have hm (u w : V) :
      (1 / 2 : ℝ) • (u + w) - v = (1 / 2 : ℝ) • ((u - v) + (w - v)) := by
    rw [← add_sub_add_comm, smul_sub, ← two_smul ℝ, smul_smul,
      show (1 / 2 : ℝ) * 2 = 1 by norm_num, one_smul]
  simp only [toLp_fst, toLp_snd, map_smul, map_add, h g, map_neg, ← U.add_act, ← sub_eq_add_neg]
  rw [hm, norm_smul_of_nonneg (by norm_num : 0 ≤ (1 / 2 : ℝ))]
  have hi := (norm_add_le ..).trans (add_le_add (hz.2 g (t + π.act g x))
    (hz.2 g (t - π.act g x)))
  refine (mul_le_mul_of_nonneg_left hi (by norm_num : 0 ≤ (1 / 2 : ℝ))).trans ?_
  have hb := mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (norm_nonneg _) (π.norm_act_le g x) 2) hC
  have hp := congrArg (C * ·) (parallelogram_law_with_norm ℝ t (π.act g x))
  rw [mul_add a, ← mul_assoc a L, he]
  linarith

/-- The minimum norm point of the admissible set provides the invariant
vector and comparison inequality, with an explicit error bound. -/
theorem exists_average_bound [CompleteSpace V] (h : π.Covariant U R)
    (hv : ∀ g, R.act g v = v) (hε : 0 < ε) :
    ∃ (z : V) (r L : ℝ), 0 ≤ r ∧ 0 ≤ L ∧ ‖z - v‖ ≤ 2 * ε ∧ (∀ g, R.act g z = z) ∧
      ∀ x : K, ‖z‖ ^ 2 + r ^ 2 ≤ ‖(1 / 2 : ℝ) • (U.act x z + U.act (-x) z)‖ ^ 2 +
        (r + L * ‖x‖ ^ 2) ^ 2 := by
  obtain ⟨C, hC, hc⟩ := exists_quadratic_bound U v hε
  let a := ε / (‖v‖ + 1)
  have ha : 0 < a := by unfold a; positivity
  let L := C * π.bound ^ 2 / a
  have hL : 0 ≤ L := by unfold L; positivity
  have he : a * L = C * π.bound ^ 2 := mul_div_cancel₀ _ ha.ne'
  have h₀ : toLp 2 (v, (0 : ℝ)) ∈ admissible U R v ε C a := by
    refine ⟨le_rfl, fun g t ↦ ?_⟩
    simpa only [toLp_fst, toLp_snd, hv, mul_zero, add_zero] using hc t
  obtain ⟨z, hz, hmin, hu⟩ := exists_unique_norm_sq_min ⟨_, h₀⟩ isClosed_admissible
    convex_admissible
  refine ⟨z.fst, z.snd, L, hz.1, hL, ?_, ?_, ?_⟩
  · have hb := hmin _ h₀
    simp only [WithLp.prod_norm_sq_eq_of_L2, toLp_fst, toLp_snd, norm_zero, Real.norm_eq_abs,
      sq_abs] at hb
    have hr : z.snd ≤ ‖v‖ := le_of_sq_le_sq (by linarith [sq_nonneg ‖z.fst‖]) (norm_nonneg _)
    have hε' : a * z.snd ≤ ε :=
      (mul_le_mul_of_nonneg_left (hr.trans (le_add_of_nonneg_right zero_le_one)) ha.le).trans_eq
        (div_mul_cancel₀ _ (by positivity))
    have hk := hz.2 1 0
    rw [R.one_act, U.zero_act, norm_zero] at hk
    linarith
  · intro g
    have heq := hu _ (act_mem hz g) (by
      simp only [WithLp.prod_norm_sq_eq_of_L2, toLp_fst, toLp_snd, LinearIsometry.norm_map])
    exact congrArg WithLp.fst heq
  · intro x
    have hb := hmin _ (average_mem h hC hL he hz x)
    simpa only [WithLp.prod_norm_sq_eq_of_L2, toLp_fst, toLp_snd, Real.norm_eq_abs, sq_abs]
      using hb

end TopologyByExample.Banach.OrbitSmoothing
