/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Lift
public import TopologyByExample.Theorems.TorusRigidity.Preserving
import Mathlib.Tactic.Abel

/-!
# The normalized displacement of a circle coordinate

Suppose every translate of a circle map differs from it by an exponential. The normalized
real arguments of these ratios obey a cocycle identity. The term subtracted in this identity
accounts for the change of base point under the action.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TorusRigidity

variable {G X : Type*} [Group G] [TopologicalSpace G] [TopologicalSpace X]
    [MulAction G X] [ContinuousSMul G X] [PreconnectedSpace X] [CompactSpace X]

/-- Normalized arguments of the ratios of translates to a fixed circle coordinate. -/
theorem exists_defect (x₀ : X) (f : C(X, Circle))
    (hf : ∀ g : G, ∃ u : C(X, ℝ), ∀ x, Circle.exp (u x) = f (g • x) / f x) :
    ∃ D : G → X → ℝ, Continuous D.uncurry ∧
      (∀ g x, Circle.exp (D g x) = (f (g • x) / f x) / (f (g • x₀) / f x₀)) ∧
      ∀ g h x, D (g * h) x = D g (h • x) - D g (h • x₀) + D h x := by
  choose u hu using hf
  refine ⟨fun g x ↦ u g x - u g x₀, continuous_argument_sub x₀ u ?_, ?_, ?_⟩
  · simp_rw [hu]
    exact (f.continuous.comp continuous_smul).div' (f.continuous.comp continuous_snd)
  · intro g x
    rw [Circle.exp_sub, hu, hu]
  · intro g h x
    let v : C(X, ℝ) := ⟨fun y ↦ u g (h • y) + u h y, by fun_prop⟩
    have hv (y : X) : Circle.exp (u (g * h) y) = Circle.exp (v y) := by
      change _ = Circle.exp (u g (h • y) + u h y)
      rw [Circle.exp_add, hu, hu, hu, mul_smul, div_mul_div_cancel]
    dsimp only
    rw [argument_sub_eq x₀ x _ _ hv]
    change (u g (h • x) + u h x) - (u g (h • x₀) + u h x₀) = _
    abel

end TopologyByExample.TorusRigidity
