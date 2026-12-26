/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Arg
public import TopologyByExample.OpenProblems.Resolved.CubicRoots
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Tactic

/-!
# The complement of an open cell around the trefoil knot

Let `S` be the sphere `|X| ^ 2 + |Y| ^ 2 = 2` in the complex plane. The curve `Y ^ 2 = X ^ 3` cuts
it in the trefoil knot of the points `(u ^ 2, u ^ 3)` with `|u| = 1`. A solid torus around the knot
is the image of the cube `[-1, 1] ^ 3` under a map `tube` which identifies two opposite faces. We
consider the complement `membrane` in the sphere of the image of the open cube. It contains only
one point of the knot, the point `(1, 1)`. The radial retraction of the cube without its centre onto
the boundary shows that the set is a retract of the sphere without a point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Complex

namespace TopologyByExample.OpenProblems.Resolved.TrefoilMembrane

/-- The sphere of radius `√2`. -/
@[expose] def sph : Set (ℂ × ℂ) := {q | ‖q.1‖ ^ 2 + ‖q.2‖ ^ 2 = 2}

/-- The point of the circle which belongs to the first coordinate. -/
noncomputable def pt (s : ℝ) : ℂ := exp ((Real.pi * (s + 1) : ℝ) * I)

/-- The map of the cube to a neighbourhood of the knot. -/
noncomputable def tube (c : ℝ × ℝ × ℝ) : ℂ × ℂ :=
  ((√(1 + c.2.1 / 2) : ℝ) * exp (c.2.2 * I) * pt c.1 ^ 2, (√(1 - c.2.1 / 2) : ℝ) * pt c.1 ^ 3)

/-- An open neighbourhood of the knot. -/
@[expose] def nbhd : Set (ℂ × ℂ) := {q | |‖q.1‖ ^ 2 - 1| < 1 / 2 ∧ |‖q.2‖ ^ 2 - 1| < 1 / 2 ∧
  |arg (q.1 ^ 3 * (starRingEnd ℂ) q.2 ^ 2)| < 3}

/-- The complement in the sphere of the image of the open cube. -/
@[expose] noncomputable def membrane : Set (ℂ × ℂ) := (sph ∩ nbhdᶜ) ∪ tube '' {c | ‖c‖ = 1}

theorem norm_pt (s : ℝ) : ‖pt s‖ = 1 := norm_exp_ofReal_mul_I _

theorem pt_ne_zero (s : ℝ) : pt s ≠ 0 := exp_ne_zero _

theorem continuous_tube : Continuous tube := by
  unfold tube pt
  fun_prop

theorem bounds {c : ℝ × ℝ × ℝ} (h : ‖c‖ ≤ 1) : |c.1| ≤ 1 ∧ |c.2.1| ≤ 1 ∧ |c.2.2| ≤ 1 := by
  rw [Prod.norm_def, Prod.norm_def] at h
  exact ⟨(le_max_left _ _).trans h, ((le_max_left _ _).trans (le_max_right _ _)).trans h,
    ((le_max_right _ _).trans (le_max_right _ _)).trans h⟩

theorem norm_eq_one {c : ℝ × ℝ × ℝ} (h : ‖c‖ ≤ 1) (h1 : 1 ≤ |c.1| ∨ 1 ≤ |c.2.1| ∨ 1 ≤ |c.2.2|) :
    ‖c‖ = 1 := by
  refine le_antisymm h ?_
  rw [Prod.norm_def, Prod.norm_def]
  rcases h1 with h1 | h1 | h1
  exacts [h1.trans (le_max_left _ _), h1.trans ((le_max_left _ _).trans (le_max_right _ _)),
    h1.trans ((le_max_right _ _).trans (le_max_right _ _))]

theorem norm_tube {c : ℝ × ℝ × ℝ} (h : ‖c‖ ≤ 1) :
    ‖(tube c).1‖ ^ 2 = 1 + c.2.1 / 2 ∧ ‖(tube c).2‖ ^ 2 = 1 - c.2.1 / 2 := by
  have h1 := abs_le.1 (bounds h).2.1
  constructor
  · simp only [tube, norm_mul, norm_pow, norm_pt, norm_exp_ofReal_mul_I, one_pow, mul_one,
      norm_real, Real.norm_eq_abs, sq_abs]
    exact Real.sq_sqrt (by linarith)
  · simp only [tube, norm_mul, norm_pow, norm_pt, one_pow, mul_one, norm_real, Real.norm_eq_abs,
      sq_abs]
    exact Real.sq_sqrt (by linarith)

theorem tube_mem_sph {c : ℝ × ℝ × ℝ} (h : ‖c‖ ≤ 1) : tube c ∈ sph := by
  change ‖(tube c).1‖ ^ 2 + ‖(tube c).2‖ ^ 2 = 2
  rw [(norm_tube h).1, (norm_tube h).2]
  ring

private theorem sqrt_pos {c : ℝ × ℝ × ℝ} (h : ‖c‖ ≤ 1) :
    0 < √(1 + c.2.1 / 2) ∧ 0 < √(1 - c.2.1 / 2) := by
  have h1 := abs_le.1 (bounds h).2.1
  exact ⟨Real.sqrt_pos.2 (by linarith), Real.sqrt_pos.2 (by linarith)⟩

private theorem exp_three (w : ℝ) : exp (w * I) ^ 3 = exp ((3 * w : ℝ) * I) := by
  rw [← exp_natCast_mul]
  congr 1
  push_cast
  ring

private theorem eq_of_exp {w w' : ℝ} (hw : |w| ≤ 1) (hw' : |w'| ≤ 1)
    (h : exp ((3 * w : ℝ) * I) = exp ((3 * w' : ℝ) * I)) : w = w' := by
  have h1 := congrArg arg h
  have hpi := Real.pi_gt_three
  have h2 := abs_le.1 hw
  have h3 := abs_le.1 hw'
  rw [exp_mul_I, exp_mul_I, arg_cos_add_sin_mul_I ⟨by linarith, by linarith⟩,
    arg_cos_add_sin_mul_I ⟨by linarith, by linarith⟩] at h1
  linarith

private theorem pt_eq {s s' : ℝ} (hs : |s| ≤ 1) (hs' : |s'| ≤ 1) (h : pt s = pt s') :
    s = s' ∨ 1 ≤ |s| ∧ 1 ≤ |s'| := by
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 h
  have h1 : Real.pi * (s + 1) = Real.pi * (s' + 1) + n * (2 * Real.pi) := by
    have := congrArg im hn
    simpa using this
  have h2 : s = s' + 2 * n := by
    have := mul_left_cancel₀ Real.pi_pos.ne'
      (show Real.pi * (s + 1) = Real.pi * (s' + 1 + 2 * n) by rw [h1]; ring)
    linarith
  have h3 := abs_le.1 hs
  have h4 := abs_le.1 hs'
  have h5 : (n : ℝ) < 2 := by linarith
  have h6 : (-2 : ℝ) < n := by linarith
  have h5 : n < 2 := by exact_mod_cast h5
  have h6 : -2 < n := by exact_mod_cast h6
  obtain rfl | rfl | rfl : n = -1 ∨ n = 0 ∨ n = 1 := by omega
  · push_cast at h2
    exact .inr ⟨(show 1 ≤ -s by linarith).trans (neg_le_abs s),
      (show 1 ≤ s' by linarith).trans (le_abs_self s')⟩
  · push_cast at h2
    exact .inl (by linarith)
  · push_cast at h2
    exact .inr ⟨(show 1 ≤ s by linarith).trans (le_abs_self s),
      (show 1 ≤ -s' by linarith).trans (neg_le_abs s')⟩

/-- The map identifies points of the boundary only. -/
theorem tube_eq {c c' : ℝ × ℝ × ℝ} (hc : ‖c‖ ≤ 1) (hc' : ‖c'‖ ≤ 1) (h : tube c = tube c') :
    c = c' ∨ ‖c‖ = 1 ∧ ‖c'‖ = 1 := by
  have h1 : c.2.1 = c'.2.1 := by
    have := (norm_tube hc).1
    rw [h, (norm_tube hc').1] at this
    linarith
  have hp := sqrt_pos hc
  have hX : exp (c.2.2 * I) * pt c.1 ^ 2 = exp (c'.2.2 * I) * pt c'.1 ^ 2 := by
    have := congrArg Prod.fst h
    simp only [tube, ← h1, mul_assoc] at this
    exact mul_left_cancel₀ (ofReal_ne_zero.2 hp.1.ne') this
  have hY : pt c.1 ^ 3 = pt c'.1 ^ 3 := by
    have := congrArg Prod.snd h
    simp only [tube, ← h1] at this
    exact mul_left_cancel₀ (ofReal_ne_zero.2 hp.2.ne') this
  have h2 : c.2.2 = c'.2.2 := by
    refine eq_of_exp (bounds hc).2.2 (bounds hc').2.2 ?_
    rw [← exp_three, ← exp_three]
    refine mul_right_cancel₀ (pow_ne_zero 6 (pt_ne_zero c.1)) ?_
    calc exp (c.2.2 * I) ^ 3 * pt c.1 ^ 6 = (exp (c.2.2 * I) * pt c.1 ^ 2) ^ 3 := by ring
      _ = (exp (c'.2.2 * I) * pt c'.1 ^ 2) ^ 3 := by rw [hX]
      _ = exp (c'.2.2 * I) ^ 3 * (pt c'.1 ^ 3) ^ 2 := by ring
      _ = exp (c'.2.2 * I) ^ 3 * pt c.1 ^ 6 := by rw [← hY]; ring
  rw [← h2] at hX
  have hX := mul_left_cancel₀ (exp_ne_zero _) hX
  have h3 : pt c.1 = pt c'.1 := by
    refine mul_left_cancel₀ (pow_ne_zero 2 (pt_ne_zero c.1)) ?_
    calc pt c.1 ^ 2 * pt c.1 = pt c.1 ^ 3 := by ring
      _ = pt c'.1 ^ 2 * pt c'.1 := by rw [hY]; ring
      _ = pt c.1 ^ 2 * pt c'.1 := by rw [hX]
  rcases pt_eq (bounds hc).1 (bounds hc').1 h3 with h4 | h4
  · exact .inl (Prod.ext h4 (Prod.ext h1 h2))
  · exact .inr ⟨norm_eq_one hc (.inl h4.1), norm_eq_one hc' (.inl h4.2)⟩

private theorem arg_tube {c : ℝ × ℝ × ℝ} (hc : ‖c‖ ≤ 1) :
    arg ((tube c).1 ^ 3 * (starRingEnd ℂ) (tube c).2 ^ 2) = 3 * c.2.2 := by
  have hp := sqrt_pos hc
  have h1 : pt c.1 * (starRingEnd ℂ) (pt c.1) = 1 := by
    rw [mul_conj, normSq_eq_norm_sq, norm_pt]
    simp
  have h2 : (tube c).1 ^ 3 * (starRingEnd ℂ) (tube c).2 ^ 2 =
      ((√(1 + c.2.1 / 2) ^ 3 * √(1 - c.2.1 / 2) ^ 2 : ℝ) : ℂ) * exp ((3 * c.2.2 : ℝ) * I) := by
    rw [← exp_three]
    simp only [tube, map_mul, conj_ofReal, map_pow]
    push_cast
    calc _ = ((√(1 + c.2.1 / 2) : ℝ) : ℂ) ^ 3 * ((√(1 - c.2.1 / 2) : ℝ) : ℂ) ^ 2 *
          exp (c.2.2 * I) ^ 3 * (pt c.1 * (starRingEnd ℂ) (pt c.1)) ^ 6 := by ring
      _ = _ := by rw [h1]; ring
  have h3 := abs_le.1 (bounds hc).2.2
  have hpi := Real.pi_gt_three
  rw [h2, arg_ofReal_mul (mul_pos (pow_pos hp.1 _) (pow_pos hp.2 _)), exp_mul_I,
    arg_cos_add_sin_mul_I ⟨by linarith, by linarith⟩]

/-- Points of the cube with image outside the neighbourhood lie on the boundary. -/
theorem norm_of_notMem {c : ℝ × ℝ × ℝ} (hc : ‖c‖ ≤ 1) (h : tube c ∉ nbhd) : ‖c‖ = 1 := by
  refine norm_eq_one hc (.inr ?_)
  by_contra! hcon
  refine h ⟨?_, ?_, ?_⟩
  · rw [(norm_tube hc).1, show 1 + c.2.1 / 2 - 1 = c.2.1 / 2 by ring, abs_div, abs_two]
    linarith [hcon.1]
  · rw [(norm_tube hc).2, show 1 - c.2.1 / 2 - 1 = -(c.2.1 / 2) by ring, abs_neg, abs_div, abs_two]
    linarith [hcon.1]
  · rw [arg_tube hc, abs_mul, abs_of_pos three_pos]
    linarith [hcon.2]

private theorem ne_zero_of_abs {z : ℂ} (h : |‖z‖ ^ 2 - 1| < 1 / 2) : z ≠ 0 := by
  rintro rfl
  norm_num at h

/-- The neighbourhood is contained in the image of the cube. -/
theorem exists_tube {q : ℂ × ℂ} (hq : q ∈ sph) (hqn : q ∈ nbhd) : ∃ c, ‖c‖ ≤ 1 ∧ tube c = q := by
  obtain ⟨h1, h2, h3⟩ := hqn
  have hX := ne_zero_of_abs h1
  have hY := ne_zero_of_abs h2
  have hq : ‖q.1‖ ^ 2 + ‖q.2‖ ^ 2 = 2 := hq
  let w : ℝ := arg (q.1 ^ 3 * (starRingEnd ℂ) q.2 ^ 2) / 3
  have hXn : (‖q.1‖ : ℂ) ≠ 0 := ofReal_ne_zero.2 (norm_ne_zero_iff.2 hX)
  have hYn : (‖q.2‖ : ℂ) ≠ 0 := ofReal_ne_zero.2 (norm_ne_zero_iff.2 hY)
  have hew : exp (w * I) ≠ 0 := exp_ne_zero _
  let A : ℂ := q.1 / (‖q.1‖ * exp (w * I))
  let B : ℂ := q.2 / ‖q.2‖
  have hA : A ≠ 0 := div_ne_zero hX (mul_ne_zero hXn hew)
  have hAn : ‖A‖ = 1 := by
    simp only [A, norm_div, norm_mul, norm_real, norm_norm, norm_exp_ofReal_mul_I, mul_one]
    exact div_self (norm_ne_zero_iff.2 hX)
  have hBn : ‖B‖ = 1 := by
    simp only [B, norm_div, norm_real, norm_norm]
    exact div_self (norm_ne_zero_iff.2 hY)
  have hAB : A ^ 3 = B ^ 2 := by
    have h4 := norm_mul_exp_arg_mul_I (q.1 ^ 3 * (starRingEnd ℂ) q.2 ^ 2)
    have h5 : exp (w * I) ^ 3 = exp (arg (q.1 ^ 3 * (starRingEnd ℂ) q.2 ^ 2) * I) := by
      rw [exp_three]
      congr 3
      simp only [w]
      ring
    rw [← h5, norm_mul, norm_pow, norm_pow, norm_conj] at h4
    have h6 : q.2 * (starRingEnd ℂ) q.2 = (‖q.2‖ : ℂ) ^ 2 := by
      rw [mul_conj, normSq_eq_norm_sq]
      push_cast
      rfl
    have h7 : (starRingEnd ℂ) q.2 ≠ 0 := (map_ne_zero _).2 hY
    simp only [A, B, div_pow, mul_pow]
    rw [div_eq_div_iff (mul_ne_zero (pow_ne_zero _ hXn) (pow_ne_zero _ hew)) (pow_ne_zero _ hYn)]
    refine mul_right_cancel₀ (pow_ne_zero 2 h7) ?_
    push_cast at h4
    calc q.1 ^ 3 * (‖q.2‖ : ℂ) ^ 2 * (starRingEnd ℂ) q.2 ^ 2
        = (q.1 ^ 3 * (starRingEnd ℂ) q.2 ^ 2) * (‖q.2‖ : ℂ) ^ 2 := by ring
      _ = ((‖q.1‖ : ℂ) ^ 3 * (‖q.2‖ : ℂ) ^ 2 * exp (w * I) ^ 3) * (‖q.2‖ : ℂ) ^ 2 := by rw [h4]
      _ = ((‖q.1‖ : ℂ) ^ 3 * exp (w * I) ^ 3) * ((‖q.2‖ : ℂ) ^ 2) ^ 2 := by ring
      _ = q.2 ^ 2 * ((‖q.1‖ : ℂ) ^ 3 * exp (w * I) ^ 3) * (starRingEnd ℂ) q.2 ^ 2 := by
        rw [← h6]; ring
  let s : ℝ := arg (-(B / A)) / Real.pi
  have hs : pt s = B / A := by
    have h4 : pt s = exp (Real.pi * I) * exp (arg (-(B / A)) * I) := by
      rw [← exp_add]
      simp only [pt, s]
      congr 1
      rw [show Real.pi * (arg (-(B / A)) / Real.pi + 1) = Real.pi + arg (-(B / A)) by
        field_simp; ring]
      push_cast
      ring
    have h5 := norm_mul_exp_arg_mul_I (-(B / A))
    rw [norm_neg, norm_div, hAn, hBn, div_one, ofReal_one, one_mul] at h5
    rw [h4, h5, exp_pi_mul_I]
    ring
  have hs1 : |s| ≤ 1 := by
    rw [abs_div, abs_of_pos Real.pi_pos, div_le_one Real.pi_pos]
    exact abs_arg_le_pi _
  have hw1 : |w| ≤ 1 := by
    have h4 := abs_lt.1 h3
    simp only [w]
    exact abs_le.2 ⟨by linarith, by linarith⟩
  refine ⟨(s, 2 * (‖q.1‖ ^ 2 - 1), w), ?_, ?_⟩
  · rw [Prod.norm_def, Prod.norm_def]
    refine max_le hs1 (max_le ?_ hw1)
    change |2 * (‖q.1‖ ^ 2 - 1)| ≤ 1
    rw [abs_mul, abs_two]
    linarith
  · refine Prod.ext ?_ ?_
    · simp only [tube]
      rw [show 1 + 2 * (‖q.1‖ ^ 2 - 1) / 2 = ‖q.1‖ ^ 2 by ring, Real.sqrt_sq (norm_nonneg _), hs,
        div_pow, ← hAB]
      rw [show A ^ 3 / A ^ 2 = A by field_simp]
      simp only [A]
      field_simp
    · simp only [tube]
      rw [show 1 - 2 * (‖q.1‖ ^ 2 - 1) / 2 = ‖q.2‖ ^ 2 by linarith, Real.sqrt_sq (norm_nonneg _),
        hs, div_pow, hAB]
      have hB : B ≠ 0 := norm_ne_zero_iff.1 (by rw [hBn]; exact one_ne_zero)
      rw [show B ^ 3 / B ^ 2 = B by field_simp]
      simp only [B]
      field_simp

theorem isOpen_nbhd : IsOpen nbhd := by
  rw [isOpen_iff_mem_nhds]
  rintro q ⟨h1, h2, h3⟩
  have hX := ne_zero_of_abs h1
  have hY := ne_zero_of_abs h2
  have hsl : q.1 ^ 3 * (starRingEnd ℂ) q.2 ^ 2 ∈ slitPlane := by
    refine mem_slitPlane_iff_arg.2 ⟨fun h ↦ ?_,
      mul_ne_zero (pow_ne_zero _ hX) (pow_ne_zero _ ((map_ne_zero _).2 hY))⟩
    rw [h, abs_of_pos Real.pi_pos] at h3
    linarith [Real.pi_gt_three]
  have h4 : ContinuousAt (fun q : ℂ × ℂ ↦ |arg (q.1 ^ 3 * (starRingEnd ℂ) q.2 ^ 2)|) q :=
    (ContinuousAt.comp (f := fun q : ℂ × ℂ ↦ q.1 ^ 3 * (starRingEnd ℂ) q.2 ^ 2)
      (continuousAt_arg hsl) (by fun_prop)).abs
  have h5 : ContinuousAt (fun q : ℂ × ℂ ↦ |‖q.1‖ ^ 2 - 1|) q := by fun_prop
  have h6 : ContinuousAt (fun q : ℂ × ℂ ↦ |‖q.2‖ ^ 2 - 1|) q := by fun_prop
  filter_upwards [h4.eventually_lt continuousAt_const h3, h5.eventually_lt continuousAt_const h1,
    h6.eventually_lt continuousAt_const h2] with x h7 h8 h9 using ⟨h8, h9, h7⟩

theorem isClosed_sph : IsClosed sph :=
  isClosed_eq (by fun_prop) continuous_const

theorem isCompact_sph : IsCompact sph := by
  refine (isCompact_closedBall (0 : ℂ × ℂ) 2).of_isClosed_subset isClosed_sph fun q hq ↦ ?_
  have hq : ‖q.1‖ ^ 2 + ‖q.2‖ ^ 2 = 2 := hq
  rw [mem_closedBall_zero_iff, Prod.norm_def]
  exact max_le (by nlinarith [norm_nonneg q.1, norm_nonneg q.2])
    (by nlinarith [norm_nonneg q.1, norm_nonneg q.2])

theorem isCompact_membrane : IsCompact membrane := by
  refine (isCompact_sph.inter_right isOpen_nbhd.isClosed_compl).union
    (IsCompact.image ?_ continuous_tube)
  have : {c : ℝ × ℝ × ℝ | ‖c‖ = 1} = Metric.sphere 0 1 := by
    ext c
    simp
  rw [this]
  exact isCompact_sphere _ _

theorem membrane_subset : membrane ⊆ sph := by
  rintro q (hq | ⟨c, hc, rfl⟩)
  exacts [hq.1, tube_mem_sph (le_of_eq hc)]

theorem pt_one : pt 1 = 1 := by
  rw [pt, show ((Real.pi * (1 + 1) : ℝ) : ℂ) * I = 2 * Real.pi * I by push_cast; ring,
    exp_two_pi_mul_I]

theorem pt_neg_one : pt (-1) = 1 := by simp [pt]

theorem one_mem_membrane : (1, 1) ∈ membrane := by
  refine .inr ⟨(1, 0, 0), by simp [Prod.norm_def], ?_⟩
  simp [tube, pt_one]

/-- The set contains only one point of the knot. -/
theorem eq_one_of_mem {q : ℂ × ℂ} (hq : q ∈ membrane) (h : q ∉ regular) : q = (1, 1) := by
  have h : q.2 ^ 2 = q.1 ^ 3 := notMem_regular.1 h
  have hs : ‖q.1‖ ^ 2 + ‖q.2‖ ^ 2 = 2 := membrane_subset hq
  have h1 : ‖q.2‖ ^ 2 = ‖q.1‖ ^ 3 := by rw [← norm_pow, h, norm_pow]
  have h2 : ‖q.1‖ = 1 := by
    have h3 : (‖q.1‖ - 1) * (‖q.1‖ ^ 2 + 2 * ‖q.1‖ + 2) = 0 := by
      rw [h1] at hs
      linear_combination hs
    rcases mul_eq_zero.1 h3 with h4 | h4
    · linarith
    · nlinarith [norm_nonneg q.1]
  have h3 : ‖q.2‖ ^ 2 = 1 := by rw [h1, h2, one_pow]
  rcases hq with ⟨-, hq⟩ | ⟨c, hc, rfl⟩
  · refine absurd ⟨?_, ?_, ?_⟩ hq
    · rw [h2]; norm_num
    · rw [h3]; norm_num
    · have : q.1 ^ 3 * (starRingEnd ℂ) q.2 ^ 2 = 1 := by
        rw [← h, ← mul_pow, mul_conj, normSq_eq_norm_sq, h3]
        simp
      rw [this, arg_one, abs_zero]
      exact three_pos
  · have hc : ‖c‖ = 1 := hc
    have h4 : c.2.1 = 0 := by
      have := (norm_tube hc.le).2
      rw [h3] at this
      linarith
    have h5 : c.2.2 = 0 := by
      have h6 := arg_tube hc.le
      have h7 : (tube c).1 ^ 3 * (starRingEnd ℂ) (tube c).2 ^ 2 = 1 := by
        rw [← h, ← mul_pow, mul_conj, normSq_eq_norm_sq, h3]
        simp
      rw [h7, arg_one] at h6
      linarith
    have h6 : pt c.1 = 1 := by
      rw [Prod.norm_def, Prod.norm_def, h4, h5, norm_zero, max_self,
        max_eq_left (norm_nonneg _)] at hc
      rcases eq_or_eq_neg_of_abs_eq hc with h7 | h7
      · rw [h7, pt_one]
      · rw [h7, pt_neg_one]
    simp [tube, h4, h5, h6]

/-- The set contains the loop over which there is no continuous choice of a root. -/
theorem loop_mem (z : Circle) : (0, (√2 : ℝ) * (z : ℂ)) ∈ membrane := by
  refine .inl ⟨?_, fun h ↦ ne_zero_of_abs h.1 rfl⟩
  change ‖(0 : ℂ)‖ ^ 2 + ‖(√2 : ℝ) * (z : ℂ)‖ ^ 2 = 2
  rw [norm_mul, Circle.norm_coe, norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _)]
  norm_num

end TopologyByExample.OpenProblems.Resolved.TrefoilMembrane
