/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Homotopy.Lifting
import TopologyByExample.Theorems.ContinuousLogarithms

/-!
# Lifting a circle-valued multiplicative defect

The defect of a based circle-valued map on a compact connected group
is one on each axis. The logarithm theorem for products thus supplies
a continuous logarithm, unique after fixing its value at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Function Topology

namespace TopologyByExample.CompactGroup

variable {G : Type} [TopologicalSpace G] [Group G] [CompactSpace G] [ConnectedSpace G]

private theorem log_of_axes (d : C(G × G, Circle))
    (hl : ∀ g, d (1, g) = 1) (hr : ∀ g, d (g, 1) = 1) :
    ∃ D : C(G × G, ℝ), (∀ g, D (1, g) = 0) ∧ ∀ g h, Circle.exp (D (g, h)) = d (g, h) := by
  obtain ⟨u, hu, he⟩ := HasContinuousLog.product (f := fun z ↦ (d z : ℂ))
    d.continuous.subtypeVal (fun z ↦ (d z).coe_ne_zero) 1 1
    ⟨fun _ ↦ 0, continuous_const, by simp [hl]⟩
    ⟨fun _ ↦ 0, continuous_const, by simp [hr]⟩
  have hu' : Continuous (fun z ↦ (u z).im) := Complex.continuous_im.comp hu
  have e (z) : Circle.exp (u z).im = d z := by
    have h : (u z).re = 0 := by
      apply Real.exp_injective
      rw [← Complex.norm_exp, Real.exp_zero]
      exact (congrArg (‖·‖) (he z)).trans (d z).norm_coe
    apply Circle.ext
    rw [Circle.coe_exp]
    refine (congrArg Complex.exp ?_).trans (he z)
    exact Complex.ext (by simp [h]) (by simp)
  refine ⟨⟨fun z ↦ (u z).im - (u (1, 1)).im, hu'.sub continuous_const⟩, fun g ↦ ?_,
    fun g k ↦ ?_⟩
  · exact sub_eq_zero.mpr (Circle.isCoveringMap_exp.const_of_comp
      (hu'.comp (continuous_const.prodMk continuous_id))
      (fun x y ↦ (e (1, x)).trans ((hl x).trans ((hl y).symm.trans (e (1, y)).symm))) g 1)
  · change Circle.exp ((u (g, k)).im - (u (1, 1)).im) = d (g, k)
    rw [Circle.exp_sub, e, e, hl, div_one]

variable [IsTopologicalGroup G]

/-- The defect of a based circle-valued map has a real logarithm satisfying
the additive cocycle identity. -/
public theorem circle_defect_log (f : C(G, Circle)) (hf : f 1 = 1) :
    ∃ D : C(G × G, ℝ), (∀ g, D (1, g) = 0) ∧
      (∀ g h, Circle.exp (D (g, h)) * (f g * f h) = f (g * h)) ∧
      ∀ g h k, D (g, h) + D (g * h, k) = D (g, h * k) + D (h, k) := by
  let d : C(G × G, Circle) := ⟨fun z ↦ f (z.1 * z.2) / (f z.1 * f z.2), by fun_prop⟩
  obtain ⟨D, hD, h⟩ := log_of_axes d (by simp [d, hf]) (by simp [d, hf])
  have he (g k) : Circle.exp (D (g, k)) * (f g * f k) = f (g * k) := by
    rw [h]
    exact div_mul_cancel _ _
  refine ⟨D, hD, he, fun g h k ↦ ?_⟩
  have eq : (fun z : G × G × G ↦ D (z.1, z.2.1) + D (z.1 * z.2.1, z.2.2)) =
      fun z ↦ D (z.1, z.2.1 * z.2.2) + D (z.2.1, z.2.2) := by
    refine Circle.isCoveringMap_exp.eq_of_comp_eq (by fun_prop) (by fun_prop)
      (funext fun ⟨x, y, z⟩ ↦ ?_) (1, 1, 1) (by simp)
    simp only [comp_apply, Circle.exp_add]
    apply mul_right_cancel (b := f x * f y * f z)
    calc
      _ = Circle.exp (D (x * y, z)) * ((Circle.exp (D (x, y)) * (f x * f y)) * f z) := by
        ac_rfl
      _ = f (x * (y * z)) := by rw [he, he, mul_assoc]
      _ = Circle.exp (D (x, y * z)) * (f x * (Circle.exp (D (y, z)) * (f y * f z))) := by
        rw [he, he]
      _ = _ := by ac_rfl
  exact congrFun eq (g, h, k)

end TopologyByExample.CompactGroup
