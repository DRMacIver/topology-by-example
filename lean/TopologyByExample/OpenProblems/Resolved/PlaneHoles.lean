/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import Mathlib.Analysis.Complex.Basic
import TopologyByExample.OpenProblems.Resolved.CircleMaps
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic

/-!
# Plane sets with small holes are rigid

If every neighbourhood of every point of a plane set `X` contains the boundary of a diamond whose
centre is not in `X`, then no point of `X` is moved by a homotopy of the identity of `X`. A
homotopy which moves a point to another place would contract a small loop in the complement of the
centre.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.PlaneHoles

open unitInterval

/-- The sum norm on the plane. -/
@[expose] public def size (z : ℂ) : ℝ := |z.re| + |z.im|

private theorem size_mul (s : ℝ) (z : ℂ) : size (s * z) = |s| * size z := by
  unfold size
  rw [Complex.re_ofReal_mul, Complex.im_ofReal_mul, abs_mul, abs_mul, ← mul_add]

private theorem continuousAt_arg {z : Circle} (hz : z ≠ -1) :
    ContinuousAt (fun z : Circle ↦ Complex.arg z) z := by
  refine ContinuousAt.comp (g := Complex.arg) (Complex.continuousAt_arg ?_)
    continuous_subtypeVal.continuousAt
  rw [Complex.mem_slitPlane_iff_arg]
  refine ⟨fun h ↦ hz ?_, Circle.coe_ne_zero z⟩
  rw [← Circle.exp_arg z, h]
  exact Subtype.ext (by simp)

/-- The identity of the circle is not homotopic to a map which misses a point. -/
private theorem no_contraction (G : C(I × Circle, Circle)) (w : Circle)
    (h0 : ∀ z, G (0, z) ≠ -w) (h1 : ∀ z, G (1, z) = z) : False := by
  have hne (z : Circle) : G (0, z) * w⁻¹ ≠ -1 := fun h ↦ h0 z <| by
    rw [mul_inv_eq_iff_eq_mul] at h; rw [h, neg_one_mul]
  let f : C(Circle, ℝ) := ⟨fun z ↦ Complex.arg (G (0, z) * w⁻¹ : Circle) + Complex.arg w,
    (continuous_iff_continuousAt.2 fun z ↦ ContinuousAt.comp (f := fun z ↦ G (0, z) * w⁻¹)
      (continuousAt_arg (hne z)) (by fun_prop)).add continuous_const⟩
  let L := Circle.isCoveringMap_exp.liftHomotopy G f fun z ↦ by
    change _ = Circle.exp (_ + _)
    rw [Circle.exp_add, Circle.exp_arg, Circle.exp_arg, inv_mul_cancel_right]
  have hL (z : Circle) : Circle.exp (L (1, z)) = z := by
    have h := congrFun (Circle.isCoveringMap_exp.liftHomotopy_lifts G f fun z ↦ by
      change _ = Circle.exp (_ + _)
      rw [Circle.exp_add, Circle.exp_arg, Circle.exp_arg, inv_mul_cancel_right]) (1, z)
    exact h.trans (h1 z)
  have h2 := CircleMaps.sub_eq_sub (isPreconnected_univ (α := ℝ))
    (φ := fun θ ↦ L (1, Circle.exp θ)) (ψ := id) (by fun_prop) continuousOn_id
    (fun θ _ ↦ hL _) (mem_univ 0) (mem_univ (2 * Real.pi))
  have h3 : Circle.exp (2 * Real.pi) = Circle.exp 0 := by
    rw [Circle.exp_two_pi, Circle.exp_zero]
  simp only [h3, id] at h2
  linarith [Real.pi_pos]

/-- The direction of a nonzero number. -/
private noncomputable def dir (u : {u : ℂ // u ≠ 0}) : Circle :=
  ⟨u.val / ‖u.val‖, by
    have := norm_ne_zero_iff.2 u.property
    simp [Submonoid.unitSphere, this]⟩

private theorem continuous_dir : Continuous dir :=
  (continuous_subtypeVal.div (by fun_prop) fun u ↦ by
    simpa using u.property).subtype_mk _

private theorem dir_ne {u v : {u : ℂ // u ≠ 0}} (h : ‖u.val - v.val‖ < ‖v.val‖) :
    dir u ≠ -dir v := fun he ↦ by
  have h1 : u.val / ‖u.val‖ = -(v.val / ‖v.val‖) := congrArg Subtype.val he
  have hu : 0 < ‖u.val‖ := norm_pos_iff.2 u.property
  have hv : 0 < ‖v.val‖ := norm_pos_iff.2 v.property
  have h2 : u.val - v.val = -(((‖u.val‖ + ‖v.val‖ : ℝ) : ℂ) * (v.val / ‖v.val‖)) := by
    have h3 : u.val = ‖u.val‖ * (u.val / ‖u.val‖) := by
      rw [mul_div_cancel₀]; exact_mod_cast hu.ne'
    have h4 : v.val = ‖v.val‖ * (v.val / ‖v.val‖) := by
      rw [mul_div_cancel₀]; exact_mod_cast hv.ne'
    rw [h1] at h3
    push_cast
    linear_combination h3 - h4
  rw [h2, norm_neg, norm_mul, norm_div, Complex.norm_real, Complex.norm_real, norm_norm,
    div_self hv.ne', mul_one, Real.norm_eq_abs, abs_of_pos (by positivity)] at h
  linarith

/-- In a plane set with small holes near all points the identity is stable. -/
public theorem isStronglyHomotopicallyStableAt {X : Set ℂ}
    (hX : ∀ a ∈ X, ∀ ε > 0, ∃ c ∈ Metric.ball a ε, ∃ r > 0, c ∉ X ∧
      ∀ z, size (z - c) = r → z ∈ X ∧ z ∈ Metric.ball a ε) (a : X) :
    HoustonAndNadlerContinua.IsStronglyHomotopicallyStableAt (id : X → X) a := by
  refine ⟨continuous_id, fun H hH h0 t ↦ ?_⟩
  by_contra hne
  let p : X := H (a, t)
  have hd : 0 < dist p.val a.val := dist_pos.2 fun h ↦ hne (Subtype.ext h)
  have h1 : Continuous fun x : X ↦ (H (x, t)).val := by fun_prop
  obtain ⟨δ, hδ, hball⟩ := Metric.continuous_iff.1 h1 a (dist p.val a.val / 2) (half_pos hd)
  obtain ⟨c, hc, r, hr, hcX, hrX⟩ := hX a a.property (min δ (dist p.val a.val / 2))
    (lt_min hδ (half_pos hd))
  have hsz (z : Circle) : 0 < size z := by
    refine lt_of_le_of_ne (by unfold size; positivity) fun h ↦ Circle.coe_ne_zero z ?_
    have h2 := abs_nonneg (z : ℂ).re
    have h3 := abs_nonneg (z : ℂ).im
    unfold size at h
    exact Complex.ext (abs_eq_zero.1 (by linarith)) (abs_eq_zero.1 (by linarith))
  have hszc : Continuous fun z : Circle ↦ size z :=
    ((Complex.continuous_re.comp continuous_subtypeVal).abs).add
      ((Complex.continuous_im.comp continuous_subtypeVal).abs)
  -- the boundary of the hole
  let e (z : Circle) : ℂ := c + ((r / size z : ℝ) : ℂ) * z
  have he (z : Circle) : size (e z - c) = r := by
    have h2 : 0 < r / size z := div_pos hr (hsz z)
    simp only [e, add_sub_cancel_left]
    rw [size_mul, abs_of_pos h2, div_mul_cancel₀ _ (hsz z).ne']
  have hec : Continuous e := continuous_const.add
    ((Complex.continuous_ofReal.comp (continuous_const.div hszc fun z ↦ (hsz z).ne')).mul
      continuous_subtypeVal)
  let e' (z : Circle) : X := ⟨e z, (hrX _ (he z)).1⟩
  have hec' : Continuous e' := hec.subtype_mk _
  have hcne (x : X) : x.val - c ≠ 0 := fun h ↦ hcX (sub_eq_zero.1 h ▸ x.property)
  let Φ (x : X) : Circle := dir ⟨x.val - c, hcne x⟩
  have hΦ : Continuous Φ := continuous_dir.comp (by fun_prop)
  refine no_contraction ⟨fun q ↦ Φ (H (e' q.2, σ q.1 * t)), by fun_prop⟩ (Φ p) (fun z ↦ ?_)
    fun z ↦ ?_
  · change Φ (H (e' z, σ 0 * t)) ≠ _
    rw [symm_zero, one_mul]
    refine dir_ne ?_
    change ‖(H (e' z, t)).val - c - (p.val - c)‖ < ‖p.val - c‖
    rw [sub_sub_sub_cancel_right, ← dist_eq_norm, ← dist_eq_norm]
    have h3 := hball (e' z) (((hrX _ (he z)).2 : dist _ _ < _).trans_le (min_le_left _ _))
    have h4 : dist c a.val < _ := lt_of_lt_of_le hc (min_le_right _ _)
    have h5 := dist_triangle p.val c a.val
    change dist (H (e' z, t)).val p.val < _ at h3
    linarith
  · change Φ (H (e' z, σ 1 * t)) = z
    rw [symm_one, zero_mul, h0]
    refine Subtype.ext ?_
    have h2 : 0 < r / size z := div_pos hr (hsz z)
    change (e z - c) / ‖e z - c‖ = z
    simp only [e, add_sub_cancel_left]
    rw [norm_mul, Circle.norm_coe, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_pos h2]
    rw [mul_comm, mul_div_assoc, div_self (by exact_mod_cast h2.ne'), mul_one]

end TopologyByExample.OpenProblems.Resolved.PlaneHoles
