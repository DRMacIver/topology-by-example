/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Topology.UnitInterval
import TopologyByExample.OpenProblems.Resolved.CircleDegrees
import TopologyByExample.OpenProblems.Resolved.CircleLogs
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Maps.Proper.CompactlyGenerated
import Mathlib.Tactic

/-!
# The roots of a cubic polynomial over a loop

The points `(X, Y)` with `Y ^ 2 ≠ X ^ 3` parametrize the cubic polynomials
`z ^ 3 - 3 * X * z + 2 * Y` with three different roots, and the space of the pairs of a polynomial
and one of its roots is a covering space. Over the loop `(0, √2 * ζ)`, where `ζ` is a point of the
circle, there is no continuous choice of a root. Over a neighbourhood of `(1, 1)` there is one,
because `-2` is a simple root of `z ^ 3 - 3 * z + 2`. Therefore the loop is not homotopic in the
space of the pairs with `Y ^ 2 ≠ X ^ 3` to a map to a small neighbourhood of `(1, 1)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TrefoilMembrane

/-- The polynomial with the given linear coefficient and the given root. -/
noncomputable def cubic (e : ℂ × ℂ) : ℂ × ℂ := (e.1, (3 * e.1 * e.2 - e.2 ^ 3) / 2)

/-- The polynomials with three different roots. -/
def regular : Set (ℂ × ℂ) := {q | q.2 ^ 2 ≠ q.1 ^ 3}

theorem notMem_regular {q : ℂ × ℂ} : q ∉ regular ↔ q.2 ^ 2 = q.1 ^ 3 := not_not

theorem continuous_cubic : Continuous cubic := by
  unfold cubic
  fun_prop

theorem ne_of_regular {e : ℂ × ℂ} (h : cubic e ∈ regular) : e.1 - e.2 ^ 2 ≠ 0 := by
  intro h0
  refine h ?_
  simp only [cubic]
  rw [sub_eq_zero.1 h0]
  ring

/-- The derivative at a simple root. -/
private noncomputable def deriv (e : ℂ × ℂ) (h : e.1 - e.2 ^ 2 ≠ 0) : (ℂ × ℂ) ≃L[ℂ] ℂ × ℂ :=
  ContinuousLinearEquiv.ofContinuousLinearMap
    ((ContinuousLinearMap.fst ℂ ℂ ℂ).prod ((3 * e.2 / 2) • ContinuousLinearMap.fst ℂ ℂ ℂ +
      (3 * (e.1 - e.2 ^ 2) / 2) • ContinuousLinearMap.snd ℂ ℂ ℂ))
    ((ContinuousLinearMap.fst ℂ ℂ ℂ).prod ((3 * (e.1 - e.2 ^ 2) / 2)⁻¹ •
      (ContinuousLinearMap.snd ℂ ℂ ℂ - (3 * e.2 / 2) • ContinuousLinearMap.fst ℂ ℂ ℂ)))
    (ContinuousLinearMap.ext fun v ↦ by
      refine Prod.ext rfl ?_
      simp
      field_simp
      ring)
    (ContinuousLinearMap.ext fun v ↦ by
      refine Prod.ext rfl ?_
      simp
      field_simp)

private theorem hasStrictFDerivAt (e : ℂ × ℂ) (h : e.1 - e.2 ^ 2 ≠ 0) :
    HasStrictFDerivAt cubic (deriv e h : (ℂ × ℂ) →L[ℂ] ℂ × ℂ) e := by
  have h1 : HasStrictFDerivAt (fun e : ℂ × ℂ ↦ e.1) (ContinuousLinearMap.fst ℂ ℂ ℂ) e :=
    hasStrictFDerivAt_fst
  have h2 : HasStrictFDerivAt (fun e : ℂ × ℂ ↦ e.2) (ContinuousLinearMap.snd ℂ ℂ ℂ) e :=
    hasStrictFDerivAt_snd
  have h3 := h1.prodMk ((((h1.const_mul 3).mul h2).sub (h2.pow 3)).mul_const (2⁻¹ : ℂ))
  refine h3.congr_fderiv ?_
  refine ContinuousLinearMap.ext fun v ↦ Prod.ext rfl ?_
  simp [deriv]
  ring

private theorem isClosedMap_cubic : IsClosedMap cubic := by
  refine IsProperMap.isClosedMap (isProperMap_iff_isCompact_preimage.2
    ⟨continuous_cubic, fun K hK ↦ ?_⟩)
  obtain ⟨R, hR1, hR⟩ : ∃ R : ℝ, 1 ≤ R ∧ ∀ q ∈ K, ‖q‖ ≤ R := by
    obtain ⟨R, hR⟩ := hK.isBounded.exists_norm_le
    exact ⟨max R 1, le_max_right _ _, fun q hq ↦ (hR q hq).trans (le_max_left _ _)⟩
  refine (isCompact_closedBall (0 : ℂ × ℂ) (3 * R)).of_isClosed_subset
    (hK.isClosed.preimage continuous_cubic) fun e he ↦ ?_
  have h := hR _ he
  have h1 : ‖e.1‖ ≤ R := (norm_fst_le (cubic e)).trans h
  have h2 : ‖(3 * e.1 * e.2 - e.2 ^ 3) / 2‖ ≤ R := (norm_snd_le (cubic e)).trans h
  rw [mem_closedBall_zero_iff, Prod.norm_def]
  refine max_le (by linarith) ?_
  by_contra! hz
  have h3 : ‖e.2‖ ^ 3 ≤ 3 * R * ‖e.2‖ + 2 * R := by
    have h4 : e.2 ^ 3 = 3 * e.1 * e.2 - 2 * ((3 * e.1 * e.2 - e.2 ^ 3) / 2) := by ring
    calc ‖e.2‖ ^ 3 = ‖e.2 ^ 3‖ := (norm_pow _ _).symm
      _ = ‖3 * e.1 * e.2 - 2 * ((3 * e.1 * e.2 - e.2 ^ 3) / 2)‖ := congrArg norm h4
      _ ≤ ‖3 * e.1 * e.2‖ + ‖2 * ((3 * e.1 * e.2 - e.2 ^ 3) / 2)‖ := norm_sub_le _ _
      _ = 3 * ‖e.1‖ * ‖e.2‖ + 2 * ‖(3 * e.1 * e.2 - e.2 ^ 3) / 2‖ := by
        simp only [norm_mul, Complex.norm_ofNat]
      _ ≤ 3 * R * ‖e.2‖ + 2 * R := by gcongr
  have h5 : 1 < ‖e.2‖ := by linarith
  have h6 : 3 * R * ‖e.2‖ ^ 2 < ‖e.2‖ ^ 3 := by
    rw [pow_succ' ‖e.2‖ 2]
    exact mul_lt_mul_of_pos_right hz (by positivity)
  nlinarith [mul_pos (show 0 < R by linarith) (show 0 < ‖e.2‖ - 1 by linarith),
    mul_nonneg (show 0 ≤ R by linarith) (sq_nonneg (‖e.2‖ - 1))]

private theorem finite_fibre (q : ℂ × ℂ) : (cubic ⁻¹' {q}).Finite := by
  let P : Polynomial ℂ := Polynomial.X ^ 3 -
    (Polynomial.C (3 * q.1) * Polynomial.X - Polynomial.C (2 * q.2))
  have hd : (Polynomial.C (3 * q.1) * Polynomial.X - Polynomial.C (2 * q.2)).degree ≤ 1 :=
    (Polynomial.degree_sub_le _ _).trans (max_le (Polynomial.degree_C_mul_X_le _)
      (Polynomial.degree_C_le.trans zero_le_one))
  have hP : P ≠ 0 := (Polynomial.monic_X_pow_sub (hd.trans_lt (by norm_num))).ne_zero
  refine ((Polynomial.finite_setOfPred_isRoot hP).image fun z ↦ (q.1, z)).subset fun e he ↦ ?_
  have he : cubic e = q := mem_singleton_iff.1 he
  have h1 : (cubic e).1 = q.1 := congrArg Prod.fst he
  have h2 : (cubic e).2 = q.2 := congrArg Prod.snd he
  change e.1 = q.1 at h1
  change (3 * e.1 * e.2 - e.2 ^ 3) / 2 = q.2 at h2
  refine ⟨e.2, ?_, Prod.ext h1.symm rfl⟩
  change P.IsRoot e.2
  simp only [P, Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X,
    Polynomial.eval_mul, Polynomial.eval_C]
  rw [← h2, ← h1]
  ring

private theorem isCoveringMapOn : IsCoveringMapOn cubic regular :=
  isClosedMap_cubic.isCoveringMapOn_of_isLocalHomeomorphOn (fun q _ ↦ finite_fibre q) fun e he ↦
    ⟨(hasStrictFDerivAt e (ne_of_regular he)).toOpenPartialHomeomorph cubic,
      (hasStrictFDerivAt e (ne_of_regular he)).mem_toOpenPartialHomeomorph_source, rfl⟩

/-- Near `(1, 1)` there is a continuous choice of a root. -/
theorem exists_section : ∃ O : Set (ℂ × ℂ), IsOpen O ∧ (1, 1) ∈ O ∧ ∃ s : ℂ × ℂ → ℂ × ℂ,
    ContinuousOn s O ∧ ∀ q ∈ O, cubic (s q) = q := by
  have h := hasStrictFDerivAt (1, -2) (by norm_num)
  have h1 : cubic (1, -2) = (1, 1) := Prod.ext rfl (by simp only [cubic]; norm_num)
  refine ⟨(h.toOpenPartialHomeomorph cubic).target, (h.toOpenPartialHomeomorph cubic).open_target,
    h1 ▸ h.image_mem_toOpenPartialHomeomorph_target, (h.toOpenPartialHomeomorph cubic).symm,
    (h.toOpenPartialHomeomorph cubic).continuousOn_symm, fun q hq ↦
    (h.toOpenPartialHomeomorph cubic).right_inv hq⟩

/-- There is no continuous cube root on the circle. -/
theorem not_exists_cube_root {g : Circle → Circle} (hg : Continuous g) (c : Circle) :
    ¬ ∀ z, g z ^ 3 = c * z := by
  intro h
  obtain ⟨d, p, hp, hgp⟩ := CircleLogs.exists_form hg
  obtain ⟨a, ha⟩ := Circle.exp_surjective c
  refine CircleLogs.not_inessential_id (CircleLogs.Inessential.of_zpow (d := 3 * d - 1)
    (by fun_prop) (by omega) ⟨fun z ↦ a - 3 * p z, by fun_prop, fun z ↦ ?_⟩)
  have h1 := h z
  rw [hgp, mul_pow, ← ha] at h1
  change z ^ (3 * d - 1) = _
  rw [Circle.exp_sub, eq_div_iff_mul_eq']
  have h2 : Circle.exp (3 * p z) = Circle.exp (p z) ^ 3 := by
    rw [show 3 * p z = p z + p z + p z by ring, Circle.exp_add, Circle.exp_add, pow_succ,
      pow_two]
  have h3 : z ^ (3 * d - 1) = (z ^ d) ^ 3 * z⁻¹ := by
    rw [zpow_sub_one, mul_comm 3 d, zpow_mul]
    rfl
  rw [h2, h3, mul_right_comm, h1, mul_inv_cancel_right]

/-- The loop `(0, √2 * ζ)` is not homotopic among the polynomials with three different roots to a
loop with a continuous choice of a root. -/
theorem not_homotopy {G : unitInterval × Circle → ℂ × ℂ} (hG : Continuous G)
    (hGr : ∀ p, G p ∈ regular) (h1 : ∀ z : Circle, G (1, z) = (0, (√2 : ℝ) * (z : ℂ)))
    {s : Circle → ℂ × ℂ} (hs : Continuous s) (hsG : ∀ z, cubic (s z) = G (0, z)) : False := by
  have hcov := isCoveringMapOn.isCoveringMap_restrictPreimage
  let H : C(unitInterval × Circle, regular) := ⟨fun p ↦ ⟨G p, hGr p⟩, hG.subtype_mk _⟩
  have hsr : ∀ z, s z ∈ cubic ⁻¹' regular := fun z ↦ by
    rw [mem_preimage, hsG]
    exact hGr _
  let f : C(Circle, cubic ⁻¹' regular) := ⟨fun z ↦ ⟨s z, hsr z⟩, hs.subtype_mk _⟩
  have hf : ∀ z, H (0, z) = regular.restrictPreimage cubic (f z) := fun z ↦
    Subtype.ext (hsG z).symm
  let L := hcov.liftHomotopy H f hf
  have hL : ∀ z, cubic (L (1, z)).val = (0, (√2 : ℝ) * (z : ℂ)) := fun z ↦ by
    have := congrArg Subtype.val (congrFun (hcov.liftHomotopy_lifts H f hf) (1, z))
    exact this.trans (h1 z)
  let k : Circle → ℂ := fun z ↦ (L (1, z)).val.2
  have hk : Continuous k := by fun_prop
  have hk3 : ∀ z, k z ^ 3 = -(2 * (√2 : ℝ)) * z := fun z ↦ by
    have h2 : (L (1, z)).val.1 = 0 := congrArg Prod.fst (hL z)
    have h3 : (3 * (L (1, z)).val.1 * k z - k z ^ 3) / 2 = (√2 : ℝ) * (z : ℂ) :=
      congrArg Prod.snd (hL z)
    rw [h2] at h3
    linear_combination -2 * h3
  have hk0 : ∀ z, k z ≠ 0 := fun z h ↦ by
    have := hk3 z
    rw [h, zero_pow three_ne_zero] at this
    simp at this
  let g : Circle → Circle := fun z ↦ ⟨k z / ‖k z‖, by
    rw [Submonoid.unitSphere, Submonoid.mem_mk, Subsemigroup.mem_mk, mem_sphere_zero_iff_norm]
    rw [norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 (hk0 z))]⟩
  have hgk : ∀ z, (g z : ℂ) = k z / ‖k z‖ := fun _ ↦ rfl
  have hg : Continuous g := (hk.div (Complex.continuous_ofReal.comp hk.norm) fun z ↦
    Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 (hk0 z))).subtype_mk _
  refine not_exists_cube_root hg (Circle.exp Real.pi) fun z ↦ ?_
  have h2 : ‖k z‖ ^ 3 = 2 * √2 := by
    rw [← norm_pow, hk3, norm_mul, Circle.norm_coe, mul_one, norm_neg, norm_mul,
      Complex.norm_real, Complex.norm_ofNat, Real.norm_of_nonneg (Real.sqrt_nonneg _)]
  refine Circle.ext ?_
  rw [Circle.coe_pow, Circle.coe_mul, Circle.coe_exp, Complex.exp_pi_mul_I, hgk, div_pow,
    hk3, ← Complex.ofReal_pow, h2]
  have h3 : ((√2 : ℝ) : ℂ) ≠ 0 := by simp
  push_cast
  field_simp

end TopologyByExample.OpenProblems.Resolved.TrefoilMembrane
