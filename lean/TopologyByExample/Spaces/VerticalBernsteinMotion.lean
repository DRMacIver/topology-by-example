/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.LocallyUniformLimit

/-!
# Motions preserving entire curves

Use the three-dimensional complex space and its first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- The last two complex coordinates. -/
abbrev Tail := ℂ × ℂ

/-- Complex three-space with a distinguished first coordinate. -/
abbrev V := ℂ × Tail

/-- The distinguished hyperplane. -/
def B : Set V := {x | x.1 = 0}

/-- Its complement. -/
def H : Set V := {x | x.1 ≠ 0}

/-- Preservation of entire curves into the ambient space. -/
def Curves (f : V → V) : Prop :=
  ∀ γ : ℂ → V, Differentiable ℂ γ → Differentiable ℂ (f ∘ γ)

/-- Reversible motions preserving entire curves both ways. -/
structure Motion where
  /-- The underlying homeomorphism. -/
  homeo : V ≃ₜ V
  /-- Preservation of entire curves. -/
  direct : Curves homeo
  /-- Preservation in reverse. -/
  backward : Curves homeo.symm

namespace Motion

instance : CoeFun Motion fun _ ↦ V → V := ⟨fun g ↦ g.homeo⟩

@[ext]
theorem ext {f g : Motion} (h : ∀ x, f x = g x) : f = g := by
  cases f
  cases g
  congr 1
  exact Homeomorph.ext h

noncomputable instance : Group Motion where
  one := ⟨Homeomorph.refl V, fun _ h ↦ h, fun _ h ↦ h⟩
  mul f g := ⟨g.homeo.trans f.homeo,
    fun γ h ↦ f.direct _ (g.direct γ h), fun γ h ↦ g.backward _ (f.backward γ h)⟩
  inv f := ⟨f.homeo.symm, f.backward, f.direct⟩
  one_mul _ := ext fun _ ↦ rfl
  mul_one _ := ext fun _ ↦ rfl
  mul_assoc _ _ _ := ext fun _ ↦ rfl
  inv_mul_cancel g := ext g.homeo.symm_apply_apply

@[simp]
theorem one_apply (x : V) : (1 : Motion) x = x := rfl

@[simp]
theorem mul_apply (f g : Motion) (x : V) : (f * g) x = f (g x) := rfl

@[simp]
theorem inv_apply (f : Motion) (x : V) : f⁻¹ (f x) = x :=
  f.homeo.symm_apply_apply x

@[simp]
theorem apply_inv (f : Motion) (x : V) : f (f⁻¹ x) = x :=
  f.homeo.apply_symm_apply x

theorem injective (f : Motion) : Injective f := f.homeo.injective

theorem continuous (f : Motion) : Continuous f := f.homeo.continuous

end Motion

end TopologyByExample.VerticalBernstein
