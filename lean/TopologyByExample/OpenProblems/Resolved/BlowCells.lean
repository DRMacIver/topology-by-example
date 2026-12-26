/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowCharts
public import TopologyByExample.Spaces.CWCircleBase

/-!
# Balls covering a projective space and a sphere

The lines of a complex coordinate space are normalised so that the last nonzero coordinate is
positive; this covers them by one ball in each even dimension. A sphere is covered by one ball
whose boundary is mapped to a prescribed point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

/-- The vectors with last nonzero coordinate at `i`, parametrised by a ball. -/
def hyper {n : ℕ} (i : Fin n) (v : Fin (2 * i.val) → ℝ) : E n := fun j ↦
  if h : j.val < i.val then (realCoordinates i.val).symm v ⟨j.val, h⟩
  else if j = i then ((Real.sqrt (1 - ‖v‖ ^ 2) : ℝ) : ℂ) else 0

variable {n : ℕ}

theorem hyper_self (i : Fin n) (v : Fin (2 * i.val) → ℝ) :
    hyper i v i = ((Real.sqrt (1 - ‖v‖ ^ 2) : ℝ) : ℂ) := by
  simp [hyper]

theorem hyper_lt (i : Fin n) (v : Fin (2 * i.val) → ℝ) (k : Fin i.val) :
    hyper i v ⟨k.val, k.isLt.trans i.isLt⟩ = (realCoordinates i.val).symm v k := by
  simp [hyper]

theorem hyper_gt {i j : Fin n} (h : i < j) (v : Fin (2 * i.val) → ℝ) : hyper i v j = 0 := by
  have h1 : ¬ j.val < i.val := not_lt.mpr h.le
  simp [hyper, h1, h.ne']

theorem hyper_self_ne (i : Fin n) {v : Fin (2 * i.val) → ℝ} (hv : ‖v‖ < 1) :
    hyper i v i ≠ 0 := by
  rw [hyper_self]
  refine Complex.ofReal_ne_zero.mpr (Real.sqrt_ne_zero'.mpr ?_)
  nlinarith [norm_nonneg v]

theorem hyper_ne (i : Fin n) {v : Fin (2 * i.val) → ℝ} (hv : ‖v‖ ≤ 1) : hyper i v ≠ 0 := by
  rcases hv.lt_or_eq with h | h
  · exact fun e ↦ hyper_self_ne i h (congrFun e i)
  · intro e
    have h1 : (realCoordinates i.val).symm v = 0 := by
      funext k
      rw [← hyper_lt, e]
      rfl
    have h2 : v = 0 := (realCoordinates i.val).symm.map_eq_zero_iff.mp h1
    rw [h2, norm_zero] at h
    exact zero_ne_one h

theorem continuous_hyper (i : Fin n) : Continuous (hyper i) := by
  refine continuous_pi fun j ↦ ?_
  unfold hyper
  split_ifs with h h'
  · exact (continuous_apply _).comp (realCoordinates i.val).symm.continuous
  · exact Complex.continuous_ofReal.comp
      (Real.continuous_sqrt.comp (continuous_const.sub (continuous_norm.pow 2)))
  · exact continuous_const

theorem hyper_index {i j : Fin n} {v : Fin (2 * i.val) → ℝ} {w : Fin (2 * j.val) → ℝ}
    (hv : ‖v‖ < 1) (hw : ‖w‖ < 1) {c : ℂ} (h : c • hyper j w = hyper i v) : i = j := by
  have h1 : c * hyper j w i = hyper i v i := congrFun h i
  have h2 : c * hyper j w j = hyper i v j := congrFun h j
  have hc : c * hyper j w i ≠ 0 := h1 ▸ hyper_self_ne i hv
  refine le_antisymm (not_lt.mp fun l ↦ ?_) (not_lt.mp fun l ↦ ?_)
  · exact right_ne_zero_of_mul hc (hyper_gt l w)
  · exact mul_ne_zero (left_ne_zero_of_mul hc) (hyper_self_ne j hw) (h2.trans (hyper_gt l v))

theorem hyper_low {i j : Fin n} {v : Fin (2 * i.val) → ℝ} {w : Fin (2 * j.val) → ℝ}
    (hv : ‖v‖ = 1) (hw : ‖w‖ < 1) {c : ℂ} (h : c • hyper j w = hyper i v) : j < i := by
  have h2 : c * hyper j w j = hyper i v j := congrFun h j
  have hc : c ≠ 0 := by
    rintro rfl
    exact hyper_ne i hv.le (by rw [← h, zero_smul])
  have h3 : hyper i v j ≠ 0 := h2 ▸ mul_ne_zero hc (hyper_self_ne j hw)
  refine lt_of_le_of_ne (not_lt.mp fun l ↦ h3 (hyper_gt l v)) ?_
  rintro rfl
  refine h3 ?_
  rw [hyper_self, hv]
  simp

theorem hyper_injective (i : Fin n) {v w : Fin (2 * i.val) → ℝ}
    (hv : ‖v‖ < 1) (hw : ‖w‖ < 1) {c : ℂ} (h : c • hyper i w = hyper i v) : v = w := by
  have h1 : c * hyper i w i = hyper i v i := congrFun h i
  rw [hyper_self, hyper_self] at h1
  have pv : 0 < 1 - ‖v‖ ^ 2 := by nlinarith [norm_nonneg v]
  have pw : 0 < 1 - ‖w‖ ^ 2 := by nlinarith [norm_nonneg w]
  have qv := Real.sqrt_pos.mpr pv
  have qw := Real.sqrt_pos.mpr pw
  obtain ⟨r, hr, rfl⟩ : ∃ r : ℝ, 0 < r ∧ c = (r : ℂ) := by
    refine ⟨Real.sqrt (1 - ‖v‖ ^ 2) / Real.sqrt (1 - ‖w‖ ^ 2), div_pos qv qw, ?_⟩
    rw [Complex.ofReal_div, eq_div_iff (Complex.ofReal_ne_zero.mpr qw.ne')]
    exact h1
  have h2 : r * Real.sqrt (1 - ‖w‖ ^ 2) = Real.sqrt (1 - ‖v‖ ^ 2) := by exact_mod_cast h1
  have h3 : r • w = v := by
    refine (realCoordinates i.val).symm.injective ?_
    rw [map_smul]
    funext k
    rw [← hyper_lt, ← h, Pi.smul_apply, Pi.smul_apply, hyper_lt]
    rfl
  have h4 : ‖v‖ = r * ‖w‖ := by rw [← h3, norm_smul, Real.norm_of_nonneg hr.le]
  have h5 := congrArg (· ^ 2) h2
  simp only [mul_pow, Real.sq_sqrt pv.le, Real.sq_sqrt pw.le] at h5
  have h6 : r = 1 := by
    rw [h4] at h5
    nlinarith
  rw [← h3, h6, one_smul]

theorem exists_hyper {z : E n} (hz : z ≠ 0) :
    ∃ (i : Fin n) (v : Fin (2 * i.val) → ℝ), ‖v‖ < 1 ∧ ∃ c : ℂ, c • hyper i v = z := by
  classical
  have hs : (Finset.univ.filter fun j ↦ z j ≠ 0).Nonempty := by
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hz
    exact ⟨j, by simpa using hj⟩
  let i := (Finset.univ.filter fun j ↦ z j ≠ 0).max' hs
  have hi : z i ≠ 0 := (Finset.mem_filter.mp (Finset.max'_mem _ hs)).2
  have hm (j : Fin n) (h : i < j) : z j = 0 := by
    by_contra h'
    exact absurd (Finset.le_max' _ j (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h'⟩))
      (not_le.mpr h)
  let a : Fin (2 * i.val) → ℝ :=
    realCoordinates i.val fun k ↦ z ⟨k.val, k.isLt.trans i.isLt⟩ / z i
  let t := Real.sqrt (1 + ‖a‖ ^ 2)
  have ht : 0 < t := Real.sqrt_pos.mpr (by positivity)
  have ht2 : t ^ 2 = 1 + ‖a‖ ^ 2 := Real.sq_sqrt (by positivity)
  have hn : ‖t⁻¹ • a‖ = ‖a‖ / t := by
    rw [norm_smul, norm_inv, Real.norm_of_nonneg ht.le, inv_mul_eq_div]
  have hq : 1 - ‖t⁻¹ • a‖ ^ 2 = (t⁻¹) ^ 2 := by
    rw [hn, div_pow, ht2, inv_pow, ht2]
    field_simp
    ring
  have hl : ‖t⁻¹ • a‖ < 1 := by
    have : 0 < (t⁻¹) ^ 2 := by positivity
    nlinarith [norm_nonneg (t⁻¹ • a)]
  have ht' : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ht.ne'
  refine ⟨i, t⁻¹ • a, hl, z i * t, ?_⟩
  funext j
  rw [Pi.smul_apply, smul_eq_mul]
  rcases lt_trichotomy j i with h | h | h
  · have := hyper_lt i (t⁻¹ • a) ⟨j.val, h⟩
    rw [this, map_smul, Pi.smul_apply, ContinuousLinearEquiv.symm_apply_apply,
      Complex.real_smul, Complex.ofReal_inv]
    field_simp
  · rw [h, hyper_self, hq, Real.sqrt_sq (by positivity), Complex.ofReal_inv]
    field_simp
  · rw [hyper_gt h, mul_zero, hm j h]

/-- The spheres of two norms agree. -/
def sphereHomeo {V W : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
    [NormedSpace ℝ W] (e : V ≃L[ℝ] W) : sphere (0 : V) 1 ≃ₜ sphere (0 : W) 1 := by
  have ne {V W : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
      [NormedSpace ℝ W] (e : V ≃L[ℝ] W) (u : sphere (0 : V) 1) : ‖e u.val‖ ≠ 0 := by
    intro h
    have h1 := e.map_eq_zero_iff.mp (norm_eq_zero.mp h)
    have h2 := mem_sphere_zero_iff_norm.mp u.property
    rw [h1, norm_zero] at h2
    exact zero_ne_one h2
  let f {V W : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
      [NormedSpace ℝ W] (e : V ≃L[ℝ] W) (u : sphere (0 : V) 1) : sphere (0 : W) 1 :=
    ⟨‖e u.val‖⁻¹ • e u.val, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (ne e u)])⟩
  have cont {V W : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
      [NormedSpace ℝ W] (e : V ≃L[ℝ] W) : Continuous (f e) := by
    have h := e.continuous.comp (continuous_subtypeVal (p := fun x ↦ x ∈ sphere (0 : V) 1))
    exact ((h.norm.inv₀ (ne e)).smul h).subtype_mk _
  have inv {V W : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
      [NormedSpace ℝ W] (e : V ≃L[ℝ] W) (u : sphere (0 : V) 1) : f e.symm (f e u) = u := by
    apply Subtype.ext
    have h2 := mem_sphere_zero_iff_norm.mp u.property
    have h3 := ne e u
    change ‖e.symm (‖e u.val‖⁻¹ • e u.val)‖⁻¹ • e.symm (‖e u.val‖⁻¹ • e u.val) = u.val
    rw [map_smul, e.symm_apply_apply, norm_smul, h2, norm_inv, norm_norm, mul_one, inv_inv,
      smul_smul, mul_inv_cancel₀ h3, one_smul]
  exact
    { toFun := f e
      invFun := f e.symm
      left_inv := inv e
      right_inv := inv e.symm
      continuous_toFun := cont e
      continuous_invFun := cont e.symm }

theorem sphereHomeo_apply {V W : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup W] [NormedSpace ℝ W] (e : V ≃L[ℝ] W) (u : sphere (0 : V) 1) :
    (sphereHomeo e u).val = ‖e u.val‖⁻¹ • e u.val := rfl

/-- A sphere is a ball with its boundary collapsed to a prescribed point. -/
theorem exists_collapse (m : ℕ) (s : sphere (0 : E (m + 1)) 1) :
    ∃ c : (Fin (2 * m + 1) → ℝ) → sphere (0 : E (m + 1)) 1,
      ContinuousOn c (closedBall 0 1) ∧ InjOn c (ball 0 1) ∧ (∀ v ∈ ball 0 1, c v ≠ s) ∧
      (∀ v ∈ sphere 0 1, c v = s) ∧ ∀ u, u ≠ s → ∃ v ∈ ball 0 1, c v = u := by
  let W := EuclideanSpace ℝ (Fin (2 * m + 1 + 1))
  let p : EuclSphere (2 * m + 1) := CWManifolds.euclSphereSouthPole (2 * m + 1)
  let e₀ : E (m + 1) ≃L[ℝ] W :=
    (realCoordinates (m + 1)).trans (EuclideanSpace.equiv (Fin (2 * m + 1 + 1)) ℝ).symm
  have hs : e₀ s.val ≠ 0 := by
    intro h
    have h1 := e₀.map_eq_zero_iff.mp h
    have h2 := mem_sphere_zero_iff_norm.mp s.property
    rw [h1, norm_zero] at h2
    exact zero_ne_one h2
  have hp : p.val ≠ 0 := by
    intro h
    have h2 := mem_sphere_zero_iff_norm.mp p.property
    rw [h, norm_zero] at h2
    exact zero_ne_one h2
  obtain ⟨g, hg⟩ := SeparatingDual.exists_continuousLinearEquiv_apply_eq (R := ℝ) hs hp
  let h : sphere (0 : E (m + 1)) 1 ≃ₜ EuclSphere (2 * m + 1) := sphereHomeo (e₀.trans g)
  have hh : h s = p := by
    apply Subtype.ext
    refine (sphereHomeo_apply (e₀.trans g) s).trans ?_
    rw [ContinuousLinearEquiv.trans_apply, hg, mem_sphere_zero_iff_norm.mp p.property, inv_one,
      one_smul]
  have hh' : h.symm p = s := by rw [← hh, h.symm_apply_apply]
  let q := CWManifolds.euclSphereCellPartialEquiv (2 * m + 1)
  refine ⟨fun v ↦ h.symm (CWManifolds.euclSphereCellMap (2 * m + 1) v), ?_, ?_, ?_, ?_, ?_⟩
  · exact h.symm.continuous.comp_continuousOn (CWManifolds.continuousOn_euclSphereCellMap _)
  · exact h.symm.injective.injOn.comp q.injOn (mapsTo_univ _ _)
  · intro v hv e
    have h1 : CWManifolds.euclSphereCellMap (2 * m + 1) v = p := by
      rw [← hh, ← e, h.apply_symm_apply]
    exact q.map_source hv h1
  · intro v hv
    dsimp only
    rw [CWManifolds.euclSphereCellMap_eq_southPole_of_mem_sphere hv]
    exact hh'
  · intro u hu
    have h1 : h u ∈ q.target := fun e ↦ hu (h.injective (e.trans hh.symm))
    refine ⟨q.symm (h u), q.map_target h1, ?_⟩
    have h2 : CWManifolds.euclSphereCellMap (2 * m + 1) (q.symm (h u)) = h u := q.right_inv h1
    dsimp only
    rw [h2, h.symm_apply_apply]

end TopologyByExample.OpenProblems.Resolved.BlowUp
