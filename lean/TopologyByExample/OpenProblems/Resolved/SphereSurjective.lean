/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import TopologyByExample.OpenProblems.Resolved.CircleMaps
import Mathlib.Tactic

/-!
# Self-maps of the sphere near the identity are surjective

The two-dimensional sphere is realised as the unit sphere of `ℂ × ℝ` with the Euclidean norm. A map
of the sphere to itself which moves no point by more than `1/2` is surjective. The proof uses only
the lifting of maps of the plane to the circle: a map of a closed disc of radius `r` to the plane
which moves every point by less than `r` has a zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SphereSurjective

/-- A map of a disc which moves every point by less than the radius has a zero. -/
private theorem exists_zero {r : ℝ} (hr : 0 < r) {H : ℂ → ℂ}
    (hH : ContinuousOn H (Metric.closedBall 0 r))
    (hd : ∀ v ∈ Metric.closedBall (0 : ℂ) r, ‖H v - v‖ < r) :
    ∃ v ∈ Metric.closedBall (0 : ℂ) r, H v = 0 := by
  by_contra! hne
  let K (p : ℝ × ℝ) : ℂ := (r * max 0 (min p.1 1) : ℝ) * (Circle.exp p.2 : ℂ)
  have hK : Continuous K := by
    refine (Complex.continuous_ofReal.comp (by fun_prop)).mul ?_
    exact continuous_subtypeVal.comp (Circle.exp.continuous.comp continuous_snd)
  have hKm (p) : K p ∈ Metric.closedBall (0 : ℂ) r := by
    have h1 : 0 ≤ max 0 (min p.1 1) := le_max_left _ _
    have h2 : max 0 (min p.1 1) ≤ 1 := max_le zero_le_one (min_le_right _ _)
    rw [mem_closedBall_zero_iff, norm_mul, Circle.norm_coe, mul_one, Complex.norm_real,
      Real.norm_of_nonneg (mul_nonneg hr.le h1)]
    exact mul_le_of_le_one_right hr.le h2
  have hHK : Continuous (H ∘ K) := hH.comp_continuous hK hKm
  let N (p : ℝ × ℝ) : Circle := ⟨H (K p) / ‖H (K p)‖, by
    have := norm_ne_zero_iff.2 (hne _ (hKm p))
    exact mem_sphere_zero_iff_norm.2 (by
      rw [norm_div, Complex.norm_real, norm_norm, div_self this])⟩
  have hN : Continuous N := (hHK.div (Complex.continuous_ofReal.comp hHK.norm) fun p ↦
    Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 (hne _ (hKm p)))).subtype_mk _
  have : SimplyConnectedSpace (ℝ × ℝ) := SimplyConnectedSpace.ofContractible _
  obtain ⟨φ, ⟨-, hφ⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    ⟨N, hN⟩ (0, 0) (Complex.arg (N (0, 0))) (Circle.exp_arg _)
  have hφ' (p) : Circle.exp (φ p) = N p := congrFun hφ p
  have hKN {p q : ℝ × ℝ} (h : K p = K q) : N p = N q := Subtype.ext (by simp only [N, h])
  -- the lift is constant over the centre of the disc
  have h1 : φ (0, 0) = φ (0, 2 * Real.pi) := by
    have h2 := CircleMaps.sub_eq_sub (isPreconnected_univ (α := ℝ)) (φ := fun t ↦ φ (0, t))
      (ψ := fun _ ↦ φ (0, 0)) (by fun_prop) (by fun_prop) (fun t _ ↦ by
        rw [hφ', hφ']; exact hKN (by simp [K])) (mem_univ 0) (mem_univ (2 * Real.pi))
    linarith
  -- so the lift is periodic on the boundary
  have h2 : φ (1, 0) = φ (1, 2 * Real.pi) := by
    have h3 := CircleMaps.sub_eq_sub (isPreconnected_univ (α := ℝ)) (φ := fun s ↦ φ (s, 0))
      (ψ := fun s ↦ φ (s, 2 * Real.pi)) (by fun_prop) (by fun_prop) (fun t _ ↦ by
        rw [hφ', hφ']; exact hKN (by simp [K])) (mem_univ 0) (mem_univ 1)
    linarith
  have hcos (t : ℝ) : 0 < Real.cos (φ (1, t) - t) := by
    have hKt : K (1, t) = r * (Circle.exp t : ℂ) := by simp [K]
    set e : ℂ := (Circle.exp t : ℂ) with he
    have hen : e.re * e.re + e.im * e.im = 1 := by
      rw [← Complex.normSq_apply, Complex.normSq_eq_norm_sq, he, Circle.norm_coe, one_pow]
    have h4 := hd _ (hKm (1, t))
    set h := H (K (1, t)) with hh
    have h5 : 0 < ‖h‖ := norm_pos_iff.2 (hne _ (hKm _))
    have h6 : 0 < h.re * e.re + h.im * e.im := by
      have h7 : ‖h - K (1, t)‖ ^ 2 < r ^ 2 := pow_lt_pow_left₀ h4 (norm_nonneg _) two_ne_zero
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, hKt] at h7
      simp only [Complex.sub_re, Complex.sub_im, Complex.re_ofReal_mul, Complex.im_ofReal_mul] at h7
      have h8 : 0 < 2 * r * (h.re * e.re + h.im * e.im) := by
        nlinarith [sq_nonneg h.re, sq_nonneg h.im, hen]
      exact pos_of_mul_pos_right h8 (by linarith)
    have h7 : ((Circle.exp (φ (1, t) - t) : Circle) : ℂ) = h / ‖h‖ * (starRingEnd ℂ) e := by
      rw [Circle.exp_sub, Circle.coe_div, hφ', div_eq_mul_inv, ← Circle.coe_inv,
        Circle.coe_inv_eq_conj]
    have h8 : Real.cos (φ (1, t) - t) = (h.re * e.re + h.im * e.im) / ‖h‖ := by
      have h9 := congrArg Complex.re h7
      rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re] at h9
      rw [h9, Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.div_ofReal_re,
        Complex.div_ofReal_im]
      ring
    rw [h8]; exact div_pos h6 h5
  obtain ⟨k, hk⟩ : ∃ k : ℤ, k = ⌊(φ (1, 0) - Real.pi) / (2 * Real.pi)⌋ := ⟨_, rfl⟩
  have hpi := Real.pi_pos
  have h3 := Int.floor_le ((φ (1, 0) - Real.pi) / (2 * Real.pi))
  have h4 := Int.lt_floor_add_one ((φ (1, 0) - Real.pi) / (2 * Real.pi))
  rw [← hk, le_div_iff₀ (by linarith)] at h3
  rw [← hk, div_lt_iff₀ (by linarith)] at h4
  obtain ⟨t, -, ht⟩ := intermediate_value_uIcc (a := 0) (b := 2 * Real.pi)
    (f := fun t ↦ φ (1, t) - t) (by fun_prop) (show Real.pi + k * (2 * Real.pi) ∈ _ by
      rw [mem_uIcc]
      right
      constructor <;> linarith)
  have h5 := hcos t
  simp only at ht
  rw [ht, Real.cos_add_int_mul_two_pi, Real.cos_pi] at h5
  norm_num at h5

/-- The Euclidean space `ℂ × ℝ`. -/
public abbrev Space : Type := WithLp 2 (ℂ × ℝ)

/-- The unit sphere. -/
public abbrev Sph : Type := Metric.sphere (0 : Space) 1

public theorem eq_one (x : Sph) : ‖x.val.fst‖ ^ 2 + x.val.snd ^ 2 = 1 := by
  have h := WithLp.prod_norm_sq_eq_of_L2 x.val
  rw [mem_sphere_zero_iff_norm.1 x.property, one_pow, Real.norm_eq_abs, sq_abs] at h
  exact h.symm

/-- The point of the sphere with given coordinates. -/
@[expose] public def mk (v : ℂ) (z : ℝ) (h : ‖v‖ ^ 2 + z ^ 2 = 1) : Sph :=
  ⟨WithLp.toLp 2 (v, z), by
    have h1 := WithLp.prod_norm_sq_eq_of_L2 (WithLp.toLp 2 (v, z))
    rw [Real.norm_eq_abs, sq_abs] at h1
    rw [mem_sphere_zero_iff_norm, ← sq_eq_sq₀ (norm_nonneg _) zero_le_one, h1, one_pow]
    exact h⟩

public theorem ext {x y : Sph} (h1 : x.val.fst = y.val.fst) (h2 : x.val.snd = y.val.snd) : x = y :=
  Subtype.ext ((WithLp.equiv 2 _).injective (Prod.ext h1 h2))

/-- The north pole. -/
@[expose] public def north : Sph := mk 0 1 (by simp)

private theorem dist_coords (x y : Sph) :
    ‖x.val.fst - y.val.fst‖ ≤ dist x y ∧ |x.val.snd - y.val.snd| ≤ dist x y := by
  have h := WithLp.prod_norm_sq_eq_of_L2 (x.val - y.val)
  rw [Subtype.dist_eq, dist_eq_norm]
  constructor
  · refine (le_abs_self _).trans (abs_le_of_sq_le_sq ?_ (norm_nonneg _))
    rw [h]; exact le_add_of_nonneg_right (sq_nonneg _)
  · refine abs_le_of_sq_le_sq ?_ (norm_nonneg _)
    rw [h, Real.norm_eq_abs, sq_abs]; exact le_add_of_nonneg_left (sq_nonneg _)

/-- A reflection of the sphere which exchanges two given points. -/
private theorem exists_reflection (x y : Sph) :
    ∃ h : Sph ≃ₜ Sph, h x = y ∧ h y = x ∧ (∀ z, h (h z) = z) ∧
      ∀ z w, dist (h z) (h w) = dist z w := by
  let R := Submodule.reflection (ℝ ∙ (x.val - y.val))ᗮ
  have hR (z : Sph) : R z.val ∈ Metric.sphere (0 : Space) 1 := by
    rw [mem_sphere_zero_iff_norm, R.norm_map]
    exact mem_sphere_zero_iff_norm.1 z.property
  let f (z : Sph) : Sph := ⟨R z.val, hR z⟩
  have hf : Continuous f := (R.continuous.comp continuous_subtypeVal).subtype_mk _
  have hff (z) : f (f z) = z := Subtype.ext (Submodule.reflection_reflection _ _)
  have hxy : f x = y := Subtype.ext (Submodule.reflection_sub (by
    rw [mem_sphere_zero_iff_norm.1 x.property, mem_sphere_zero_iff_norm.1 y.property]))
  exact ⟨⟨⟨f, f, hff, hff⟩, hf, hf⟩, hxy, by rw [← hxy]; exact hff x, hff,
    fun z w ↦ R.dist_map z.val w.val⟩

public theorem exists_homeomorph (x y : Sph) : ∃ h : Sph ≃ₜ Sph, h x = y := by
  obtain ⟨h, h1, -⟩ := exists_reflection x y
  exact ⟨h, h1⟩

private theorem exists_eq_north {g : Sph → Sph} (hg : Continuous g)
    (hd : ∀ x, dist (g x) x ≤ 1 / 2) : ∃ x, g x = north := by
  classical
  have hsq {v : ℂ} (hv : v ∈ Metric.closedBall (0 : ℂ) (3 / 4)) : 0 ≤ 1 - ‖v‖ ^ 2 := by
    rw [mem_closedBall_zero_iff] at hv
    nlinarith [norm_nonneg v]
  let s (v : Metric.closedBall (0 : ℂ) (3 / 4)) : Sph := mk v.val √(1 - ‖v.val‖ ^ 2) (by
    rw [Real.sq_sqrt (hsq v.property)]; ring)
  have hs : Continuous s := by
    refine Continuous.subtype_mk ((WithLp.prod_continuous_toLp 2 ℂ ℝ).comp ?_) _
    fun_prop
  let H (v : ℂ) : ℂ := if h : v ∈ Metric.closedBall (0 : ℂ) (3 / 4) then (g (s ⟨v, h⟩)).val.fst
    else 0
  have hHv (v : Metric.closedBall (0 : ℂ) (3 / 4)) : H v = (g (s v)).val.fst :=
    dite_eq_left v.property
  have hH : ContinuousOn H (Metric.closedBall 0 (3 / 4)) := by
    rw [continuousOn_iff_continuous_domRestrict]
    have : (Metric.closedBall (0 : ℂ) (3 / 4)).domRestrict H = fun v ↦ (g (s v)).val.fst :=
      funext hHv
    rw [this]
    exact (WithLp.continuous_fst 2 ℂ ℝ).comp (continuous_subtypeVal.comp (hg.comp hs))
  obtain ⟨v, hv, h0⟩ := exists_zero (by norm_num) hH (fun v hv ↦ by
    rw [hHv ⟨v, hv⟩]
    exact ((dist_coords (g (s ⟨v, hv⟩)) (s ⟨v, hv⟩)).1.trans (hd _)).trans_lt (by norm_num))
  rw [hHv ⟨v, hv⟩] at h0
  refine ⟨s ⟨v, hv⟩, ext h0 ?_⟩
  have h1 := eq_one (g (s ⟨v, hv⟩))
  rw [h0, norm_zero] at h1
  have h2 := (dist_coords (g (s ⟨v, hv⟩)) (s ⟨v, hv⟩)).2.trans (hd _)
  have h3 : 0 ≤ (s ⟨v, hv⟩).val.snd := Real.sqrt_nonneg _
  have h4 := (abs_le.1 h2).1
  change (g (s ⟨v, hv⟩)).val.snd = 1
  have h5 : ((g (s ⟨v, hv⟩)).val.snd - 1) * ((g (s ⟨v, hv⟩)).val.snd + 1) = 0 := by linarith
  rcases mul_eq_zero.1 h5 with h6 | h6 <;> linarith

/-- A map of the sphere to itself which moves no point by more than `1/2` is surjective. -/
public theorem surjective_of_near {g : Sph → Sph} (hg : Continuous g)
    (hd : ∀ x, dist (g x) x ≤ 1 / 2) : Function.Surjective g := by
  intro y
  obtain ⟨h, h1, h2, h3, h4⟩ := exists_reflection y north
  obtain ⟨x, hx⟩ := exists_eq_north (g := fun x ↦ h (g (h x)))
    (h.continuous.comp (hg.comp h.continuous)) (fun x ↦ by
      have := hd (h x)
      rwa [← h4, h3] at this)
  exact ⟨h x, by rw [← h3 (g (h x)), hx, h2]⟩

end TopologyByExample.OpenProblems.Resolved.SphereSurjective
