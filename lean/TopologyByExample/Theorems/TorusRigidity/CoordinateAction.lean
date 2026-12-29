/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Defect
public import TopologyByExample.Theorems.TorusRigidity.Average

/-!
# Correcting a circle map to be equivariant

Multiply the original circle map by the exponential of the average normalized displacement.
Its translates now differ by constants. The constants give a continuous character of the
acting group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TorusRigidity

variable {G X : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [TopologicalSpace X] [PreconnectedSpace X] [CompactSpace X]
    [MulAction G X] [ContinuousSMul G X]

/-- Correct a circle-valued coordinate by an exponential so that it transforms by a
continuous character. -/
theorem exists_equivariant_coordinate (x₀ : X) (f : C(X, Circle))
    (hf : ∀ g : G, ∃ u : C(X, ℝ), ∀ x, Circle.exp (u x) = f (g • x) / f x) :
    ∃ (F : C(X, ℝ)) (χ : G →ₜ* Circle), ∀ g : G, ∀ x,
      Circle.exp (F (g • x)) * f (g • x) = χ g * (Circle.exp (F x) * f x) := by
  obtain ⟨D, hc, he, hd⟩ := exists_defect x₀ f hf
  obtain ⟨F, hF⟩ := exists_average x₀ hc hd
  let χ (g : G) := Circle.exp (F (g • x₀)) * (f (g • x₀) / f x₀)
  let b (x : X) := Circle.exp (F x) * f x
  have hχ (g : G) (x : X) : b (g • x) = χ g * b x := by
    have h := congrArg Circle.exp (hF g x)
    rw [Circle.exp_add, Circle.exp_sub, he, div_mul_div_comm, eq_div_iff_mul_eq'',
      ← mul_div_assoc (Circle.exp (F (g • x))), eq_div_iff_mul_eq', mul_assoc] at h
    exact h.symm
  have h₁ : χ 1 = 1 := by
    apply mul_right_cancel (b := b x₀)
    rw [← hχ, one_smul, one_mul]
  have hm (g h : G) : χ (g * h) = χ g * χ h := by
    apply mul_right_cancel (b := b x₀)
    rw [← hχ, mul_smul, hχ, hχ, mul_assoc (χ g) (χ h)]
  have hcont : Continuous χ := by
    unfold χ
    exact (Circle.exp.continuous.comp (F.continuous.comp (by fun_prop))).mul
      ((f.continuous.comp (by fun_prop)).div' continuous_const)
  exact ⟨F, ⟨⟨⟨χ, h₁⟩, hm⟩, hcont⟩, hχ⟩

end TopologyByExample.TorusRigidity
