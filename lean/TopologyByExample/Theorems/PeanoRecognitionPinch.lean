/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.TietzeExtension

/-!
# Concentrating a map of the circle on an open set

Cut the circle at a point of the chosen open set. The resulting real argument
on the closed complement extends continuously across the circle. Dividing by
its exponential gives a map of degree one constant off the chosen open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PolishSpaces

/-- A proper closed subset of the circle admits a continuous real argument
which extends as a real-valued map over the whole circle. -/
private theorem extend_argument {K : Set Circle} (hk : IsClosed K)
    {p : Circle} (hp : p ∉ K) :
    ∃ g : C(Circle, ℝ), ∀ z ∈ K, Circle.exp (g z) = z := by
  let a : Circle := (-1 : Circle)⁻¹ * p
  let r (z : K) := z.val / a
  have hr : Continuous r := continuous_subtypeVal.div' continuous_const
  have hs (z : K) : (r z : ℂ) ∈ Complex.slitPlane := by
    refine Complex.mem_slitPlane_iff_arg.mpr ⟨fun h ↦ ?_, Circle.coe_ne_zero _⟩
    have he : r z = -1 := Circle.injective_arg (by
      simp only [Circle.coe_neg, Circle.coe_one, Complex.arg_neg_one]
      exact h)
    have hz : z.val = p := (div_eq_iff_eq_mul.mp he).trans (mul_inv_cancel_left _ _)
    exact hp (hz ▸ z.property)
  let b : C(K, ℝ) :=
    ⟨fun z ↦ Complex.arg (r z : ℂ) + Complex.arg (a : ℂ),
      (Complex.continuousOn_arg.comp_continuous (continuous_subtypeVal.comp hr) hs).add
        continuous_const⟩
  obtain ⟨g, hg⟩ := b.exists_restrict_eq hk
  refine ⟨g, fun z hz ↦ ?_⟩
  rw [show g z = b ⟨z, hz⟩ from DFunLike.congr_fun hg ⟨z, hz⟩]
  change Circle.exp (Complex.arg (r ⟨z, hz⟩ : ℂ) + Complex.arg (a : ℂ)) = z
  rw [Circle.exp_add, Circle.exp_arg, Circle.exp_arg]
  exact div_mul_cancel z a

/-- A map homotopic to the identity can be chosen to be one off any
given nonempty open subset of the circle. -/
theorem pinch (U : Set Circle) (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ f : C(Circle, Circle), ContinuousMap.Homotopic f (ContinuousMap.id Circle) ∧
      ∀ z ∉ U, f z = 1 := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨g, hg⟩ := extend_argument ho.isClosed_compl (p := p) (not_not.mpr hp)
  let f : C(Circle, Circle) :=
    ⟨fun z ↦ z / Circle.exp (g z), continuous_id.div' (Circle.exp.continuous.comp g.continuous)⟩
  refine ⟨f, ⟨{
    toFun := fun x ↦ x.2 / Circle.exp ((1 - x.1.val) * g x.2)
    continuous_toFun := continuous_snd.div' (Circle.exp.continuous.comp (by fun_prop))
    map_zero_left := fun z ↦ by simp [f]
    map_one_left := fun z ↦ by simp
  }⟩, fun z hz ↦ ?_⟩
  change z / Circle.exp (g z) = 1
  rw [hg z hz, div_self']

end TopologyByExample.PolishSpaces
