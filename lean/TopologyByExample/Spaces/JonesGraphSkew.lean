/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAxes
public import TopologyByExample.Spaces.JonesGraphFibers
public import TopologyByExample.Spaces.JonesGraphBasic

/-!
# Skew homeomorphisms of the plane

The first coordinate changes by a positive-derivative diffeomorphism.
On each vertical line we use an increasing affine map of heights,
with coefficients varying continuously across the plane.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

/-- An increasing coordinate change with an affine action on each fibre. -/
structure Skew where
  /-- The map of the first coordinate. -/
  base : AxisMap
  /-- The affine map of heights over each input. -/
  over : ℝ → Rise
  scale_continuous : Continuous (fun x ↦ (over x).scale)
  bias_continuous : Continuous (fun x ↦ (over x).bias)

namespace Skew

instance : CoeFun Skew (fun _ ↦ Plane → Plane) :=
  ⟨fun v p ↦ (v.base p.1, v.over p.1 p.2)⟩

variable (v w : Skew)

theorem fst (p : Plane) : (v p).1 = v.base p.1 := rfl

theorem snd (p : Plane) : (v p).2 = v.over p.1 p.2 := rfl

theorem continuous : Continuous v :=
  (v.base.continuous.comp continuous_fst).prodMk
    (((v.scale_continuous.comp continuous_fst).mul continuous_snd).add
      (v.bias_continuous.comp continuous_fst))

/-- The identity skew map. -/
def refl : Skew :=
  ⟨AxisMap.refl, fun _ ↦ Rise.refl, continuous_const, continuous_const⟩

/-- First apply v and then w. -/
def trans : Skew where
  base := v.base.trans w.base
  over x := (v.over x).trans (w.over (v.base x))
  scale_continuous := (w.scale_continuous.comp v.base.continuous).mul v.scale_continuous
  bias_continuous := ((w.scale_continuous.comp v.base.continuous).mul
    v.bias_continuous).add (w.bias_continuous.comp v.base.continuous)

/-- Inverse skew map. -/
def symm : Skew where
  base := v.base.symm
  over x := (v.over (v.base.symm x)).symm
  scale_continuous := (v.scale_continuous.comp v.base.symm.continuous).inv₀
    fun _ ↦ (v.over _).positive.ne'
  bias_continuous := (((v.scale_continuous.comp v.base.symm.continuous).inv₀
    fun _ ↦ (v.over _).positive.ne').mul (v.bias_continuous.comp v.base.symm.continuous)).neg

@[simp] theorem refl_apply (p : Plane) : refl p = p := by
  exact Prod.ext rfl (Rise.refl_apply _)

@[simp] theorem trans_apply (p : Plane) : v.trans w p = w (v p) :=
  Prod.ext rfl (Rise.trans_apply _ _ _)

@[simp] theorem symm_apply_apply (p : Plane) : v.symm (v p) = p := by
  refine Prod.ext (v.base.symm_apply_apply _) ?_
  change (v.over (v.base.symm (v.base p.1))).symm (v.over p.1 p.2) = p.2
  simp

@[simp] theorem apply_symm_apply (p : Plane) : v (v.symm p) = p :=
  Prod.ext (v.base.apply_symm_apply _) (Rise.apply_symm_apply _ _)

/-- The underlying ambient homeomorphism. -/
def homeo : Plane ≃ₜ Plane where
  toFun := v
  invFun := v.symm
  left_inv := v.symm_apply_apply
  right_inv := v.apply_symm_apply
  continuous_toFun := v.continuous
  continuous_invFun := v.symm.continuous

theorem injective : Injective v := v.homeo.injective

theorem surjective : Surjective v := v.homeo.surjective

end Skew

end

end TopologyByExample.JonesGraph
