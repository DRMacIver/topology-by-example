/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Sphere CW structures and `Circle` landmark study properties

Split from `TopologyByExample.Spaces.CWManifoldBase` so downstream 1D CW and
finite-$T_0$ modules can depend on the Euclidean sphere CW structure and the
`Circle` (`S¹`) study-property profile without waiting for `ℝP²`, `ℝP³`, and `S³`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory Limits AlgebraicTopology Metric
open Convexity TopologyByExample.CWComplexes
open scoped unitInterval

namespace TopologyByExample.CWManifolds

section BoxToBall

/-- Norm-preserving map `(Fin n → ℝ) → EuclideanSpace ℝ (Fin n)`, rescaling each nonzero vector so
its `L²` norm equals its `L∞` norm. -/
def boxToBallFun (n : ℕ) (v : Fin n → ℝ) : EuclideanSpace ℝ (Fin n) :=
  if v = 0 then 0 else (‖v‖ / ‖WithLp.toLp 2 v‖) • WithLp.toLp 2 v

/-- Inverse norm-preserving map `EuclideanSpace ℝ (Fin n) → (Fin n → ℝ)`. -/
def ballToBoxFun (n : ℕ) (w : EuclideanSpace ℝ (Fin n)) : Fin n → ℝ :=
  if w = 0 then 0 else (‖w‖ / ‖WithLp.ofLp w‖) • WithLp.ofLp w

/-- `boxToBallFun` preserves norms from `ℓ^∞` to `ℓ^2`. -/
lemma boxToBallFun_norm (n : ℕ) (v : Fin n → ℝ) :
    ‖boxToBallFun n v‖ = ‖v‖ := by
  by_cases hv : v = 0
  · simp only [boxToBallFun, hv, ↓reduceIte, norm_zero]
  · have h2 : ‖WithLp.toLp 2 v‖ ≠ 0 := by
      intro h0
      apply hv
      have : WithLp.toLp 2 v = 0 := norm_eq_zero.mp h0
      exact congrArg WithLp.ofLp this
    simp only [boxToBallFun, hv, ↓reduceIte, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (div_nonneg (norm_nonneg _) (norm_nonneg _))]
    exact div_mul_cancel₀ _ h2

/-- `ballToBoxFun` preserves norms from `ℓ^2` to `ℓ^∞`. -/
lemma ballToBoxFun_norm (n : ℕ) (w : EuclideanSpace ℝ (Fin n)) :
    ‖ballToBoxFun n w‖ = ‖w‖ := by
  by_cases hw : w = 0
  · simp only [ballToBoxFun, hw, ↓reduceIte, norm_zero]
  · have hinf : ‖WithLp.ofLp w‖ ≠ 0 := by
      intro h0
      apply hw
      have : WithLp.ofLp w = 0 := norm_eq_zero.mp h0
      exact (WithLp.equiv 2 (Fin n → ℝ)).injective this
    simp only [ballToBoxFun, hw, ↓reduceIte, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (div_nonneg (norm_nonneg _) (norm_nonneg _))]
    exact div_mul_cancel₀ _ hinf

/-- `ballToBoxFun` is left inverse to `boxToBallFun`. -/
lemma ballToBoxFun_boxToBallFun (n : ℕ) (v : Fin n → ℝ) :
    ballToBoxFun n (boxToBallFun n v) = v := by
  by_cases hv : v = 0
  · simp only [ballToBoxFun, boxToBallFun, hv, ↓reduceIte]
  · have hposInf : 0 < ‖v‖ := norm_pos_iff.mpr hv
    have h2ne : ‖WithLp.toLp 2 v‖ ≠ 0 := by
      intro h0
      exact hv (congrArg WithLp.ofLp (norm_eq_zero.mp h0))
    have hpos2 : 0 < ‖WithLp.toLp 2 v‖ := lt_of_le_of_ne (norm_nonneg _) h2ne.symm
    have hne : boxToBallFun n v ≠ 0 := by
      intro h0
      have := boxToBallFun_norm n v
      rw [h0, norm_zero] at this
      exact hposInf.ne this
    have hc : 0 < ‖v‖ / ‖WithLp.toLp 2 v‖ := div_pos hposInf hpos2
    have hof : WithLp.ofLp (boxToBallFun n v) = (‖v‖ / ‖WithLp.toLp 2 v‖) • v := by
      simp only [boxToBallFun, hv, ↓reduceIte, WithLp.ofLp_smul]
    have hof_norm : ‖WithLp.ofLp (boxToBallFun n v)‖ = (‖v‖ / ‖WithLp.toLp 2 v‖) * ‖v‖ := by
      rw [hof, norm_smul, Real.norm_eq_abs, abs_of_pos hc]
    simp only [ballToBoxFun, hne, ↓reduceIte, boxToBallFun_norm]
    rw [hof_norm, hof, smul_smul]
    have hmul : ‖v‖ / (‖v‖ / ‖WithLp.toLp 2 v‖ * ‖v‖) * (‖v‖ / ‖WithLp.toLp 2 v‖) = 1 := by
      field_simp [hposInf.ne', hpos2.ne']
    rw [hmul, one_smul]

/-- `boxToBallFun` is left inverse to `ballToBoxFun`. -/
lemma boxToBallFun_ballToBoxFun (n : ℕ) (w : EuclideanSpace ℝ (Fin n)) :
    boxToBallFun n (ballToBoxFun n w) = w := by
  by_cases hw : w = 0
  · simp only [boxToBallFun, ballToBoxFun, hw, ↓reduceIte]
  · have hpos2 : 0 < ‖w‖ := norm_pos_iff.mpr hw
    have hinfNe : ‖WithLp.ofLp w‖ ≠ 0 := by
      intro h0
      exact hw ((WithLp.equiv 2 (Fin n → ℝ)).injective (norm_eq_zero.mp h0))
    have hposInf : 0 < ‖WithLp.ofLp w‖ := lt_of_le_of_ne (norm_nonneg _) hinfNe.symm
    have hne : ballToBoxFun n w ≠ 0 := by
      intro h0
      have := ballToBoxFun_norm n w
      rw [h0, norm_zero] at this
      exact hpos2.ne this
    have hc : 0 < ‖w‖ / ‖WithLp.ofLp w‖ := div_pos hpos2 hposInf
    have hto : WithLp.toLp 2 (ballToBoxFun n w) = (‖w‖ / ‖WithLp.ofLp w‖) • w := by
      simp only [ballToBoxFun, hw, ↓reduceIte, WithLp.toLp_smul, WithLp.toLp_ofLp]
    have hto_norm : ‖WithLp.toLp 2 (ballToBoxFun n w)‖ = (‖w‖ / ‖WithLp.ofLp w‖) * ‖w‖ := by
      rw [hto, norm_smul, Real.norm_eq_abs, abs_of_pos hc]
    simp only [boxToBallFun, hne, ↓reduceIte, ballToBoxFun_norm]
    rw [hto_norm, hto, smul_smul]
    have hmul : ‖w‖ / (‖w‖ / ‖WithLp.ofLp w‖ * ‖w‖) * (‖w‖ / ‖WithLp.ofLp w‖) = 1 := by
      field_simp [hpos2.ne', hposInf.ne']
    rw [hmul, one_smul]

/-- `boxToBallFun` is continuous. -/
lemma continuous_boxToBallFun (n : ℕ) : Continuous (boxToBallFun n) := by
  rw [continuous_iff_continuousAt]
  intro v
  by_cases hv : v = 0
  · subst hv
    rw [Metric.continuousAt_iff]
    intro ε hε
    refine ⟨ε, hε, fun x hx ↦ ?_⟩
    have h0 : boxToBallFun n 0 = 0 := by simp only [boxToBallFun, ↓reduceIte]
    rw [h0, dist_zero_right, boxToBallFun_norm]
    simpa only [gt_iff_lt, dist_zero_right] using hx
  · have h2 : ‖WithLp.toLp 2 v‖ ≠ 0 := fun h0 ↦
      hv (congrArg WithLp.ofLp (norm_eq_zero.mp h0))
    have hcont : ContinuousAt (fun x : Fin n → ℝ ↦
        (‖x‖ / ‖WithLp.toLp 2 x‖) • WithLp.toLp 2 x) v := by
      have hto : Continuous (fun x : Fin n → ℝ ↦ WithLp.toLp 2 x) :=
        PiLp.continuous_toLp 2 (fun _ : Fin n ↦ ℝ)
      exact ((continuous_norm.continuousAt.div (hto.norm.continuousAt) h2).smul hto.continuousAt)
    refine hcont.congr ?_
    filter_upwards [isOpen_ne.mem_nhds hv] with x hx
    simp only [boxToBallFun, hx, ↓reduceIte]

/-- `ballToBoxFun` is continuous. -/
lemma continuous_ballToBoxFun (n : ℕ) : Continuous (ballToBoxFun n) := by
  rw [continuous_iff_continuousAt]
  intro w
  by_cases hw : w = 0
  · subst hw
    rw [Metric.continuousAt_iff]
    intro ε hε
    refine ⟨ε, hε, fun x hx ↦ ?_⟩
    have h0 : ballToBoxFun n 0 = 0 := by simp only [ballToBoxFun, ↓reduceIte]
    rw [h0, dist_zero_right, ballToBoxFun_norm]
    simpa only [gt_iff_lt, dist_zero_right] using hx
  · have hinf : ‖WithLp.ofLp w‖ ≠ 0 := fun h0 ↦
      hw ((WithLp.equiv 2 (Fin n → ℝ)).injective (norm_eq_zero.mp h0))
    have hcont : ContinuousAt (fun x : EuclideanSpace ℝ (Fin n) ↦
        (‖x‖ / ‖WithLp.ofLp x‖) • WithLp.ofLp x) w := by
      have hof : Continuous (fun x : EuclideanSpace ℝ (Fin n) ↦ WithLp.ofLp x) :=
        PiLp.continuous_ofLp 2 (fun _ : Fin n ↦ ℝ)
      exact ((continuous_norm.continuousAt.div (hof.norm.continuousAt) hinf).smul hof.continuousAt)
    refine hcont.congr ?_
    filter_upwards [isOpen_ne.mem_nhds hw] with x hx
    simp only [ballToBoxFun, hx, ↓reduceIte]

/-- Norm-preserving homeomorphism `(Fin n → ℝ) ≃ₜ EuclideanSpace ℝ (Fin n)`. -/
def boxToBallHomeomorph (n : ℕ) : (Fin n → ℝ) ≃ₜ EuclideanSpace ℝ (Fin n) where
  toFun := boxToBallFun n
  invFun := ballToBoxFun n
  left_inv := ballToBoxFun_boxToBallFun n
  right_inv := boxToBallFun_ballToBoxFun n
  continuous_toFun := continuous_boxToBallFun n
  continuous_invFun := continuous_ballToBoxFun n

/-- `boxToBallHomeomorph` preserves norms. -/
@[simp]
lemma boxToBallHomeomorph_norm (n : ℕ) (v : Fin n → ℝ) :
    ‖boxToBallHomeomorph n v‖ = ‖v‖ :=
  boxToBallFun_norm n v

/-- The inverse of `boxToBallHomeomorph` preserves norms. -/
@[simp]
lemma boxToBallHomeomorph_symm_norm (n : ℕ) (w : EuclideanSpace ℝ (Fin n)) :
    ‖(boxToBallHomeomorph n).symm w‖ = ‖w‖ :=
  ballToBoxFun_norm n w

end BoxToBall

section SphereCWAndHomotopy

/-- The south pole `(0, …, 0, -1)` of `EuclSphere n`. -/
def euclSphereSouthPole (n : ℕ) : EuclSphere n :=
  ⟨WithLp.toLp 2 (Fin.snoc (fun _ : Fin n ↦ (0 : ℝ)) (-1)), by
    rw [euclSphere_mem_iff, Fin.sum_univ_castSucc]
    simp⟩

/-- Characteristic map from the closed Euclidean `n`-ball (defined on all of `EuclideanSpace ℝ
(Fin n)` by clamping `‖w‖ ≤ 1`) to `EuclSphere n`, sending `∂Dⁿ` to `euclSphereSouthPole n`. -/
def sphereBallMapAux (n : ℕ) (w : EuclideanSpace ℝ (Fin n)) :
    EuclideanSpace ℝ (Fin (n + 1)) :=
  let r : ℝ := min 1 ‖w‖
  let u : EuclideanSpace ℝ (Fin n) := if ‖w‖ ≤ 1 then w else ‖w‖⁻¹ • w
  WithLp.toLp 2 (Fin.snoc (α := fun _ ↦ ℝ)
    (fun i : Fin n ↦ 2 * Real.sqrt (1 - r ^ 2) * u i) (1 - 2 * r ^ 2))

/-- `sphereBallMapAux` lands in the unit sphere `EuclSphere n`. -/
lemma sphereBallMapAux_mem (n : ℕ) (w : EuclideanSpace ℝ (Fin n)) :
    sphereBallMapAux n w ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 := by
  rw [euclSphere_mem_iff, Fin.sum_univ_castSucc]
  simp only [sphereBallMapAux, Fin.snoc_castSucc, Fin.snoc_last]
  set r : ℝ := min 1 ‖w‖
  have hr0 : 0 ≤ r := le_min zero_le_one (norm_nonneg w)
  have hr1 : r ≤ 1 := min_le_left _ _
  have h1r : 0 ≤ 1 - r ^ 2 := by nlinarith
  have hnorm_u : ‖if ‖w‖ ≤ 1 then w else ‖w‖⁻¹ • w‖ = r := by
    by_cases hw : ‖w‖ ≤ 1
    · simp only [hw, ↓reduceIte, inf_of_le_right, r]
    · have hw1 : 1 < ‖w‖ := lt_of_not_ge hw
      have hw0 : ‖w‖ ≠ 0 := by linarith
      simp only [hw, ↓reduceIte, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hw0, r,
        min_eq_left hw1.le]
  have hsum : (∑ i : Fin n,
      (2 * Real.sqrt (1 - r ^ 2) * (if ‖w‖ ≤ 1 then w else ‖w‖⁻¹ • w) i) ^ 2) =
      4 * (1 - r ^ 2) * r ^ 2 := by
    have hsq := PiLp.norm_sq_eq_of_L2 (fun _ : Fin n ↦ ℝ)
      (if ‖w‖ ≤ 1 then w else ‖w‖⁻¹ • w)
    simp only [Real.norm_eq_abs, sq_abs] at hsq
    calc (∑ i : Fin n,
            (2 * Real.sqrt (1 - r ^ 2) * (if ‖w‖ ≤ 1 then w else ‖w‖⁻¹ • w) i) ^ 2)
        = (2 * Real.sqrt (1 - r ^ 2)) ^ 2 *
            ∑ i : Fin n, ((if ‖w‖ ≤ 1 then w else ‖w‖⁻¹ • w) i) ^ 2 := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ ↦ by ring
      _ = (4 * (1 - r ^ 2)) * ‖if ‖w‖ ≤ 1 then w else ‖w‖⁻¹ • w‖ ^ 2 := by
          rw [mul_pow, Real.sq_sqrt h1r, ← hsq]; ring
      _ = 4 * (1 - r ^ 2) * r ^ 2 := by rw [hnorm_u]
  rw [hsum]
  ring

/-- The characteristic map `Dⁿ → EuclSphere n` (taking `v : Fin n → ℝ` via `boxToBallHomeomorph`),
sending `Metric.sphere 0 1` to `euclSphereSouthPole n`. -/
def euclSphereCellMap (n : ℕ) (v : Fin n → ℝ) : EuclSphere n :=
  ⟨sphereBallMapAux n (boxToBallHomeomorph n v), sphereBallMapAux_mem n _⟩

/-- `euclSphereCellMap` is continuous on the closed unit ball. -/
lemma continuousOn_euclSphereCellMap (n : ℕ) :
    ContinuousOn (euclSphereCellMap n) (Metric.closedBall 0 1) := by
  have hcont : Continuous (fun w : EuclideanSpace ℝ (Fin n) ↦
      WithLp.toLp 2 (Fin.snoc (α := fun _ ↦ ℝ) (fun i : Fin n ↦
        2 * Real.sqrt (1 - ‖w‖ ^ 2) * w i) (1 - 2 * ‖w‖ ^ 2))) := by
    refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i ↦ ?_)
    refine Fin.lastCases ?_ (fun j ↦ ?_) i
    · simp only [Fin.snoc_last]; fun_prop
    · simp only [Fin.snoc_castSucc]
      have hj : Continuous (fun w : EuclideanSpace ℝ (Fin n) ↦ w j) :=
        PiLp.continuous_apply 2 (fun _ : Fin n ↦ ℝ) j
      fun_prop
  have hval : ContinuousOn (fun v : Fin n → ℝ ↦ (euclSphereCellMap n v).val)
      (Metric.closedBall 0 1) := by
    refine (hcont.comp (boxToBallHomeomorph n).continuous).continuousOn.congr fun v hv ↦ ?_
    have hv1 : ‖v‖ ≤ 1 := by simpa only [mem_closedBall, dist_zero_right] using hv
    simp only [euclSphereCellMap, sphereBallMapAux, boxToBallHomeomorph_norm, hv1, inf_of_le_right,
        ↓reduceIte, Function.comp_apply]
  exact continuousOn_iff_continuous_domRestrict.mpr
    ((continuousOn_iff_continuous_domRestrict.mp hval).subtype_mk _)

/-- Explicit inverse of `euclSphereCellMap n` on `EuclSphere n \ {euclSphereSouthPole n}`. -/
def euclSphereCellInv (n : ℕ) (x : EuclSphere n) : Fin n → ℝ :=
  (boxToBallHomeomorph n).symm (WithLp.toLp 2 fun i : Fin n ↦
    x.val i.castSucc / Real.sqrt (2 * (1 + x.val (Fin.last n))))

/-- A point of `EuclSphere n` has last coordinate `-1` iff it is the south pole. -/
lemma euclSphere_last_eq_neg_one_iff {n : ℕ} (x : EuclSphere n) :
    x.val (Fin.last n) = -1 ↔ x = euclSphereSouthPole n := by
  constructor
  · intro hlast
    have hsum := euclSphere_norm_sq x
    rw [Fin.sum_univ_castSucc, hlast] at hsum
    have h0 : ∑ i : Fin n, (x.val i.castSucc) ^ 2 = 0 := by linarith
    have hzero : ∀ i : Fin n, x.val i.castSucc = 0 := fun i ↦ by
      have hle : (x.val i.castSucc) ^ 2 ≤ ∑ j : Fin n, (x.val j.castSucc) ^ 2 :=
        Finset.single_le_sum (f := fun j : Fin n ↦ (x.val j.castSucc) ^ 2)
          (fun j _ ↦ sq_nonneg _) (Finset.mem_univ i)
      nlinarith
    apply Subtype.ext
    ext k
    refine Fin.lastCases ?_ (fun j ↦ ?_) k
    · simp only [hlast, euclSphereSouthPole, Fin.snoc_last]
    · simp only [hzero j, euclSphereSouthPole, Fin.snoc_castSucc]
  · rintro rfl
    simp only [euclSphereSouthPole, Fin.snoc_last]

/-- Any point of `EuclSphere n` other than the south pole has last coordinate `> -1`. -/
lemma euclSphere_neg_one_lt_last {n : ℕ} {x : EuclSphere n}
    (hx : x ≠ euclSphereSouthPole n) : -1 < x.val (Fin.last n) := by
  have hle : (x.val (Fin.last n)) ^ 2 ≤ 1 := by
    have hsum := euclSphere_norm_sq x
    have hsingle : (x.val (Fin.last n)) ^ 2 ≤ ∑ i : Fin (n + 1), (x.val i) ^ 2 :=
      Finset.single_le_sum (f := fun j : Fin (n + 1) ↦ (x.val j) ^ 2)
        (fun j _ ↦ sq_nonneg _) (Finset.mem_univ _)
    linarith
  have hge : -1 ≤ x.val (Fin.last n) := by nlinarith
  exact lt_of_le_of_ne hge fun heq ↦ hx ((euclSphere_last_eq_neg_one_iff x).mp heq.symm)

/-- Partial equivalence for the top `n`-cell of `EuclSphere n`. -/
def euclSphereCellPartialEquiv (n : ℕ) :
    PartialEquiv (Fin n → ℝ) (EuclSphere n) where
  toFun := euclSphereCellMap n
  invFun := euclSphereCellInv n
  source := Metric.ball 0 1
  target := {euclSphereSouthPole n}ᶜ
  map_source' v hv := by
    have hv1 : ‖boxToBallHomeomorph n v‖ < 1 := by
      rw [boxToBallHomeomorph_norm]
      simpa only [mem_ball, dist_zero_right] using hv
    intro heq
    have hlast := (euclSphere_last_eq_neg_one_iff _).mpr heq
    simp only [euclSphereCellMap, sphereBallMapAux, Fin.snoc_last, min_eq_right hv1.le] at hlast
    nlinarith [norm_nonneg (boxToBallHomeomorph n v)]
  map_target' x hx := by
    have hgt : -1 < x.val (Fin.last n) := euclSphere_neg_one_lt_last hx
    have hpos : 0 < 2 * (1 + x.val (Fin.last n)) := by linarith
    rw [Metric.mem_ball, dist_zero_right]
    simp only [euclSphereCellInv, boxToBallHomeomorph_symm_norm]
    have hsq : ‖WithLp.toLp 2 (fun i : Fin n ↦
        x.val i.castSucc / Real.sqrt (2 * (1 + x.val (Fin.last n))))‖ ^ 2 < 1 := by
      rw [PiLp.norm_sq_eq_of_L2]
      simp only [Real.norm_eq_abs, sq_abs, div_pow, Real.sq_sqrt hpos.le, ← Finset.sum_div]
      have hsum := euclSphere_norm_sq x
      rw [Fin.sum_univ_castSucc] at hsum
      have hnum : ∑ i : Fin n, (x.val i.castSucc) ^ 2 = 1 - (x.val (Fin.last n)) ^ 2 := by linarith
      rw [hnum, div_lt_one hpos]
      nlinarith
    nlinarith [norm_nonneg (WithLp.toLp 2 (fun i : Fin n ↦
      x.val i.castSucc / Real.sqrt (2 * (1 + x.val (Fin.last n)))))]
  left_inv' v hv := by
    have hv1 : ‖boxToBallHomeomorph n v‖ < 1 := by
      rw [boxToBallHomeomorph_norm]
      simpa only [mem_ball, dist_zero_right] using hv
    set w := boxToBallHomeomorph n v
    have h1w : 0 < 1 - ‖w‖ ^ 2 := by nlinarith [norm_nonneg w]
    have hsqrt : Real.sqrt (2 * (1 + (1 - 2 * ‖w‖ ^ 2))) = 2 * Real.sqrt (1 - ‖w‖ ^ 2) := by
      have h1 : 2 * (1 + (1 - 2 * ‖w‖ ^ 2)) = 2 ^ 2 * (1 - ‖w‖ ^ 2) := by ring
      rw [h1, Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]
    have hden : 2 * Real.sqrt (1 - ‖w‖ ^ 2) ≠ 0 := by positivity
    change (boxToBallHomeomorph n).symm _ = v
    rw [Homeomorph.symm_apply_eq]
    ext i
    simp only [euclSphereCellMap, sphereBallMapAux, Fin.snoc_castSucc, Fin.snoc_last,
      min_eq_right hv1.le, hv1.le, ↓reduceIte, w]
    rw [hsqrt, mul_div_cancel_left₀ _ hden]
  right_inv' x hx := by
    have hgt : -1 < x.val (Fin.last n) := euclSphere_neg_one_lt_last hx
    have hpos : 0 < 2 * (1 + x.val (Fin.last n)) := by linarith
    set w : EuclideanSpace ℝ (Fin n) := WithLp.toLp 2 fun i : Fin n ↦
      x.val i.castSucc / Real.sqrt (2 * (1 + x.val (Fin.last n)))
    have hw_sq : ‖w‖ ^ 2 = (1 - x.val (Fin.last n)) / 2 := by
      rw [PiLp.norm_sq_eq_of_L2]
      simp only [w, Real.norm_eq_abs, sq_abs, div_pow, Real.sq_sqrt hpos.le, ← Finset.sum_div]
      have hsum := euclSphere_norm_sq x
      rw [Fin.sum_univ_castSucc] at hsum
      have hnum : ∑ i : Fin n, (x.val i.castSucc) ^ 2 = 1 - (x.val (Fin.last n)) ^ 2 := by linarith
      rw [hnum]
      have h1 : 1 + x.val (Fin.last n) ≠ 0 := by linarith
      field_simp [hpos.ne', h1]
      ring
    have hw1 : ‖w‖ ≤ 1 := by
      have h1 : (1 - x.val (Fin.last n)) / 2 ≤ 1 := by linarith
      nlinarith [norm_nonneg w]
    have h1w : 1 - ‖w‖ ^ 2 = (1 + x.val (Fin.last n)) / 2 := by linarith
    have hsqrt : 2 * Real.sqrt (1 - ‖w‖ ^ 2) = Real.sqrt (2 * (1 + x.val (Fin.last n))) := by
      rw [h1w]
      have h2 : 2 * (1 + x.val (Fin.last n)) = 2 ^ 2 * ((1 + x.val (Fin.last n)) / 2) := by ring
      rw [h2, Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]
    apply Subtype.ext
    ext k
    have hbtb : boxToBallHomeomorph n (euclSphereCellInv n x) = w := by
      simp only [euclSphereCellInv, Nat.ofNat_nonneg, Real.sqrt_mul, Homeomorph.apply_symm_apply, w]
    simp only [euclSphereCellMap, hbtb, sphereBallMapAux, min_eq_right hw1, hw1, ↓reduceIte]
    refine Fin.lastCases ?_ (fun j ↦ ?_) k
    · simp only [Fin.snoc_last]; linarith
    · simp only [Fin.snoc_castSucc, hsqrt, w]
      exact mul_div_cancel₀ _ (Real.sqrt_ne_zero'.mpr hpos)

lemma euclSphereCellMap_eq_southPole_of_mem_sphere {n : ℕ} {v : Fin n → ℝ}
    (hv : v ∈ Metric.sphere (0 : Fin n → ℝ) 1) :
    euclSphereCellMap n v = euclSphereSouthPole n := by
  have hv1 : ‖boxToBallHomeomorph n v‖ = 1 := by
    rw [boxToBallHomeomorph_norm]
    simpa only [mem_sphere_iff_norm, sub_zero] using hv
  apply Subtype.ext
  ext k
  refine Fin.lastCases ?_ (fun j ↦ ?_) k
  · simp [euclSphereCellMap, sphereBallMapAux, euclSphereSouthPole, hv1]; norm_num
  · simp only [euclSphereCellMap, sphereBallMapAux, hv1, min_self, one_pow, sub_self,
      Real.sqrt_zero, mul_zero, Std.le_refl, ↓reduceIte, zero_mul, mul_one, Fin.snoc_castSucc,
      euclSphereSouthPole]

/-- Explicit 2-cell CW-complex structure on `EuclSphere n` (`n ≥ 1`): one `0`-cell
`{euclSphereSouthPole n}` and one `n`-cell `EuclSphere n \ {euclSphereSouthPole n}`. -/
@[instance_reducible]
def euclSphereCWComplex (n : ℕ) (hn : 1 ≤ n) :
    Topology.CWComplex (Set.univ : Set (EuclSphere n)) := by
  classical
  let Cell : ℕ → Type := fun k ↦ PLift (k = 0 ∨ k = n)
  let map0 : PartialEquiv (Fin 0 → ℝ) (EuclSphere n) :=
    { toFun := fun _ ↦ euclSphereSouthPole n
      invFun := fun _ ↦ Fin.elim0
      source := Metric.ball 0 1
      target := {euclSphereSouthPole n}
      map_source' := fun _ _ ↦ rfl
      map_target' := fun _ _ ↦ by
        rw [Metric.mem_ball, dist_zero_right]
        have : ‖(Fin.elim0 : Fin 0 → ℝ)‖ = 0 := by simp only [Pi.norm_def, Finset.univ_eq_empty,
            Finset.sup_eq_bot_of_isEmpty, bot_eq_zero', NNReal.coe_zero]
        linarith
      left_inv' := fun v _ ↦ by ext i; exact i.elim0
      right_inv' := fun x hx ↦ hx.symm }
  let mapCell (k : ℕ) (c : Cell k) : PartialEquiv (Fin k → ℝ) (EuclSphere n) :=
    if h0 : k = 0 then h0 ▸ map0
    else if hkn : k = n then hkn ▸ euclSphereCellPartialEquiv n
    else False.elim (c.down.elim h0 hkn)
  have hmap0 : ∀ c : Cell 0, mapCell 0 c = map0 := fun _ ↦ by simp only [↓reduceDIte, mapCell]
  have hmapn : ∀ c : Cell n, mapCell n c = euclSphereCellPartialEquiv n := fun _ ↦ by
    have hn0 : n ≠ 0 := by omega
    simp only [hn0, ↓reduceDIte, mapCell]
  exact Topology.CWComplex.mk
    (cell := Cell)
    (map := mapCell)
    (source_eq := fun k c ↦ by
      rcases c.down with rfl | rfl
      · rw [hmap0 c]
      · rw [hmapn c]; rfl)
    (continuousOn := fun k c ↦ by
      rcases c.down with rfl | rfl
      · rw [hmap0 c]; exact continuousOn_const
      · rw [hmapn c]; exact continuousOn_euclSphereCellMap k)
    (continuousOn_symm := fun k c ↦ by
      rcases c.down with rfl | rfl
      · rw [hmap0 c]; exact continuousOn_const
      · rw [hmapn c]
        change ContinuousOn (euclSphereCellInv k) {euclSphereSouthPole k}ᶜ
        refine (boxToBallHomeomorph k).symm.continuous.comp_continuousOn ?_
        refine (PiLp.continuous_toLp 2 _).comp_continuousOn ?_
        refine continuousOn_pi.mpr fun i ↦ ?_
        have hnum : ContinuousOn (fun x : EuclSphere k ↦ x.val i.castSucc)
            {euclSphereSouthPole k}ᶜ :=
          ((PiLp.continuous_apply 2 (fun _ : Fin (k + 1) ↦ ℝ) i.castSucc).comp
            continuous_subtypeVal).continuousOn
        have hden : ContinuousOn (fun x : EuclSphere k ↦
            Real.sqrt (2 * (1 + x.val (Fin.last k)))) {euclSphereSouthPole k}ᶜ := by
          have hl : Continuous (fun x : EuclSphere k ↦ x.val (Fin.last k)) :=
            (PiLp.continuous_apply 2 (fun _ : Fin (k + 1) ↦ ℝ) (Fin.last k)).comp
              continuous_subtypeVal
          exact (Continuous.sqrt (continuous_const.mul (continuous_const.add hl))).continuousOn
        exact hnum.div hden fun x hx ↦
          Real.sqrt_ne_zero'.mpr (by linarith [euclSphere_neg_one_lt_last hx]))
    (pairwiseDisjoint' := by
      rintro ⟨k₁, c₁⟩ _ ⟨k₂, c₂⟩ _ hne
      dsimp only [Function.onFun]
      rcases c₁.down with rfl | rfl <;> rcases c₂.down with rfl | rfl
      · exfalso; apply hne; cases c₁; cases c₂; rfl
      · rw [hmap0 c₁, hmapn c₂, Set.disjoint_left]
        rintro x ⟨w, _, rfl⟩ ⟨v, hv, hx⟩
        have hmem : (euclSphereCellPartialEquiv k₂) v ∈ ({euclSphereSouthPole k₂}ᶜ : Set _) :=
          (euclSphereCellPartialEquiv k₂).map_source hv
        exact hmem hx
      · rw [hmapn c₁, hmap0 c₂, Set.disjoint_left]
        rintro x ⟨v, hv, rfl⟩ ⟨w, _, hx⟩
        have hmem : (euclSphereCellPartialEquiv k₁) v ∈ ({euclSphereSouthPole k₁}ᶜ : Set _) :=
          (euclSphereCellPartialEquiv k₁).map_source hv
        exact hmem hx.symm
      · exfalso; apply hne; cases c₁; cases c₂; rfl)
    (mapsTo' := fun k c ↦ by
      rcases c.down with rfl | rfl
      · refine ⟨fun _ ↦ ∅, fun v hv ↦ ?_⟩
        rw [Metric.mem_sphere, dist_zero_right] at hv
        have : ‖v‖ = 0 := by simp only [Pi.norm_def, Finset.univ_eq_empty,
            Finset.sup_eq_bot_of_isEmpty, bot_eq_zero', NNReal.coe_zero]
        linarith
      · let c0 : Cell 0 := PLift.up (Or.inl rfl)
        refine ⟨fun m ↦ if hm : m = 0 then {hm ▸ c0} else ∅, fun v hv ↦ ?_⟩
        rw [hmapn c]
        refine Set.mem_iUnion₂.mpr ⟨0, hn, Set.mem_iUnion₂.mpr ⟨c0, by simp, ?_⟩⟩
        rw [hmap0 c0]
        refine ⟨0, Metric.mem_closedBall_self zero_le_one, ?_⟩
        exact (euclSphereCellMap_eq_southPole_of_mem_sphere hv).symm)
    (closed' := fun A _ hA ↦ by
      let c0 : Cell 0 := PLift.up (Or.inl rfl)
      let cn : Cell n := PLift.up (Or.inr rfl)
      have hcov : A = (A ∩ mapCell 0 c0 '' Metric.closedBall 0 1) ∪
          (A ∩ mapCell n cn '' Metric.closedBall 0 1) := by
        ext x
        simp only [Set.mem_union, Set.mem_inter_iff, Set.mem_image]
        constructor
        · intro hxA
          by_cases hs : x = euclSphereSouthPole n
          · left
            refine ⟨hxA, 0, Metric.mem_closedBall_self zero_le_one, ?_⟩
            rw [hmap0 c0]; exact hs.symm
          · right
            refine ⟨hxA, (euclSphereCellPartialEquiv n).symm x,
              Metric.ball_subset_closedBall ((euclSphereCellPartialEquiv n).map_target hs), ?_⟩
            rw [hmapn cn]
            exact (euclSphereCellPartialEquiv n).right_inv hs
        · rintro (⟨hxA, _⟩ | ⟨hxA, _⟩) <;> exact hxA
      rw [hcov]
      exact (hA 0 c0).union (hA n cn))
    (union' := by
      let c0 : Cell 0 := PLift.up (Or.inl rfl)
      let cn : Cell n := PLift.up (Or.inr rfl)
      ext x
      simp only [Set.mem_iUnion, Set.mem_image, Set.mem_univ, iff_true]
      by_cases hs : x = euclSphereSouthPole n
      · refine ⟨0, c0, 0, Metric.mem_closedBall_self zero_le_one, ?_⟩
        rw [hmap0 c0]; exact hs.symm
      · refine ⟨n, cn, (euclSphereCellPartialEquiv n).symm x,
          Metric.ball_subset_closedBall ((euclSphereCellPartialEquiv n).map_target hs), ?_⟩
        rw [hmapn cn]
        exact (euclSphereCellPartialEquiv n).right_inv hs)

/-- Every Euclidean sphere `EuclSphere n` (`n ≥ 1`) is a CW-complex. -/
theorem euclSphere_cwComplexSpace (n : ℕ) (hn : 1 ≤ n) : CWComplexSpace (EuclSphere n) :=
  ⟨inferInstance, ⟨euclSphereCWComplex n hn⟩⟩

end SphereCWAndHomotopy

section CircleHomologyHelpers

lemma module_finite_of_subsingleton (R M : Type*) [Ring R] [AddCommGroup M] [Module R M]
    [Subsingleton M] : Module.Finite R M :=
  ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩

/-- Helper: a `ℤ`-module linearly equivalent to `ℤ` is torsion-free. -/
lemma torsionFree_of_linearEquiv_int {M : Type*} [AddCommGroup M] [Module ℤ M]
    (e : M ≃ₗ[ℤ] ℤ) : ∀ (x : M) (k : ℕ), k ≠ 0 → k • x = 0 → x = 0 := by
  intro x k hk hkx
  apply e.injective
  rw [map_zero]
  have hmul : (k : ℤ) * e x = 0 := by
    have := congrArg e hkx
    simpa only [mul_eq_zero, Int.natCast_eq_zero, EmbeddingLike.map_eq_zero_iff, map_nsmul,
        Int.nsmul_eq_mul, map_zero] using this
  exact (mul_eq_zero.mp hmul).resolve_left (Nat.cast_ne_zero.mpr hk)


/-- Helper: any subsingleton additive commutative group is torsion-free. -/
lemma torsionFree_of_subsingleton {M : Type*} [AddCommGroup M]
    (h : Subsingleton M) : ∀ (x : M) (k : ℕ), k ≠ 0 → k • x = 0 → x = 0 :=
  fun x _ _ _ ↦ @Subsingleton.elim _ h x 0


end CircleHomologyHelpers

/-! #### 7: `Circle` (`S¹`) -/

section CircleLandmarks

/-- The circle `S¹` is a CW complex. -/
theorem circle_cwComplexSpace : CWComplexSpace Circle := by
  have : CWComplexSpace (EuclSphere 1) := euclSphere_cwComplexSpace 1 le_rfl
  exact cwComplexSpace_of_homeomorph circleHomeomorphEuclSphereOne.symm

/-- The circle `S¹` is aspherical (covered by the contractible real line `ℝ`). -/
theorem circle_aspherical : AsphericalSpace Circle := by
  have hcov : IsCoveringMap (AddCircle.homeomorphCircle' ∘ ((↑) : ℝ → AddCircle (2 * Real.pi))) :=
    Circle.isAddQuotientCoveringMap_homeomorphCircle_comp.isCoveringMap
  have hsurj : Surjective (AddCircle.homeomorphCircle' ∘ ((↑) : ℝ → AddCircle (2 * Real.pi))) :=
    AddCircle.homeomorphCircle'.surjective.comp QuotientAddGroup.mk_surjective
  have : AsphericalSpace ℝ := contractible_aspherical
  exact isCoveringMap_aspherical_of_aspherical hcov hsurj

/-- The circle `S¹` has abelian fundamental group (`π₁(S¹) ≅ ℤ`). -/
theorem circle_abelianFundamentalGroup : AbelianFundamentalGroupSpace Circle :=
  ⟨fun x ↦ by
    obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int x
    intro a b
    apply e.injective
    rw [map_mul, map_mul, mul_comm]⟩

/-- The circle `S¹` does not have finite fundamental group (`π₁(S¹) ≅ ℤ` is infinite). -/
theorem circle_not_finiteFundamentalGroup : ¬FiniteFundamentalGroupSpace Circle := by
  intro hF
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int (1 : Circle)
  have : Finite (FundamentalGroup Circle 1) := hF.out 1
  have : Finite (Multiplicative ℤ) := Finite.of_equiv _ e.toEquiv
  have : Finite ℤ := Finite.of_equiv _ Multiplicative.toAdd
  exact not_finite ℤ

/-- The circle `S¹` has finitely generated fundamental group (`π₁(S¹) ≅ ℤ`). -/
theorem circle_finitelyGeneratedFundamentalGroup :
    FinitelyGeneratedFundamentalGroupSpace Circle :=
  ⟨fun x ↦ by
    obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int x
    have hZ : Group.FG (Multiplicative ℤ) := by
      rw [Group.fg_iff]
      refine ⟨{Multiplicative.ofAdd (1 : ℤ)}, ?_, Set.finite_singleton _⟩
      rw [Subgroup.eq_top_iff']
      intro g
      have : g = (Multiplicative.ofAdd (1 : ℤ)) ^ (Multiplicative.toAdd g) := by
        apply Multiplicative.toAdd.injective; simp only [toAdd_zpow, toAdd_ofAdd, Int.zsmul_eq_mul,
            mul_one]
      rw [this]
      exact Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_singleton _)) _
    exact Group.fg_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective⟩

/-- The circle `S¹` has torsion-free fundamental group (`π₁(S¹) ≅ ℤ`). -/
theorem circle_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace Circle :=
  ⟨fun x g n hn hgn ↦ by
    obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int x
    apply e.injective
    rw [map_one]
    apply Multiplicative.toAdd.injective
    have h := congrArg (fun u ↦ Multiplicative.toAdd (e u)) hgn
    simp only [map_pow, map_one, toAdd_pow, toAdd_one, nsmul_eq_mul] at h
    exact (mul_eq_zero.mp h).resolve_left (Nat.cast_ne_zero.mpr hn)⟩

/-- The circle `S¹` is not simply connected. -/
theorem circle_not_simplyConnected : ¬SimplyConnectedSpace Circle := by
  intro hSC
  exact circle_not_finiteFundamentalGroup simplyConnected_finiteFundamentalGroup

/-- The circle `S¹` is not contractible. -/
theorem circle_not_contractible : ¬ContractibleSpace Circle :=
  fun _ ↦ circle_not_simplyConnected contractible_simplyConnected

/-- The circle `S¹` does not have trivial first homology (`H₁(S¹; ℤ) ≅ ℤ`). -/
theorem circle_not_trivialFirstHomology : ¬TrivialFirstHomologySpace Circle := by
  intro hT
  have : Subsingleton (SingularHomology ℤ Circle 1) := hT.out
  have hsub : Subsingleton ℤ := (singularHomologyCircleEquiv ℤ).2.1.symm.toEquiv.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℤ) 1)

/-- The circle `S¹` is not acyclic. -/
theorem circle_not_acyclic : ¬AcyclicSpace Circle :=
  fun _ ↦ circle_not_trivialFirstHomology acyclic_trivialFirstHomology

/-- The circle `S¹` is not rationally acyclic (`H₁(S¹; ℚ) ≅ ℚ`). -/
theorem circle_not_rationallyAcyclic : ¬RationallyAcyclicSpace Circle := by
  intro hR
  have : Subsingleton (SingularHomology ℚ Circle 1) := hR.vanish 1 le_rfl
  have hsub : Subsingleton ℚ := (singularHomologyCircleEquiv ℚ).2.1.symm.toEquiv.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℚ) 1)

/-- The circle `S¹` has torsion-free integral homology. -/
theorem circle_torsionFreeHomology : TorsionFreeHomologySpace Circle := by
  refine ⟨fun n ↦ ?_⟩
  match n with
  | 0 => exact torsionFree_of_linearEquiv_int (singularHomologyCircleEquiv ℤ).1
  | 1 => exact torsionFree_of_linearEquiv_int (singularHomologyCircleEquiv ℤ).2.1
  | k + 2 =>
    exact torsionFree_of_subsingleton ((singularHomologyCircleEquiv ℤ).2.2 (k + 2) (by omega))

/-- The circle `S¹` has finitely generated integral homology. -/
theorem circle_finitelyGeneratedHomology : FinitelyGeneratedHomologySpace Circle := by
  refine ⟨⟨2, fun n hn ↦ (singularHomologyCircleEquiv ℤ).2.2 n hn⟩, fun n ↦ ?_⟩
  match n with
  | 0 => exact Module.Finite.equiv (singularHomologyCircleEquiv ℤ).1.symm
  | 1 => exact Module.Finite.equiv (singularHomologyCircleEquiv ℤ).2.1.symm
  | k + 2 =>
    exact @module_finite_of_subsingleton ℤ _ _ _ _
      ((singularHomologyCircleEquiv ℤ).2.2 (k + 2) (by omega))

/-- The circle `S¹` has Euler characteristic zero (`χ(S¹) = 1 - 1 = 0`). -/
theorem circle_eulerCharacteristicZero : EulerCharacteristicZeroSpace Circle := by
  refine ⟨2, fun n hn ↦ (singularHomologyCircleEquiv ℚ).2.2 n hn, fun n ↦ ?_, ?_⟩
  · match n with
    | 0 => exact Module.Finite.equiv (singularHomologyCircleEquiv ℚ).1.symm
    | 1 => exact Module.Finite.equiv (singularHomologyCircleEquiv ℚ).2.1.symm
    | k + 2 =>
      exact @module_finite_of_subsingleton ℚ _ _ _ _
        ((singularHomologyCircleEquiv ℚ).2.2 (k + 2) (by omega))
  · have h0 : Module.finrank ℚ (SingularHomology ℚ Circle 0) = 1 := by
      rw [(singularHomologyCircleEquiv ℚ).1.finrank_eq, Module.finrank_self]
    have h1 : Module.finrank ℚ (SingularHomology ℚ Circle 1) = 1 := by
      rw [(singularHomologyCircleEquiv ℚ).2.1.finrank_eq, Module.finrank_self]
    simp only [Int.reduceNeg, Finset.sum_range_succ, Finset.range_one, Finset.sum_singleton,
        pow_zero, h0, Nat.cast_one, mul_one, pow_one, h1, add_neg_cancel]

end CircleLandmarks

end TopologyByExample.CWManifolds
