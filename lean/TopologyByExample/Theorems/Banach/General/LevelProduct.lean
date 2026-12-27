/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.ProductLimit
public import TopologyByExample.Theorems.Banach.Frechet.InfiniteLevel
public import TopologyByExample.Theorems.Banach.Frechet.FiniteLevels
public import TopologyByExample.Theorems.Banach.Frechet.Completeness

/-!
# A Fréchet space as a product of Banach spaces

The bonding maps need only have dense image. At infinite-dimensional
levels approximate splitting replaces surjectivity, even if no level
has the density of the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Frechet

open Cardinals Frechet

universe u v w z

variable {X : Type*} [AddCommGroup X] [Module ℝ X]

/-- A complete locally convex space with an increasing defining sequence
starting at infinite dimension is homeomorphic to the product of the
Banach completions. -/
theorem homeomorph_levels [UniformSpace X] [IsUniformAddGroup X] [T2Space X]
    [CompleteSpace X] {p : ℕ → Seminorm ℝ X} (hc : ∀ n, Continuous (p n))
    (hm : Monotone p) (hb : CofinalBalls p) (hi : ¬ FiniteDimensional ℝ (Level (p 0))) :
    Nonempty (X ≃ₜ (∀ n, Level (p n))) := by
  let Y := fun n ↦ Level (p n)
  let T (n : ℕ) : Y (n + 1) →L[ℝ] Y n := link (hm (Nat.le_succ n))
  have hd (n : ℕ) : DenseRange (T n) := dense_link (hm (Nat.le_succ n))
  have hn := splitsFinely_linear (E := Y) T hd
    (fun n ↦ infinite_level_of_le (hm (Nat.zero_le (n + 1))) hi)
  exact homeomorph_product_of_splittings (Y := Y) (fun n ↦ T n) (fun n ↦ project (p n))
    (closedEmbedding_project hc hb) (fun n ↦ dense_project (p n))
    (fun n ↦ link_lipschitz (hm (Nat.le_succ n))) (fun n ↦ link_project (hm (Nat.le_succ n))) hn

variable [TopologicalSpace X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]
  [LocallyConvexSpace ℝ X] [IsCompletelyMetrizableSpace X]

/-- Every infinite-dimensional Fréchet space is either linearly homeomorphic
to a countably infinite product of lines or homeomorphic to a countable
product of infinite-dimensional Banach spaces. -/
theorem lines_or_banach_product (hi : ¬ FiniteDimensional ℝ X) :
    Nonempty (X ≃L[ℝ] Lines) ∨ ∃ p : ℕ → Seminorm ℝ X,
      (∀ n, Continuous (p n)) ∧ Monotone p ∧ CofinalBalls p ∧
      (∀ n, ¬ FiniteDimensional ℝ (Level (p n))) ∧ Nonempty (X ≃ₜ (∀ n, Level (p n))) := by
  let := IsTopologicalAddGroup.rightUniformSpace X
  have : IsUniformAddGroup X := isUniformAddGroup_of_addCommGroup
  have : CompleteSpace X := completeSpace_of_completelyMetrizable X
  obtain ⟨p, hc, hm, hb⟩ := exists_seminorms X
  by_cases hf : ∀ n, FiniteDimensional ℝ (Level (p n))
  · exact .inl (equiv_lines_of_finite_levels hi hc hb hf)
  obtain ⟨k, hk⟩ := not_forall.mp hf
  let q (n : ℕ) := p (k + n)
  have hq : Monotone q := fun _ _ h ↦ hm (Nat.add_le_add_left h k)
  exact .inr ⟨q, fun n ↦ hc (k + n), hq, hb.shift hm k,
    fun n ↦ infinite_level_of_le (hm (Nat.le_add_right k n)) hk,
    homeomorph_levels (fun n ↦ hc (k + n)) hq (hb.shift hm k) hk⟩

end TopologyByExample.Banach.Frechet
