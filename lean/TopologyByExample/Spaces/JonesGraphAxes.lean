/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.Deriv.Inverse
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Increasing changes of the horizontal coordinate

Positive derivatives give increasing homeomorphisms. Their explicit
chain and inverse rules also work for continuously varying families.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

/-- An increasing C¹ diffeomorphism of the real line. -/
structure AxisMap where
  /-- Underlying homeomorphism. -/
  toHomeomorph : ℝ ≃ₜ ℝ
  /-- Derivative on the whole line. -/
  slope : ℝ → ℝ
  positive : ∀ x, 0 < slope x
  continuous_slope : Continuous slope
  differential : ∀ x, HasDerivAt toHomeomorph (slope x) x

namespace AxisMap

instance : CoeFun AxisMap (fun _ ↦ ℝ → ℝ) := ⟨fun h ↦ h.toHomeomorph⟩

variable (h k : AxisMap)

theorem continuous : Continuous h := h.toHomeomorph.continuous

theorem injective : Injective h := h.toHomeomorph.injective

theorem surjective : Surjective h := h.toHomeomorph.surjective

theorem hasDerivAt (x : ℝ) : HasDerivAt h (h.slope x) x := h.differential x

theorem strictMono : StrictMono h := by
  apply strictMono_of_deriv_pos
  intro x
  rw [(h.hasDerivAt x).deriv]
  exact h.positive x

/-- Identity coordinate change. -/
def refl : AxisMap where
  toHomeomorph := Homeomorph.refl _
  slope _ := 1
  positive _ := one_pos
  continuous_slope := continuous_const
  differential := hasDerivAt_id

/-- First apply h and then k. -/
def trans : AxisMap where
  toHomeomorph := h.toHomeomorph.trans k.toHomeomorph
  slope x := k.slope (h x) * h.slope x
  positive x := mul_pos (k.positive _) (h.positive x)
  continuous_slope := (k.continuous_slope.comp h.continuous).mul h.continuous_slope
  differential x := (k.hasDerivAt (h x)).comp x (h.hasDerivAt x)

/-- Inverse coordinate change. -/
def symm : AxisMap where
  toHomeomorph := h.toHomeomorph.symm
  slope x := (h.slope (h.toHomeomorph.symm x))⁻¹
  positive _ := inv_pos.mpr (h.positive _)
  continuous_slope := (h.continuous_slope.comp h.toHomeomorph.symm.continuous).inv₀
    (fun _ ↦ (h.positive _).ne')
  differential _ := (h.hasDerivAt _).of_local_left_inverse
    h.toHomeomorph.symm.continuous.continuousAt (h.positive _).ne'
      (Eventually.of_forall h.toHomeomorph.apply_symm_apply)

@[simp] theorem refl_apply (x : ℝ) : refl x = x := rfl

@[simp] theorem trans_apply (x : ℝ) : h.trans k x = k (h x) := rfl

@[simp] theorem symm_apply_apply (x : ℝ) : h.symm (h x) = x :=
  h.toHomeomorph.symm_apply_apply _

@[simp] theorem apply_symm_apply (x : ℝ) : h (h.symm x) = x :=
  h.toHomeomorph.apply_symm_apply _

end AxisMap

end

end TopologyByExample.JonesGraph
