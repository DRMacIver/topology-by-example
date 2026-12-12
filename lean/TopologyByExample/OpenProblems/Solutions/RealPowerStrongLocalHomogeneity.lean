/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn

/-!
# Real powers are strongly locally homogeneous

For every index type `ι`, the product `ι → ℝ` is strongly locally homogeneous.

Given a point `x` and an open set `W ∋ x`, choose a finite set `F` of coordinates and `r > 0`
such that the open cylinder `U` of points whose `F`-coordinates are within `r` of those of `x`
(in the sup norm) lies in `W`. For a vector `v` whose `F`-part has sup norm less than `r`, the
map `z ↦ z + ψ(z|_F) • v`, with `ψ` the tent function of radius `r` about `x|_F`, is a
homeomorphism: on the `F`-coordinates it is a Lipschitz perturbation of the identity with
constant less than `1`, hence a homeomorphism of `F → ℝ`, and the remaining coordinates are
recovered explicitly. It fixes every point outside `U` and sends `x` to `x + v`. Composing the
inverse of the map for `v = a - x` with the map for `v = b - x` sends `a` to `b`. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.RealPowerStrongLocalHomogeneity

open TopologyByExample

section Normed

variable {E : Type*} [NormedAddCommGroup E]

/-- The tent function `u ↦ max 0 (1 - ‖u - c‖ / r)`. -/
def tent (c : E) (r : ℝ) (u : E) : ℝ := max 0 (1 - ‖u - c‖ / r)

lemma continuous_tent (c : E) (r : ℝ) : Continuous (tent c r) := by
  unfold tent; fun_prop

lemma tent_self (c : E) (r : ℝ) : tent c r c = 1 := by simp [tent]

lemma tent_eq_zero (c : E) {r : ℝ} (hr : 0 < r) {u : E} (hu : r ≤ ‖u - c‖) :
    tent c r u = 0 :=
  max_eq_left (by linarith [(one_le_div hr).2 hu])

lemma abs_tent_sub_le (c : E) {r : ℝ} (hr : 0 < r) (u u' : E) :
    |tent c r u - tent c r u'| ≤ ‖u - u'‖ / r := by
  unfold tent
  rw [max_comm 0, max_comm 0]
  refine (abs_max_sub_max_le_abs _ _ (0 : ℝ)).trans ?_
  rw [show (1 - ‖u - c‖ / r) - (1 - ‖u' - c‖ / r) = (‖u' - c‖ - ‖u - c‖) / r by ring,
    abs_div, abs_of_pos hr]
  refine div_le_div_of_nonneg_right ?_ hr.le
  simpa [norm_sub_rev u u'] using abs_norm_sub_norm_le (u' - c) (u - c)

variable [NormedSpace ℝ E] [CompleteSpace E]

/-- The homeomorphism `u ↦ u + tent c r u • w` of a complete normed space, for `‖w‖ < r`. -/
def tentHomeomorph (c : E) {r : ℝ} (hr : 0 < r) (w : E) (hw : ‖w‖ < r) : E ≃ₜ E :=
  ApproximatesLinearOn.toHomeomorph (fun u ↦ u + tent c r u • w)
    (f' := ContinuousLinearEquiv.refl ℝ E) (c := (‖w‖ / r).toNNReal)
    (fun u _ u' _ ↦ by
      have : u + tent c r u • w - (u' + tent c r u' • w) -
          (ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E) (u - u') =
          (tent c r u - tent c r u') • w := by simp [sub_smul]; abel
      rw [this, norm_smul, Real.norm_eq_abs, Real.coe_toNNReal _ (by positivity)]
      calc |tent c r u - tent c r u'| * ‖w‖ ≤ ‖u - u'‖ / r * ‖w‖ := by
            gcongr; exact abs_tent_sub_le c hr u u'
        _ = ‖w‖ / r * ‖u - u'‖ := by ring)
    (by
      rcases subsingleton_or_nontrivial E with h | h
      · exact Or.inl h
      · refine Or.inr ?_
        have h1 : ‖((ContinuousLinearEquiv.refl ℝ E).symm : E →L[ℝ] E)‖₊ = 1 := by
          simp
        rw [h1, inv_one, Real.toNNReal_lt_one]
        exact (div_lt_one hr).2 hw)

lemma tentHomeomorph_apply (c : E) {r : ℝ} (hr : 0 < r) (w : E) (hw : ‖w‖ < r) (u : E) :
    tentHomeomorph c hr w hw u = u + tent c r u • w := rfl

end Normed

variable {ι : Type*}

/-- Restriction of a point of `ι → ℝ` to a finite set of coordinates. -/
def res (F : Finset ι) (z : ι → ℝ) : F → ℝ := fun k ↦ z k

lemma continuous_res (F : Finset ι) : Continuous (res F) :=
  continuous_pi fun k ↦ continuous_apply (k : ι)

/-- The homeomorphism `z ↦ z + tent c r (z|_F) • v` of `ι → ℝ`, for `‖v|_F‖ < r`. -/
def cylHomeomorph (F : Finset ι) (c : F → ℝ) {r : ℝ} (hr : 0 < r) (v : ι → ℝ)
    (hv : ‖res F v‖ < r) : (ι → ℝ) ≃ₜ (ι → ℝ) where
  toFun z := z + tent c r (res F z) • v
  invFun y := y - tent c r ((tentHomeomorph c hr (res F v) hv).symm (res F y)) • v
  left_inv z := by
    have : res F (z + tent c r (res F z) • v) = tentHomeomorph c hr (res F v) hv (res F z) := rfl
    simp only [this, Homeomorph.symm_apply_apply, add_sub_cancel_right]
  right_inv y := by
    set g := tentHomeomorph c hr (res F v) hv
    have h := g.apply_symm_apply (res F y)
    rw [tentHomeomorph_apply] at h
    have : res F (y - tent c r (g.symm (res F y)) • v) = g.symm (res F y) := by
      change res F y - tent c r (g.symm (res F y)) • res F v = _
      exact sub_eq_of_eq_add h.symm
    simp only [this, sub_add_cancel]
  continuous_toFun :=
    continuous_id.add (((continuous_tent _ _).comp (continuous_res F)).smul continuous_const)
  continuous_invFun := continuous_id.sub (((continuous_tent _ _).comp
    ((tentHomeomorph c hr (res F v) hv).symm.continuous.comp (continuous_res F))).smul
      continuous_const)

lemma cylHomeomorph_apply (F : Finset ι) (c : F → ℝ) {r : ℝ} (hr : 0 < r) (v : ι → ℝ)
    (hv : ‖res F v‖ < r) (z : ι → ℝ) :
    cylHomeomorph F c hr v hv z = z + tent c r (res F z) • v := rfl

/-- Every real power `ι → ℝ` is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneousSpace_pi_real (ι : Type*) :
    StronglyLocallyHomogeneousSpace (ι → ℝ) := by
  refine ⟨fun x W hW hxW ↦ ?_⟩
  obtain ⟨I, u, hu, hIW⟩ := isOpen_pi_iff.mp hW x hxW
  have hV : IsOpen (Set.univ.pi fun k : I ↦ u k) :=
    isOpen_set_pi Set.finite_univ fun k _ ↦ (hu k k.property).1
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hV (res I x) fun k _ ↦ (hu k k.property).2
  have hmem : ∀ a ∈ res I ⁻¹' Metric.ball (res I x) r, ‖res I (a - x)‖ < r := fun a ha ↦ by
    rw [Set.mem_preimage, Metric.mem_ball, dist_eq_norm] at ha; exact ha
  have hfix : ∀ v hv, ∀ z ∉ res I ⁻¹' Metric.ball (res I x) r,
      cylHomeomorph I (res I x) hr v hv z = z := fun v hv z hz ↦ by
    rw [cylHomeomorph_apply, tent_eq_zero _ hr (by simpa [dist_eq_norm] using hz), zero_smul,
      add_zero]
  have hx : ∀ v hv, cylHomeomorph I (res I x) hr v hv x = x + v := fun v hv ↦ by
    rw [cylHomeomorph_apply, tent_self, one_smul]
  refine ⟨res I ⁻¹' Metric.ball (res I x) r, Metric.isOpen_ball.preimage (continuous_res I),
    Metric.mem_ball_self hr, fun z hz ↦ hIW fun k hk ↦ hball hz ⟨k, hk⟩ trivial,
    fun a ha b hb ↦ ?_⟩
  refine ⟨(cylHomeomorph I (res I x) hr _ (hmem a ha)).symm.trans
    (cylHomeomorph I (res I x) hr _ (hmem b hb)), ?_, fun z hz ↦ ?_⟩
  · rw [Homeomorph.trans_apply, (Homeomorph.symm_apply_eq _).2 (by rw [hx]; abel), hx]; abel
  · rw [Homeomorph.trans_apply, (Homeomorph.symm_apply_eq _).2 (hfix _ _ z hz).symm, hfix _ _ z hz]

end TopologyByExample.OpenProblems.Solutions.RealPowerStrongLocalHomogeneity
