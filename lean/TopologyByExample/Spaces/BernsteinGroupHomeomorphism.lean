/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupSeries
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn
public import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic.Linarith

/-!
# Analytic homeomorphisms by perturbing the identity

A Lipschitz bound below one ensures invertibility by contraction
and rules out a zero derivative. Hence the inverse is analytic too.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open scoped NNReal

namespace Bound

variable {c : ℝ} {f : ℝ → ℝ}

theorem lip_half (h : Bound c f) (hc : c ≤ 1 / 2) :
    LipschitzWith (1 / 2 : ℝ≥0) f := by
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  rw [Real.dist_eq, Real.dist_eq, NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat]
  exact (h.mono hc).lip x y

/-- A small perturbation of the identity gives a homeomorphism of the line. -/
theorem homeo (h : Bound c f) (hc : c ≤ 1 / 2) :
    ∃ g : ℝ ≃ₜ ℝ, ∀ x, g x = x + f x := by
  let I := ContinuousLinearEquiv.refl ℝ ℝ
  have ha : ApproximatesLinearOn (fun x ↦ x + f x) (I : ℝ →L[ℝ] ℝ) univ (1 / 2) := by
    intro x _ y _
    change ‖x + f x - (y + f y) - (x - y)‖ ≤ _ * ‖x - y‖
    rw [add_sub_add_comm, add_sub_cancel_left, Real.norm_eq_abs, Real.norm_eq_abs,
      NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat]
    exact (h.mono hc).lip x y
  have hh : (1 / 2 : ℝ≥0) < ‖(I.symm : ℝ →L[ℝ] ℝ)‖₊⁻¹ := by
    change (1 / 2 : ℝ≥0) < ‖ContinuousLinearMap.id ℝ ℝ‖₊⁻¹
    rw [ContinuousLinearMap.nnNorm_id, inv_one]
    norm_num
  exact ⟨ha.toHomeomorph _ (Or.inr hh), fun _ ↦ rfl⟩

theorem inverse {g : ℝ ≃ₜ ℝ} (h : Bound c f) (hc : c ≤ 1 / 2)
    (hg : ∀ x, g x = x + f x) :
    AnalyticOnNhd ℝ g univ ∧ AnalyticOnNhd ℝ g.symm univ := by
  have he : (g : ℝ → ℝ) = id + f := funext hg
  have ha : AnalyticOnNhd ℝ g univ := he.symm ▸ analyticOnNhd_id.add h.analytic
  refine ⟨ha, fun y _ ↦ ?_⟩
  let x := g.symm y
  have hd := (h.analytic x (mem_univ x)).differentiableAt.hasDerivAt
  have hn : 1 + deriv f x ≠ 0 := by
    have hm := hd.le_of_lipschitz (h.lip_half hc)
    rw [Real.norm_eq_abs, NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat] at hm
    linarith [(_root_.abs_le.mp hm).1]
  have hder : HasDerivAt g (1 + deriv f x) x := he.symm ▸ (hasDerivAt_id x).add hd
  exact g.toOpenPartialHomeomorph.analyticAt_symm (mem_univ y)
    (ha x (mem_univ x)) (hder.hasFDerivAt_equiv hn).fderiv

end Bound

end TopologyByExample.BernsteinGroup
