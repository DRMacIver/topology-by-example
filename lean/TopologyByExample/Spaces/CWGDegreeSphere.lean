/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGDegreeWedge
public import TopologyByExample.Spaces.CWGBundleBase
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.Analysis.Complex.Circle

/-!
# A degree-two map of the five-sphere

Reflect a fixed unit vector in the hyperplane perpendicular to the argument.
Both hemispheres have constant boundary value. After pinching along this boundary
one summand gives a map homotopic to the antipodal map and the other gives its
composite with the antipodal map. Complex rotation on three coordinates makes
both maps homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGDegree

open CWGBundle WedgeAt Set Metric
open scoped RealInnerProductSpace unitInterval

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

omit [InnerProductSpace ℝ E] in
theorem unit_norm (x : S E) : ‖x.val‖ = 1 := mem_sphere_zero_iff_norm.mp x.property

theorem unit_inner (x : S E) : ⟪x.val, x.val⟫ = 1 := by
  rw [real_inner_self_eq_norm_sq, unit_norm, one_pow]

omit [InnerProductSpace ℝ E] in
theorem unit_ne (x : S E) : x.val ≠ 0 := by
  intro h
  exact one_ne_zero ((unit_norm x).symm.trans (by rw [h, norm_zero]))

theorem unit_ne_neg (x : S E) : x ≠ -x := by
  intro h
  have hw : ⟪x.val, x.val⟫ = ⟪x.val, -x.val⟫ := congrArg (fun y ↦ ⟪x.val, y.val⟫) h
  rw [inner_neg_right, unit_inner] at hw
  norm_num at hw

/-- Stereographic projection contracts the punctured sphere onto any chosen point. -/
def punctured (p x : S E) (h : x ≠ p) :
    PointedContraction (⟨x, h⟩ : ({p}ᶜ : Set (S E))) :=
  chartContraction _ (((stereographic (unit_norm p)).toHomeomorphSourceTarget).trans
    (Homeomorph.Set.univ _))

private theorem radial {f g : C(S E, S E)} (h : I × S E → E) (hc : Continuous h)
    (hn : ∀ z, h z ≠ 0) (h₀ : ∀ x, h (0, x) = (f x).val) (h₁ : ∀ x, h (1, x) = (g x).val) :
    f.Homotopic g := by
  refine ⟨{
    toFun z := ⟨‖h z‖⁻¹ • h z, mem_sphere_zero_iff_norm.mpr (norm_smul_inv_norm (hn z))⟩
    continuous_toFun := ((hc.norm.inv₀ (fun z ↦ norm_ne_zero_iff.mpr (hn z))).smul hc).subtype_mk _
    map_zero_left x := Subtype.ext ?_
    map_one_left x := Subtype.ext ?_ }⟩
  · change ‖h (0, x)‖⁻¹ • h (0, x) = _
    rw [h₀, unit_norm, inv_one, one_smul]
  · change ‖h (1, x)‖⁻¹ • h (1, x) = _
    rw [h₁, unit_norm, inv_one, one_smul]

private def anti : C(S E, S E) := ⟨fun x ↦ -x, continuous_id.neg⟩

private theorem anti_id [FiniteDimensional ℝ E] (h : Module.finrank ℝ E = 6) :
    (anti (E := E)).Homotopic (ContinuousMap.id _) := by
  let e : E ≃L[ℝ] (Fin 3 → ℂ) :=
    .ofFinrankEq (by simp [h, Module.finrank_pi_fintype, Complex.finrank_real_complex])
  let u (t : I) := Complex.exp ((t : ℝ) * Real.pi * Complex.I)
  symm
  apply radial (fun z ↦ e.symm (u z.1 • e z.2.val))
  · unfold u
    fun_prop
  · intro z
    have hx : e z.2.val ≠ 0 := (map_ne_zero_iff _ e.injective).mpr (unit_ne _)
    exact (map_ne_zero_iff _ e.symm.injective).mpr (smul_ne_zero (Complex.exp_ne_zero _) hx)
  · intro x
    simp [u]
  · intro x
    simp [u, Complex.exp_pi_mul_I, anti]

private theorem acute {f g : C(S E, S E)}
    (ha : ∀ x, 0 ≤ ⟪(f x).val, (g x).val⟫) : f.Homotopic g := by
  apply radial (fun z ↦ (1 - (z.1 : ℝ)) • (f z.2).val + (z.1 : ℝ) • (g z.2).val)
  · fun_prop
  · rintro ⟨t, x⟩ he
    have h₁ := congrArg (fun y ↦ ⟪(f x).val, y⟫) he
    have h₂ := congrArg (fun y ↦ ⟪y, (g x).val⟫) he
    simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
      unit_inner, inner_zero_left, inner_zero_right] at h₁ h₂
    linarith [ha x]
  · intro x
    simp
  · intro x
    simp

/-- Orthogonal reflection with normal vector `u`, acting on the sphere. -/
def mirror (u : E) (x : S E) : S E :=
  ⟨(ℝ ∙ u)ᗮ.reflection x.val, mem_sphere_zero_iff_norm.mpr
    (((ℝ ∙ u)ᗮ.reflection.norm_map x.val).trans (unit_norm x))⟩

theorem mirror_val (u : E) (x : S E) :
    (mirror u x).val = x.val - (2 * (⟪u, x.val⟫ / ‖u‖ ^ 2)) • u := by
  change (ℝ ∙ u)ᗮ.reflection x.val = _
  rw [Submodule.reflection_orthogonal_apply, Submodule.reflection_singleton_apply, neg_sub,
    mul_smul, two_smul ℝ, two_smul ℕ]
  rfl

theorem continuous_mirror {T : Type} [TopologicalSpace T] {f : T → E} {g : T → S E}
    (hf : Continuous f) (hg : Continuous g) (hn : ∀ t, f t ≠ 0) :
    Continuous fun t ↦ mirror (f t) (g t) := by
  apply continuous_induced_rng.mpr
  change Continuous fun t ↦ (mirror (f t) (g t)).val
  simp only [mirror_val]
  have hv := continuous_subtypeVal.comp hg
  exact hv.sub ((continuous_const.mul ((hf.inner hv).div (hf.norm.pow 2)
    (fun t ↦ pow_ne_zero _ (norm_ne_zero_iff.mpr (hn t))))).smul hf)

variable (w : S E)

/-- As the normal vector runs over the sphere, reflect `w` in its perpendicular hyperplane. -/
def turn : C(S E, S E) :=
  ⟨fun x ↦ mirror x.val w, continuous_mirror continuous_subtypeVal continuous_const unit_ne⟩

theorem turn_val (x : S E) : (turn w x).val = w.val - (2 * ⟪x.val, w.val⟫) • x.val := by
  change (mirror x.val w).val = _
  rw [mirror_val, unit_norm, one_pow, div_one]

private theorem boundary (x : S E) (hx : ⟪x.val, w.val⟫ = 0) : turn w x = w := by
  apply Subtype.ext
  rw [turn_val, hx, mul_zero, zero_smul, sub_zero]

private def pinch : C(S E, WedgeAt (S E) (S E) w w) where
  toFun x := if 0 ≤ ⟪x.val, w.val⟫ then inl (turn w x) else inr (turn w x)
  continuous_toFun := by
    refine Continuous.if_le (continuous_inl.comp (turn w).continuous)
      (continuous_inr.comp (turn w).continuous) continuous_const
      (continuous_subtypeVal.inner continuous_const) fun x hx ↦ ?_
    rw [boundary w x hx.symm, inl_base, inr_base]

private theorem fold_pinch : (fold w).comp (pinch w) = turn w := by
  apply ContinuousMap.ext
  intro x
  change paste id id (if 0 ≤ ⟪x.val, w.val⟫ then inl (turn w x) else inr (turn w x)) = _
  split
  · exact paste_inl id id _
  · exact paste_inr id id rfl _

private theorem first_anti : ((first w).comp (pinch w)).Homotopic anti := by
  apply acute
  intro x
  change 0 ≤ ⟪(retractLeft (if 0 ≤ ⟪x.val, w.val⟫ then inl (turn w x)
    else inr (turn w x) : WedgeAt (S E) (S E) w w)).val, -x.val⟫
  rw [inner_neg_right, real_inner_comm]
  split
  · rename_i h
    rw [retractLeft_inl, turn_val, inner_sub_right, real_inner_smul_right, unit_inner]
    linarith
  · rw [retractLeft_inr]
    linarith

private theorem second_first :
    (second w).comp (pinch w) = ((first w).comp (pinch w)).comp anti := by
  have h (x : S E) : turn w (-x) = turn w x := by
    apply Subtype.ext
    simp [turn_val, inner_neg_left]
  apply ContinuousMap.ext
  intro x
  change retractRight (if 0 ≤ ⟪x.val, w.val⟫ then inl (turn w x) else inr (turn w x) :
    WedgeAt (S E) (S E) w w) =
      retractLeft (if 0 ≤ ⟪(-x).val, w.val⟫ then inl (turn w (-x)) else inr (turn w (-x)) :
        WedgeAt (S E) (S E) w w)
  rw [h, coe_neg_sphere, inner_neg_left]
  split <;> split <;> simp only [retractRight_inl, retractLeft_inr,
    retractRight_inr, retractLeft_inl]
  · exact (boundary w x (by linarith)).symm
  · linarith

/-- Reflection in the running hyperplane has degree two on the five-sphere. -/
theorem turn_degree [FiniteDimensional ℝ E] (h : Module.finrank ℝ E = 6)
    (z : SingularHomology ℤ (S E) 5) :
    singularHomologyMap ℤ (turn w) 5 z = (2 : ℤ) • z := by
  have h₁ := (first_anti w).trans (anti_id h)
  have h₂ : ((second w).comp (pinch w)).Homotopic (ContinuousMap.id _) := by
    rw [second_first]
    exact h₁.comp (anti_id h)
  have hu : IsOpen ({-w}ᶜ : Set (S E)) := isClosed_singleton.isOpen_compl
  have hw : w ∈ ({-w}ᶜ : Set (S E)) := unit_ne_neg w
  rw [← fold_pinch, ← push_comp, fold_sum hu hw (punctured (-w) w hw) 3, push_comp, push_comp,
    singularHomologyMap_congr_homotopic ℤ h₁, singularHomologyMap_congr_homotopic ℤ h₂,
    singularHomologyMap_id]
  change z + z = (2 : ℤ) • z
  abel

end TopologyByExample.CWGDegree
