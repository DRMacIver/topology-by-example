/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Exponential
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Roots
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The fourth power of the lifted Weyl element is invisible to linear representations

Under a continuous homomorphism into a complex Banach algebra the two one-parameter
subgroups are exponential. Thus the image of `w(exp z)` extends to an entire function of
`z`. Its doubling relation on the real axis extends to `πi` and forces the fourth power of
`w(1)` to be represented by the identity. This gives the inclusion needed from the
representation kernel computation in Stroppel, *Kernels of linear representations of Lie
groups, locally compact groups, and pro-Lie groups*, Example 4.2, by an argument using
one complex variable.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open NormedSpace
open scoped Real

variable {G D : Type*} [Group G]
    [NormedRing D] [NormedAlgebra ℂ D] [CompleteSpace D]

/-- Each additive one-parameter subgroup sends zero to the identity. -/
theorem root_zero {f : ℝ → G} (h : ∀ s t, f (s + t) = f s * f t) : f 0 = 1 := by
  exact mul_left_cancel (a := f 0) (by simpa only [zero_add, mul_one] using (h 0 0).symm)

private theorem root_neg {f : ℝ → G} (h : ∀ s t, f (s + t) = f s * f t) (t : ℝ) :
    f (-t) = (f t)⁻¹ := by
  exact (inv_eq_of_mul_eq_one_right (by rw [← h, add_neg_cancel, root_zero h])).symm

variable [TopologicalSpace G]

omit [TopologicalSpace G] in
private theorem weyl_neg {x y : ℝ → G}
    (ha : ∀ s t, x (s + t) = x s * x t) (hb : ∀ s t, y (s + t) = y s * y t) :
    weyl x y (-1) = (weyl x y 1)⁻¹ := by
  simp only [weyl, inv_neg, inv_one, neg_neg, root_neg ha, root_neg hb,
    mul_inv_rev, inv_inv, mul_assoc]

private theorem complex_parameter (ρ : G →* D) (hc : Continuous ρ)
    {f : ℝ → G} (hf : Continuous f) (ha : ∀ s t, f (s + t) = f s * f t) :
    ∃ X : D, ∀ t : ℝ, ρ (f t) = exp ((t : ℂ) • X) := by
  let : NormedAlgebra ℝ D := NormedAlgebra.restrictScalars ℝ ℂ D
  exact one_parameter_exp (ρ ∘ f) (hc.comp hf) (by simp [root_zero ha])
    (fun s t => by simp [ha])

omit [CompleteSpace D] in
private theorem entire_eq {u v : ℂ → D} (hu : AnalyticOnNhd ℂ u univ)
    (hv : AnalyticOnNhd ℂ v univ) (he : ∀ t : ℝ, u t = v t) : u = v := by
  have ht : Tendsto Complex.ofReal (𝓝[≠] (0 : ℝ)) (𝓝[≠] (0 : ℂ)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · simpa using (Complex.continuous_ofReal.tendsto 0).mono_left
        (nhdsWithin_le_nhds (s := ({0} : Set ℝ)ᶜ))
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact Complex.ofReal_ne_zero.mpr ht
  exact hu.eq_of_frequently_eq hv (ht.frequently (Eventually.of_forall he).frequently)

/-- Every continuous representation into a complex Banach algebra kills the fourth power
of the lifted Weyl element. -/
theorem kills_weyl_fourth {x y : ℝ → G} (hcx : Continuous x) (hcy : Continuous y)
    (ha : ∀ s t, x (s + t) = x s * x t) (hb : ∀ s t, y (s + t) = y s * y t)
    (hmul : ∀ t : ℝ, 0 < t → weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2))
    (ρ : G →* D) (hc : Continuous ρ) : ρ (weyl x y 1 ^ 4) = 1 := by
  obtain ⟨X, hx⟩ := complex_parameter ρ hc hcx ha
  obtain ⟨Y, hy⟩ := complex_parameter ρ hc hcy hb
  let w : ℂ → D := fun t => exp (t • X) * exp (-(t⁻¹) • Y) * exp (t • X)
  have hw (t : ℝ) : w t = ρ (weyl x y t) := by
    simp only [w, weyl, map_mul, hx, hy, Complex.ofReal_neg, Complex.ofReal_inv]
  let W := w ∘ Complex.exp
  have hW (z : ℂ) : AnalyticAt ℂ W z := by
    have hu : AnalyticAt ℂ (fun z => exp (Complex.exp z • X)) z :=
      (exp_analytic _).comp (analyticAt_cexp.smul analyticAt_const)
    have hv : AnalyticAt ℂ (fun z => exp (-(Complex.exp z)⁻¹ • Y)) z :=
      (exp_analytic _).comp ((analyticAt_cexp.inv (Complex.exp_ne_zero z)).neg.smul
        analyticAt_const)
    exact (hu.mul hv).mul hu
  let a := weyl x y 1
  have he : (fun z => W z * ρ a⁻¹ * W z) = fun z => W (z + z) := by
    refine entire_eq (fun z _ => ((hW z).mul analyticAt_const).mul (hW z))
      (fun z _ => (hW _).comp (analyticAt_id.add analyticAt_id)) ?_
    intro t
    simp only [W, comp_apply, ← Complex.ofReal_add, ← Complex.ofReal_exp, hw,
      Real.exp_add, ← sq, ← map_mul]
    exact congrArg ρ (hmul _ (Real.exp_pos t))
  have hm : W (π * Complex.I) = ρ a⁻¹ := by
    change w (Complex.exp _) = _
    rw [Complex.exp_pi_mul_I, ← Complex.ofReal_one, ← Complex.ofReal_neg, hw, weyl_neg ha hb]
  have hp : W (π * Complex.I + π * Complex.I) = ρ a := by
    change w (Complex.exp _) = _
    rw [Complex.exp_add, Complex.exp_pi_mul_I, neg_mul_neg, one_mul, ← Complex.ofReal_one, hw]
  have hi : ρ (a⁻¹ * a⁻¹ * a⁻¹) = ρ a := by
    simpa only [hm, hp, map_mul] using congrFun he (π * Complex.I)
  have hd := congrArg (fun v => v * ρ (a * a * a)) hi
  change ρ (a ^ 4) = 1
  simpa only [← map_mul, mul_assoc, inv_mul_cancel_left, inv_mul_cancel, map_one,
    pow_succ, pow_zero, one_mul] using hd.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
