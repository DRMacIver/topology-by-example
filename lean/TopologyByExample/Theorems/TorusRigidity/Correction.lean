/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Section
public import TopologyByExample.Theorems.ArgumentSubgroup
public import Mathlib.Topology.Algebra.MulAction

/-!
# Correcting a homotopy section

For an equivariant map to a finite torus, the error in a homotopy section has a continuous
real argument in every coordinate. Lift this vector of arguments to the acting group and
apply the correction to the section. Scaling the vector gives a homotopy back to the
original section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TorusRigidity

variable {ι : Type*}

private theorem ratio_lift {m : C((ι → Circle), ι → Circle)}
    (hm : m.Homotopic (ContinuousMap.id (ι → Circle))) :
    ∃ a : C((ι → Circle), ι → ℝ), ∀ y i, Circle.exp (a y i) = y i / m y i := by
  obtain ⟨H⟩ := hm
  have hi (i : ι) : ∃ u : C((ι → Circle), ℝ), ∀ y, Circle.exp (u y) = y i / m y i := by
    let r : C((ι → Circle), Circle) := ⟨fun y ↦ y i / m y i,
      (continuous_apply i).div' ((continuous_apply i).comp m.continuous)⟩
    suffices h : r.Nullhomotopic from mem_argumentSubgroup_iff_nullhomotopic.mpr h
    refine ⟨1, ⟨⟨⟨fun p ↦ p.2 i / H p i, ?_⟩, ?_, ?_⟩⟩⟩
    · exact ((continuous_apply i).comp continuous_snd).div'
        ((continuous_apply i).comp H.continuous)
    · intro y
      change y i / H (0, y) i = _
      rw [H.apply_zero]
      rfl
    · intro y
      change y i / H (1, y) i = _
      rw [H.apply_one]
      exact div_self' _
  choose u hu using hi
  exact ⟨⟨fun y i ↦ u i y, continuous_pi fun i ↦ (u i).continuous⟩, fun y i ↦ hu i y⟩

variable {G X : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [T2Space G] [TopologicalSpace X] [MulAction G X] [ContinuousSMul G X]
    [Finite ι]

/-- An equivariant map onto a torus with a homotopy section has an actual section in
the same homotopy class, provided the translation homomorphism is onto. -/
theorem correct_section {b : C(X, ι → Circle)} {χ : G →ₜ* (ι → Circle)}
    (hχ : Surjective χ) (he : ∀ g : G, ∀ x, b (g • x) = χ g * b x)
    {j : C((ι → Circle), X)} (hj : (b.comp j).Homotopic (ContinuousMap.id (ι → Circle))) :
    ∃ k : C((ι → Circle), X), k.Homotopic j ∧ RightInverse k b := by
  obtain ⟨a, ha⟩ := ratio_lift hj
  obtain ⟨s, hs, hs'⟩ := exists_exp_lift hχ
  let k : C((ι → Circle), X) := ⟨fun y ↦ s (a y) • j y, by fun_prop⟩
  refine ⟨k, ?_, ?_⟩
  · refine ⟨⟨⟨fun p ↦ s ((1 - p.1.val) • a p.2) • j p.2, ?_⟩, ?_, ?_⟩⟩
    · fun_prop
    · intro y
      change s ((1 - (0 : ℝ)) • a y) • j y = k y
      simp [k]
    · intro y
      change s ((1 - (1 : ℝ)) • a y) • j y = j y
      simp [hs]
  · intro y
    change b (s (a y) • j y) = y
    rw [he]
    funext i
    rw [Pi.mul_apply, hs', ha]
    exact div_mul_cancel _ _

end TopologyByExample.TorusRigidity
