/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

/-!
# A subdivided Möbius band

We parametrize the boundary of the square `Q`, the unit ball of `ℝ × ℝ` for the maximum norm, by a
periodic function `b` with `b (s + 1/2) = -b s`. The points `(s, h)` of a Möbius band with
`0 ≤ h ≤ 1`, where `(s, 1)` is identified with `(s + 1/2, 1)`, are mapped to the points
`(1 - h) b s` of the square and to the pairs `± (1 - h, h b s)`. The band is divided into 16
rectangles, with charts from the square. The boundary circle of the double cover of the band is a
retract of the double cover.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Mobius

/-- A periodic function with values between `-1` and `1`. -/
noncomputable def wave (s : ℝ) : ℝ := max (-1) (min 1 (2 - 8 * ‖((s - 3 / 8 : ℝ) : UnitAddCircle)‖))

theorem wave_add_one (s : ℝ) : wave (s + 1) = wave s := by
  have h : ((s + 1 - 3 / 8 : ℝ) : UnitAddCircle) = ((s - 3 / 8 : ℝ) : UnitAddCircle) := by
    rw [show s + 1 - 3 / 8 = s - 3 / 8 + 1 by ring]
    exact AddCircle.coe_add_period 1 _
  rw [wave, wave, h]

theorem abs_wave_sub (s t : ℝ) : |wave s - wave t| ≤ 8 * |s - t| := by
  have h1 : |‖((s - 3 / 8 : ℝ) : UnitAddCircle)‖ - ‖((t - 3 / 8 : ℝ) : UnitAddCircle)‖| ≤
      |s - t| := by
    refine (abs_norm_sub_norm_le _ _).trans ?_
    rw [← AddCircle.coe_sub, show s - 3 / 8 - (t - 3 / 8) = s - t by ring]
    exact QuotientAddGroup.norm_mk_le_norm
  have h2 := abs_max_sub_max_le_max (-1 : ℝ) (min 1 (2 - 8 * ‖((s - 3 / 8 : ℝ) : UnitAddCircle)‖))
    (-1) (min 1 (2 - 8 * ‖((t - 3 / 8 : ℝ) : UnitAddCircle)‖))
  have h3 := abs_min_sub_min_le_max (1 : ℝ) (2 - 8 * ‖((s - 3 / 8 : ℝ) : UnitAddCircle)‖)
    1 (2 - 8 * ‖((t - 3 / 8 : ℝ) : UnitAddCircle)‖)
  refine h2.trans (max_le (by rw [sub_self, abs_zero]; positivity) (h3.trans (max_le
    (by rw [sub_self, abs_zero]; positivity) ?_)))
  rw [show ∀ a b : ℝ, 2 - 8 * a - (2 - 8 * b) = -(8 * (a - b)) by intros; ring, abs_neg, abs_mul,
    abs_of_pos (by norm_num : (0 : ℝ) < 8)]
  linarith

theorem wave_add_int (s : ℝ) (n : ℤ) : wave (s + n) = wave s := by
  have h0 : ((n : ℝ) : UnitAddCircle) = 0 := (AddCircle.coe_eq_zero_iff 1).2 ⟨n, by simp⟩
  have h : ((s + n - 3 / 8 : ℝ) : UnitAddCircle) = ((s - 3 / 8 : ℝ) : UnitAddCircle) := by
    rw [show s + n - 3 / 8 = s - 3 / 8 + n by ring, AddCircle.coe_add, h0,
      add_zero]
  rw [wave, wave, h]

theorem norm_coe {x : ℝ} (h : |x| ≤ 1 / 2) : ‖(x : UnitAddCircle)‖ = |x| :=
  (AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).2 (by simpa using h)

theorem wave_one {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1 / 4) : wave s = 8 * s - 1 := by
  have h : |s - 3 / 8| = 3 / 8 - s := by rw [abs_of_nonpos (by linarith)]; ring
  rw [wave, norm_coe (by rw [h]; linarith), h, min_eq_right (by linarith),
    max_eq_right (by linarith)]
  ring

theorem wave_two {s : ℝ} (h0 : 1 / 4 ≤ s) (h1 : s ≤ 1 / 2) : wave s = 1 := by
  have h : |s - 3 / 8| ≤ 1 / 8 := abs_le.2 ⟨by linarith, by linarith⟩
  rw [wave, norm_coe (by linarith), min_eq_left (by linarith), max_eq_right (by linarith)]

theorem wave_three {s : ℝ} (h0 : 1 / 2 ≤ s) (h1 : s ≤ 3 / 4) : wave s = 5 - 8 * s := by
  have h : |s - 3 / 8| = s - 3 / 8 := abs_of_nonneg (by linarith)
  rw [wave, norm_coe (by rw [h]; linarith), h, min_eq_right (by linarith),
    max_eq_right (by linarith)]
  ring

theorem wave_four {s : ℝ} (h0 : 3 / 4 ≤ s) (h1 : s ≤ 1) : wave s = -1 := by
  have h : 3 / 8 ≤ ‖((s - 3 / 8 : ℝ) : UnitAddCircle)‖ := by
    by_cases h2 : s ≤ 7 / 8
    · have h3 : |s - 3 / 8| = s - 3 / 8 := abs_of_nonneg (by linarith)
      rw [norm_coe (by rw [h3]; linarith), h3]
      linarith
    · have h3 : |s - 11 / 8| = 11 / 8 - s := by rw [abs_of_nonpos (by linarith)]; ring
      have h4 : ((s - 3 / 8 : ℝ) : UnitAddCircle) = ((s - 11 / 8 : ℝ) : UnitAddCircle) := by
        rw [show s - 3 / 8 = s - 11 / 8 + 1 by ring]
        exact AddCircle.coe_add_period 1 _
      rw [h4, norm_coe (by rw [h3]; linarith), h3]
      linarith
  rw [wave, max_eq_left]
  exact (min_le_right _ _).trans (by linarith)

/-- The boundary of the square as a closed curve. -/
noncomputable def b (s : ℝ) : ℝ × ℝ := (wave s, wave (s - 1 / 4))

theorem b_one {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1 / 4) : b s = (8 * s - 1, -1) := by
  rw [b, wave_one h0 h1, ← wave_add_one (s - 1 / 4), wave_four (by linarith) (by linarith)]

theorem b_two {s : ℝ} (h0 : 1 / 4 ≤ s) (h1 : s ≤ 1 / 2) : b s = (1, 8 * s - 3) := by
  rw [b, wave_two h0 h1, wave_one (by linarith) (by linarith)]
  ring_nf

theorem b_three {s : ℝ} (h0 : 1 / 2 ≤ s) (h1 : s ≤ 3 / 4) : b s = (5 - 8 * s, 1) := by
  rw [b, wave_three h0 h1, wave_two (by linarith) (by linarith)]

theorem b_four {s : ℝ} (h0 : 3 / 4 ≤ s) (h1 : s ≤ 1) : b s = (-1, 7 - 8 * s) := by
  rw [b, wave_four h0 h1, wave_three (by linarith) (by linarith)]
  ring_nf

theorem b_add_int (s : ℝ) (n : ℤ) : b (s + n) = b s := by
  rw [b, b, wave_add_int, show s + n - 1 / 4 = s - 1 / 4 + n by ring, wave_add_int]

theorem b_add_one (s : ℝ) : b (s + 1) = b s := by simpa using b_add_int s 1

theorem exists_reduce (s : ℝ) : ∃ t, 0 ≤ t ∧ t < 1 ∧ ∃ n : ℤ, s = t + n :=
  ⟨Int.fract s, Int.fract_nonneg s, Int.fract_lt_one s, ⌊s⌋, (Int.fract_add_floor s).symm⟩

theorem b_add_half (s : ℝ) : b (s + 1 / 2) = -b s := by
  obtain ⟨t, h0, h1, n, rfl⟩ := exists_reduce s
  rw [show t + n + 1 / 2 = t + 1 / 2 + n by ring, b_add_int, b_add_int]
  rcases le_total t (1 / 2) with h | h
  · rcases le_total t (1 / 4) with h' | h'
    · rw [b_one h0 h', b_three (by linarith) (by linarith)]
      refine Prod.ext ?_ (neg_neg _).symm
      simp only [Prod.fst_neg]
      ring
    · rw [b_two h' h, b_four (by linarith) (by linarith)]
      refine Prod.ext rfl ?_
      simp only [Prod.snd_neg]
      ring
  · rw [show t + 1 / 2 = t - 1 / 2 + 1 by ring, b_add_one]
    rcases le_total t (3 / 4) with h' | h'
    · rw [b_three h h', b_one (by linarith) (by linarith)]
      refine Prod.ext ?_ rfl
      simp only [Prod.fst_neg]
      ring
    · rw [b_four h' h1.le, b_two (by linarith) (by linarith)]
      refine Prod.ext (neg_neg _).symm ?_
      simp only [Prod.snd_neg]
      ring

theorem norm_b (s : ℝ) : ‖b s‖ = 1 := by
  obtain ⟨t, h0, h1, n, rfl⟩ := exists_reduce s
  rw [b_add_int, Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
  rcases le_total t (1 / 2) with h | h
  · rcases le_total t (1 / 4) with h' | h'
    · rw [b_one h0 h']
      simp only [abs_neg, abs_one]
      exact max_eq_right (abs_le.2 ⟨by linarith, by linarith⟩)
    · rw [b_two h' h]
      simp only [abs_one]
      exact max_eq_left (abs_le.2 ⟨by linarith, by linarith⟩)
  · rcases le_total t (3 / 4) with h' | h'
    · rw [b_three h h']
      simp only [abs_one]
      exact max_eq_right (abs_le.2 ⟨by linarith, by linarith⟩)
    · rw [b_four h' h1.le]
      simp only [abs_neg, abs_one]
      exact max_eq_left (abs_le.2 ⟨by linarith, by linarith⟩)

theorem norm_b_sub (s t : ℝ) : ‖b s - b t‖ ≤ 8 * |s - t| := by
  refine max_le (abs_wave_sub s t) ((abs_wave_sub _ _).trans (le_of_eq ?_))
  rw [show s - 1 / 4 - (t - 1 / 4) = s - t by ring]

theorem continuous_b : Continuous b := by
  refine (LipschitzWith.of_dist_le_mul (K := 8) fun s t ↦ ?_).continuous
  rw [dist_eq_norm, Real.dist_eq]
  exact norm_b_sub s t

theorem exists_b {q : ℝ × ℝ} (hq : ‖q‖ = 1) : ∃ s, 0 ≤ s ∧ s ≤ 1 ∧ b s = q := by
  obtain ⟨x, y⟩ := q
  have h1 : |x| ≤ 1 := (norm_fst_le (x, y)).trans hq.le
  have h2 : |y| ≤ 1 := (norm_snd_le (x, y)).trans hq.le
  rw [abs_le] at h1 h2
  rw [Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs] at hq
  rcases max_choice |x| |y| with h | h <;> rw [h] at hq
  · rcases (abs_eq zero_le_one).1 hq with h3 | h3
    · refine ⟨(y + 3) / 8, by linarith, by linarith, ?_⟩
      rw [b_two (by linarith) (by linarith)]
      ext
      · exact h3.symm
      · change 8 * ((y + 3) / 8) - 3 = y
        ring
    · refine ⟨(7 - y) / 8, by linarith, by linarith, ?_⟩
      rw [b_four (by linarith) (by linarith)]
      ext
      · exact h3.symm
      · change 7 - 8 * ((7 - y) / 8) = y
        ring
  · rcases (abs_eq zero_le_one).1 hq with h3 | h3
    · refine ⟨(5 - x) / 8, by linarith, by linarith, ?_⟩
      rw [b_three (by linarith) (by linarith)]
      ext
      · change 5 - 8 * ((5 - x) / 8) = x
        ring
      · exact h3.symm
    · refine ⟨(x + 1) / 8, by linarith, by linarith, ?_⟩
      rw [b_one (by linarith) (by linarith)]
      ext
      · change 8 * ((x + 1) / 8) - 1 = x
        ring
      · exact h3.symm

theorem b_injective {s t : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (ht0 : 0 ≤ t) (ht1 : t < 1)
    (h : b s = b t) : s = t := by
  rcases le_total s (1 / 2) with h1 | h1 <;> rcases le_total t (1 / 2) with h2 | h2
  · rcases le_total s (1 / 4) with h3 | h3 <;> rcases le_total t (1 / 4) with h4 | h4
    · rw [b_one hs0 h3, b_one ht0 h4, Prod.mk.injEq] at h
      linarith [h.1]
    · rw [b_one hs0 h3, b_two h4 h2, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_two h3 h1, b_one ht0 h4, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_two h3 h1, b_two h4 h2, Prod.mk.injEq] at h
      linarith [h.2]
  · rcases le_total s (1 / 4) with h3 | h3 <;> rcases le_total t (3 / 4) with h4 | h4
    · rw [b_one hs0 h3, b_three h2 h4, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_one hs0 h3, b_four h4 ht1.le, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_two h3 h1, b_three h2 h4, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_two h3 h1, b_four h4 ht1.le, Prod.mk.injEq] at h
      linarith [h.1, h.2]
  · rcases le_total s (3 / 4) with h3 | h3 <;> rcases le_total t (1 / 4) with h4 | h4
    · rw [b_three h1 h3, b_one ht0 h4, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_three h1 h3, b_two h4 h2, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_four h3 hs1.le, b_one ht0 h4, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_four h3 hs1.le, b_two h4 h2, Prod.mk.injEq] at h
      linarith [h.1, h.2]
  · rcases le_total s (3 / 4) with h3 | h3 <;> rcases le_total t (3 / 4) with h4 | h4
    · rw [b_three h1 h3, b_three h2 h4, Prod.mk.injEq] at h
      linarith [h.1]
    · rw [b_three h1 h3, b_four h4 ht1.le, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_four h3 hs1.le, b_three h2 h4, Prod.mk.injEq] at h
      linarith [h.1, h.2]
    · rw [b_four h3 hs1.le, b_four h4 ht1.le, Prod.mk.injEq] at h
      linarith [h.2]

theorem exists_int {s t : ℝ} (h : b s = b t) : ∃ n : ℤ, s = t + n := by
  obtain ⟨s, h0, h1, m, rfl⟩ := exists_reduce s
  obtain ⟨t, h2, h3, n, rfl⟩ := exists_reduce t
  rw [b_add_int, b_add_int] at h
  refine ⟨m - n, ?_⟩
  rw [b_injective h0 h1 h2 h3 h]
  push_cast
  ring

/-- The square. -/
abbrev Q : Type := Metric.closedBall (0 : ℝ × ℝ) 1

theorem norm_le (q : Q) : ‖q.val‖ ≤ 1 := mem_closedBall_zero_iff.1 q.property

theorem abs_fst (q : Q) : |q.val.1| ≤ 1 := (norm_fst_le q.val).trans (norm_le q)

theorem abs_snd (q : Q) : |q.val.2| ≤ 1 := (norm_snd_le q.val).trans (norm_le q)

theorem norm_eq_of_fst {q : Q} (h : |q.val.1| = 1) : ‖q.val‖ = 1 :=
  (norm_le q).antisymm (h.symm.trans_le (norm_fst_le q.val))

theorem norm_eq_of_snd {q : Q} (h : |q.val.2| = 1) : ‖q.val‖ = 1 :=
  (norm_le q).antisymm (h.symm.trans_le (norm_snd_le q.val))

/-- The first coordinate in the band of a point in the rectangle `a`. -/
noncomputable def sC (a : Fin 16) (q : Q) : ℝ := (2 * (a : ℝ) + 1 + q.val.1) / 32

/-- The second coordinate in the band. -/
noncomputable def hC (q : Q) : ℝ := (1 + q.val.2) / 2

theorem hC_nonneg (q : Q) : 0 ≤ hC q := by
  have := abs_le.1 (abs_snd q)
  rw [hC]
  linarith

theorem hC_le_one (q : Q) : hC q ≤ 1 := by
  have := abs_le.1 (abs_snd q)
  rw [hC]
  linarith

theorem norm_smul_b (q : Q) (s : ℝ) : ‖(1 - hC q) • b s‖ = 1 - hC q := by
  rw [norm_smul, norm_b, mul_one, Real.norm_eq_abs, abs_of_nonneg (by linarith [hC_le_one q])]

/-- The chart of the rectangle `a`, followed by the projection to the square. -/
noncomputable def Φ (a : Fin 16) (q : Q) : Q := ⟨(1 - hC q) • b (sC a q), by
  rw [mem_closedBall_zero_iff, norm_smul_b]
  linarith [hC_nonneg q]⟩

/-- The value that determines the double cover. -/
noncomputable def U (a : Fin 16) (q : Q) : ℝ × (ℝ × ℝ) := (1 - hC q, hC q • b (sC a q))

theorem norm_Φ (a : Fin 16) (q : Q) : ‖(Φ a q).val‖ = 1 - hC q := norm_smul_b q _

theorem abs_hC_sub (q q' : Q) : |hC q - hC q'| ≤ 1 / 2 * dist q q' := by
  have h1 : |q.val.2 - q'.val.2| ≤ dist q q' :=
    (norm_snd_le (q.val - q'.val)).trans (dist_eq_norm q.val q'.val).ge
  rw [hC, hC, show (1 + q.val.2) / 2 - (1 + q'.val.2) / 2 = 1 / 2 * (q.val.2 - q'.val.2)
    by ring, abs_mul,
    abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2)]
  linarith

theorem norm_b_sC_sub (a : Fin 16) (q q' : Q) : ‖b (sC a q) - b (sC a q')‖ ≤ 1 / 4 * dist q q' := by
  have h1 : |q.val.1 - q'.val.1| ≤ dist q q' :=
    (norm_fst_le (q.val - q'.val)).trans (dist_eq_norm q.val q'.val).ge
  refine (norm_b_sub _ _).trans ?_
  rw [sC, sC, show (2 * (a : ℝ) + 1 + q.val.1) / 32 - (2 * (a : ℝ) + 1 + q'.val.1) / 32 =
    1 / 32 * (q.val.1 - q'.val.1) by ring, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 32)]
  linarith

theorem norm_smul_sub {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {r r' : ℝ} {v v' : E}
    (hv : ‖v‖ ≤ 1) (hr : |r'| ≤ 1) : ‖r • v - r' • v'‖ ≤ |r - r'| + ‖v - v'‖ := by
  rw [show r • v - r' • v' = (r - r') • v + r' • (v - v') by rw [sub_smul, smul_sub]; abel]
  refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
  · rw [norm_smul]
    exact mul_le_of_le_one_right (abs_nonneg _) hv
  · rw [norm_smul]
    exact mul_le_of_le_one_left (norm_nonneg _) hr

theorem dist_Φ (a : Fin 16) (q q' : Q) : dist (Φ a q) (Φ a q') ≤ 3 / 4 * dist q q' := by
  have h1 : dist (Φ a q) (Φ a q') = ‖(1 - hC q) • b (sC a q) - (1 - hC q') • b (sC a q')‖ :=
    dist_eq_norm (Φ a q).val (Φ a q').val
  have h2 : |1 - hC q'| ≤ 1 := abs_le.2 ⟨by linarith [hC_le_one q'], by linarith [hC_nonneg q']⟩
  have h3 := norm_smul_sub (r := 1 - hC q) (v' := b (sC a q')) (norm_b (sC a q)).le h2
  rw [show 1 - hC q - (1 - hC q') = -(hC q - hC q') by ring, abs_neg] at h3
  linarith [abs_hC_sub q q', norm_b_sC_sub a q q']

theorem dist_U (a : Fin 16) (q q' : Q) : dist (U a q) (U a q') ≤ 3 / 4 * dist q q' := by
  have h2 : |hC q'| ≤ 1 := abs_le.2 ⟨by linarith [hC_nonneg q'], hC_le_one q'⟩
  have h3 := norm_smul_sub (r := hC q) (v' := b (sC a q')) (norm_b (sC a q)).le h2
  have h4 := abs_hC_sub q q'
  have h5 := norm_b_sC_sub a q q'
  have h6 : (0 : ℝ) ≤ dist q q' := dist_nonneg
  refine max_le ?_ ?_
  · rw [Real.dist_eq]
    change |1 - hC q - (1 - hC q')| ≤ _
    rw [show 1 - hC q - (1 - hC q') = -(hC q - hC q') by ring, abs_neg]
    linarith
  · rw [dist_eq_norm]
    exact h3.trans (by linarith)

/-- A sign. -/
def sg (e : Bool) : ℝ := if e then 1 else -1

theorem abs_sg (e : Bool) : |sg e| = 1 := by cases e <;> simp [sg]

theorem sg_injective : Injective sg := by
  intro e e' h
  cases e <;> cases e' <;> simp [sg] at h ⊢ <;> norm_num at h

/-- The retraction of the double cover of the band to its boundary. -/
noncomputable def ret (e : Bool) (a : Fin 16) (q : Q) : ℝ × ℝ := b (sC a q + sg e * (hC q / 4))

theorem hC_eq {a a' : Fin 16} {q q' : Q} {e e' : Bool}
    (hU : sg e • U a q = sg e' • U a' q') : hC q = hC q' := by
  have h1 : sg e * (1 - hC q) = sg e' * (1 - hC q') := congrArg Prod.fst hU
  have h2 := congrArg abs h1
  rw [abs_mul, abs_mul, abs_sg, abs_sg, one_mul, one_mul,
    abs_of_nonneg (by linarith [hC_le_one q]), abs_of_nonneg (by linarith [hC_le_one q'])] at h2
  linarith

theorem eq_or_boundary {a a' : Fin 16} {q q' : Q} {n : ℤ} (hs : sC a q = sC a' q' + n)
    (hh : hC q = hC q') : (a = a' ∧ q = q') ∨ (‖q.val‖ = 1 ∧ ‖q'.val‖ = 1) := by
  have h1 := abs_le.1 (abs_fst q)
  have h2 := abs_le.1 (abs_fst q')
  have h3 : q.val.1 - q'.val.1 = 2 * ((a' - a + 16 * n : ℤ) : ℝ) := by
    rw [sC, sC] at hs
    push_cast
    linarith
  have h4 : -1 ≤ (a' - a + 16 * n : ℤ) := by
    have : (-1 : ℝ) ≤ ((a' - a + 16 * n : ℤ) : ℝ) := by linarith
    exact_mod_cast this
  have h5 : (a' - a + 16 * n : ℤ) ≤ 1 := by
    have : ((a' - a + 16 * n : ℤ) : ℝ) ≤ 1 := by linarith
    exact_mod_cast this
  obtain h6 | h6 | h6 : (a' - a + 16 * n : ℤ) = -1 ∨ (a' - a + 16 * n : ℤ) = 0 ∨
      (a' - a + 16 * n : ℤ) = 1 := by lia
  · rw [h6] at h3
    push_cast at h3
    exact Or.inr ⟨norm_eq_of_fst (by rw [show q.val.1 = -1 by linarith]; simp),
      norm_eq_of_fst (by rw [show q'.val.1 = 1 by linarith]; simp)⟩
  · rw [h6] at h3
    push_cast at h3
    refine Or.inl ⟨Fin.ext (by lia), Subtype.ext (Prod.ext (by linarith) ?_)⟩
    rw [hC, hC] at hh
    linarith
  · rw [h6] at h3
    push_cast at h3
    exact Or.inr ⟨norm_eq_of_fst (by rw [show q.val.1 = 1 by linarith]; simp),
      norm_eq_of_fst (by rw [show q'.val.1 = -1 by linarith]; simp)⟩

/-- Two points of rectangles that give the same point of the double cover. -/
theorem cell {a a' : Fin 16} {q q' : Q} {e e' : Bool} (hU : sg e • U a q = sg e' • U a' q')
    (hΦ : Φ a q = Φ a' q') : ret e a q = ret e' a' q' ∧
      ((a = a' ∧ e = e' ∧ q = q') ∨ (‖q.val‖ = 1 ∧ ‖q'.val‖ = 1)) := by
  have hh := hC_eq hU
  have h1 : (1 - hC q) • b (sC a q) = (1 - hC q') • b (sC a' q') := congrArg Subtype.val hΦ
  have h2 : sg e • hC q • b (sC a q) = sg e' • hC q' • b (sC a' q') := congrArg Prod.snd hU
  rcases (hC_le_one q).lt_or_eq with h3 | h3
  · rw [← hh] at h1
    have h4 : b (sC a q) = b (sC a' q') := smul_right_injective _ (by linarith) h1
    obtain ⟨n, hn⟩ := exists_int h4
    rcases (hC_nonneg q).lt_or_eq with h5 | h5
    · have h6 : sg e * (1 - hC q) = sg e' * (1 - hC q') := congrArg Prod.fst hU
      rw [← hh] at h6
      obtain rfl := sg_injective (mul_right_cancel₀ (by linarith) h6)
      refine ⟨?_, (eq_or_boundary hn hh).imp (fun h ↦ ⟨h.1, rfl, h.2⟩) id⟩
      rw [ret, ret, ← hh, hn, add_right_comm, b_add_int]
    · refine ⟨?_, Or.inr ⟨norm_eq_of_snd ?_, norm_eq_of_snd ?_⟩⟩
      · rw [ret, ret, ← hh, ← h5]
        simpa using h4
      · rw [show q.val.2 = -1 by rw [hC] at h5; linarith]
        simp
      · rw [hh, hC] at h5
        rw [show q'.val.2 = -1 by linarith]
        simp
  · have h4 : ‖q.val‖ = 1 := norm_eq_of_snd (by
      rw [show q.val.2 = 1 by rw [hC] at h3; linarith]
      simp)
    have h5 : ‖q'.val‖ = 1 := norm_eq_of_snd (by
      rw [show q'.val.2 = 1 by rw [hh, hC] at h3; linarith]
      simp)
    refine ⟨?_, Or.inr ⟨h4, h5⟩⟩
    rw [← hh, h3, one_smul, one_smul] at h2
    rw [ret, ret, ← hh, h3]
    have h6 (h : b (sC a q) = b (sC a' q')) (r : ℝ) : b (sC a q + r) = b (sC a' q' + r) := by
      obtain ⟨n, hn⟩ := exists_int h
      rw [hn, add_right_comm, b_add_int]
    have h7 (h : b (sC a q) = -b (sC a' q')) : ∃ n : ℤ, sC a q = sC a' q' + 1 / 2 + n := by
      rw [← b_add_half] at h
      exact exists_int h
    cases e <;> cases e' <;> simp only [sg, ite_true, Bool.false_eq_true, ite_false, one_smul,
      neg_smul, neg_inj] at h2 ⊢
    · exact h6 h2 _
    · obtain ⟨n, hn⟩ := h7 (by rw [← h2, neg_neg])
      rw [hn, show sC a' q' + 1 / 2 + n + -1 * (1 / 4) = sC a' q' + 1 * (1 / 4) + n by ring,
        b_add_int]
    · obtain ⟨n, hn⟩ := h7 h2
      rw [hn, show sC a' q' + 1 / 2 + n + 1 * (1 / 4) = sC a' q' + -1 * (1 / 4) + (n + 1 : ℤ) by
        push_cast; ring, b_add_int]
    · exact h6 h2 _

theorem chart_injective {a : Fin 16} {q q' : Q} (hU : U a q = U a q') (hΦ : Φ a q = Φ a q') :
    q = q' := by
  have hh : hC q = hC q' := hC_eq (e := true) (e' := true) (congrArg _ hU)
  have h4 : b (sC a q) = b (sC a q') := by
    rcases (hC_le_one q).lt_or_eq with h3 | h3
    · have h1 : (1 - hC q) • b (sC a q) = (1 - hC q') • b (sC a q') := congrArg Subtype.val hΦ
      rw [← hh] at h1
      exact smul_right_injective _ (by linarith) h1
    · have h2 : hC q • b (sC a q) = hC q' • b (sC a q') := congrArg Prod.snd hU
      rwa [← hh, h3, one_smul, one_smul] at h2
  obtain ⟨n, hn⟩ := exists_int h4
  have h1 := abs_le.1 (abs_fst q)
  have h2 := abs_le.1 (abs_fst q')
  have h3 : q.val.1 - q'.val.1 = 32 * n := by
    rw [sC, sC] at hn
    linarith
  have h5 : n = 0 := by
    have h6 : (-1 : ℝ) < n := by linarith
    have h7 : (n : ℝ) < 1 := by linarith
    have h8 : -1 < n := by exact_mod_cast h6
    have h9 : n < 1 := by exact_mod_cast h7
    lia
  subst h5
  refine Subtype.ext (Prod.ext (by simpa [sub_eq_zero] using h3) ?_)
  rw [hC, hC] at hh
  linarith

end TopologyByExample.OpenProblems.Resolved.Mobius
