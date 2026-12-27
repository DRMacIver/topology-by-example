/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Injective maps on circles in the plane

An injective continuous map from a circle to a circle is surjective. If an injective continuous map
sends a circle into the union of two closed sets which have at most one common point in the image,
then it sends the circle into one of these sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Metric Complex

namespace TopologyByExample.OpenProblems.Resolved.CircleChains

/-- A real function on a circle has the same value at two opposite points. -/
private theorem exists_opposite {c : ℂ} {r : ℝ} (hr : 0 < r) {g : ℂ → ℝ}
    (hg : ContinuousOn g (sphere c r)) :
    ∃ z ∈ sphere c r, ∃ w ∈ sphere c r, z ≠ w ∧ g z = g w := by
  let e (θ : ℝ) : ℂ := exp (θ * I)
  have he : Continuous e := by fun_prop
  have h1 (θ : ℝ) : ‖e θ‖ = 1 := norm_exp_ofReal_mul_I θ
  have h2 (θ : ℝ) : c + r * e θ ∈ sphere c r := by
    simp [h1, abs_of_pos hr]
  have h3 (θ : ℝ) : c - r * e θ ∈ sphere c r := by
    simp [h1, abs_of_pos hr]
  have hD : Continuous fun θ ↦ g (c + r * e θ) - g (c - r * e θ) :=
    (hg.comp_continuous (by fun_prop) h2).sub (hg.comp_continuous (by fun_prop) h3)
  have hpi : e Real.pi = -1 := exp_pi_mul_I
  have h0 : e 0 = 1 := by simp [e]
  have hneg : g (c + r * e Real.pi) - g (c - r * e Real.pi) =
      -(g (c + r * e 0) - g (c - r * e 0)) := by
    rw [hpi, h0]
    simp only [mul_neg, mul_one, sub_neg_eq_add, ← sub_eq_add_neg, neg_sub]
  obtain ⟨θ, hθ⟩ : (0 : ℝ) ∈ range fun θ ↦ g (c + r * e θ) - g (c - r * e θ) := by
    rcases le_total 0 (g (c + r * e 0) - g (c - r * e 0)) with h | h
    · exact mem_range_of_exists_le_of_exists_ge hD ⟨Real.pi, by rw [hneg]; linarith⟩ ⟨0, h⟩
    · exact mem_range_of_exists_le_of_exists_ge hD ⟨0, h⟩ ⟨Real.pi, by rw [hneg]; linarith⟩
  refine ⟨_, h2 θ, _, h3 θ, fun h ↦ ?_, sub_eq_zero.1 hθ⟩
  have h4 : (r : ℂ) * e θ = 0 := by linear_combination h / 2
  have h5 : e θ ≠ 0 := exp_ne_zero _
  rcases mul_eq_zero.1 h4 with h6 | h6
  · exact hr.ne' (ofReal_eq_zero.1 h6)
  · exact h5 h6

/-- An injective continuous map between circles is surjective. -/
theorem image_sphere_eq {c c' : ℂ} {r r' : ℝ} (hr : 0 < r) (hr' : 0 < r') {f : ℂ → ℂ}
    (hf : ContinuousOn f (sphere c r)) (hfi : InjOn f (sphere c r))
    (hfS : MapsTo f (sphere c r) (sphere c' r')) : f '' sphere c r = sphere c' r' := by
  refine hfS.image_subset.antisymm fun b hb ↦ ?_
  by_contra hb'
  have hb0 : ‖b - c'‖ = r' := by simpa [dist_eq_norm] using hb
  have hbc : b - c' ≠ 0 := norm_pos_iff.1 (hb0 ▸ hr')
  let w (z : ℂ) : ℂ := -((f z - c') / (b - c'))
  have hw1 {z : ℂ} (hz : z ∈ sphere c r) : ‖w z‖ = 1 := by
    have h1 : ‖f z - c'‖ = r' := by simpa [dist_eq_norm] using hfS hz
    rw [norm_neg, norm_div, h1, hb0, div_self hr'.ne']
  have hslit {z : ℂ} (hz : z ∈ sphere c r) : w z ∈ slitPlane := by
    rw [mem_slitPlane_iff]
    by_contra! h
    have h1 : w z = ((w z).re : ℂ) := Complex.ext rfl (by simp [h.2])
    have h2 := hw1 hz
    rw [h1, norm_real, Real.norm_eq_abs, abs_of_nonpos h.1] at h2
    have h3 : w z = -1 := by
      rw [h1, show (w z).re = -1 by linarith]
      simp
    have h4 : (f z - c') / (b - c') = 1 := by
      simpa [w] using h3
    rw [div_eq_one_iff_eq hbc] at h4
    exact hb' ⟨z, hz, sub_left_inj.1 h4⟩
  have hg : ContinuousOn (fun z ↦ arg (w z)) (sphere c r) := fun z hz ↦
    (continuousAt_arg (hslit hz)).comp_continuousWithinAt
      (((hf z hz).sub continuousWithinAt_const).div_const _).neg
  obtain ⟨z, hz, z', hz', hne, h1⟩ := exists_opposite hr hg
  refine hne (hfi hz hz' ?_)
  have h2 : w z = w z' := Complex.ext_norm_arg ((hw1 hz).trans (hw1 hz').symm) h1
  have h3 := neg_injective h2
  rw [div_left_inj₀ hbc] at h3
  exact sub_left_inj.1 h3

private theorem isPreconnected_sphere_diff {c a : ℂ} {r : ℝ} (hr : 0 < r) (ha : a ∈ sphere c r) :
    IsPreconnected (sphere c r \ {a}) := by
  have ha0 : ‖a - c‖ = r := by simpa [dist_eq_norm] using ha
  have hac : a - c ≠ 0 := norm_pos_iff.1 (ha0 ▸ hr)
  have h : sphere c r \ {a} =
      (fun θ : ℝ ↦ c - (a - c) * exp (θ * I)) '' Ioo (-Real.pi) Real.pi := by
    ext z
    constructor
    · rintro ⟨hz, hza⟩
      have hz0 : ‖z - c‖ = r := by simpa [dist_eq_norm] using hz
      let w : ℂ := -((z - c) / (a - c))
      have hw : ‖w‖ = 1 := by rw [norm_neg, norm_div, hz0, ha0, div_self hr.ne']
      have hw' : exp (arg w * I) = w := by
        have := norm_mul_exp_arg_mul_I w
        rwa [hw, ofReal_one, one_mul] at this
      refine ⟨arg w, ⟨neg_pi_lt_arg w, (arg_le_pi w).lt_of_ne fun h1 ↦ hza ?_⟩, ?_⟩
      · rw [h1, exp_pi_mul_I] at hw'
        have h2 : (z - c) / (a - c) = 1 := neg_injective hw'.symm
        rw [div_eq_one_iff_eq hac] at h2
        exact sub_left_inj.1 h2
      · change c - (a - c) * exp (arg w * I) = z
        rw [hw']
        simp only [w]
        field_simp
        ring
    · rintro ⟨θ, hθ, rfl⟩
      refine ⟨by simp [ha0, norm_exp_ofReal_mul_I], fun h1 ↦ ?_⟩
      have h2 : exp (θ * I) = -1 := by
        have h1 : c - (a - c) * exp (θ * I) = a := h1
        refine mul_left_cancel₀ hac ?_
        linear_combination -h1
      have h3 : arg (exp (θ * I)) = θ := arg_exp_mul_I θ |>.trans
        ((toIocMod_eq_self Real.two_pi_pos).2 ⟨hθ.1, by linarith [hθ.2]⟩)
      rw [h2, arg_neg_one] at h3
      exact hθ.2.ne h3.symm
  rw [h]
  exact isPreconnected_Ioo.image _ (by fun_prop)

/-- A circle is not disconnected by a point. -/
theorem mapsTo_or_mapsTo {c : ℂ} {r : ℝ} (hr : 0 < r) {f : ℂ → ℂ}
    (hf : ContinuousOn f (sphere c r)) (hfi : InjOn f (sphere c r)) {A B : Set ℂ}
    (hA : IsClosed A) (hB : IsClosed B) (h : MapsTo f (sphere c r) (A ∪ B)) {p : ℂ}
    (hpA : p ∈ A) (hpB : p ∈ B) (hp : ∀ z ∈ sphere c r, f z ∈ A → f z ∈ B → f z = p) :
    MapsTo f (sphere c r) A ∨ MapsTo f (sphere c r) B := by
  obtain ⟨T, hTS, hT, hTp, hST⟩ : ∃ T ⊆ sphere c r, IsPreconnected T ∧ (∀ z ∈ T, f z ≠ p) ∧
      ∀ z ∈ sphere c r, z ∉ T → f z = p := by
    by_cases ha : ∃ a ∈ sphere c r, f a = p
    · obtain ⟨a, ha, hap⟩ := ha
      exact ⟨sphere c r \ {a}, sdiff_subset, isPreconnected_sphere_diff hr ha, fun z hz hzp ↦
        hz.2 (hfi hz.1 ha (hzp.trans hap.symm)), fun z hz hz' ↦ by
          rw [show z = a from by_contra fun h ↦ hz' ⟨hz, h⟩, hap]⟩
    · push Not at ha
      exact ⟨sphere c r, Subset.rfl, isPreconnected_sphere (by simp) c r, ha,
        fun z hz hz' ↦ absurd hz hz'⟩
  by_cases h1 : ∃ z ∈ T, f z ∉ A
  · obtain ⟨z₁, hz₁, hz₁A⟩ := h1
    refine .inr fun z hz ↦ ?_
    by_cases hzT : z ∈ T
    swap
    · rwa [hST z hz hzT]
    by_contra hzB
    have hzA : f z ∈ A := (h hz).resolve_right hzB
    have hz₁B : f z₁ ∈ B := (h (hTS hz₁)).resolve_left hz₁A
    let D (z : ℂ) : ℝ := infDist (f z) A - infDist (f z) B
    have hD : ContinuousOn D T :=
      ((continuous_infDist_pt A).comp_continuousOn (hf.mono hTS)).sub
        ((continuous_infDist_pt B).comp_continuousOn (hf.mono hTS))
    have h2 : D z ≤ 0 := by
      simp only [D, infDist_zero_of_mem hzA, zero_sub, neg_nonpos]
      exact infDist_nonneg
    have h3 : 0 ≤ D z₁ := by
      simp only [D, infDist_zero_of_mem hz₁B, sub_zero]
      exact infDist_nonneg
    obtain ⟨w, hw, hw0⟩ := hT.intermediate_value hzT hz₁ hD ⟨h2, h3⟩
    have h4 : infDist (f w) A = infDist (f w) B := sub_eq_zero.1 hw0
    have h5 : f w ∈ A ∧ f w ∈ B := by
      rcases h (hTS hw) with h5 | h5
      · rw [infDist_zero_of_mem h5] at h4
        exact ⟨h5, (hB.mem_iff_infDist_zero ⟨p, hpB⟩).2 h4.symm⟩
      · rw [infDist_zero_of_mem h5] at h4
        exact ⟨(hA.mem_iff_infDist_zero ⟨p, hpA⟩).2 h4, h5⟩
    exact hTp w hw (hp w (hTS hw) h5.1 h5.2)
  · push Not at h1
    refine .inl fun z hz ↦ ?_
    by_cases hzT : z ∈ T
    · exact h1 z hzT
    · rwa [hST z hz hzT]

end TopologyByExample.OpenProblems.Resolved.CircleChains

end
