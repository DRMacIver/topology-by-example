/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Coordinates
public import TopologyByExample.Theorems.BanachCK.C0VectorDual
import TopologyByExample.Theorems.Disconnectedness

/-!
# Countable coordinate reduction for operators on c₀

If countably many continuous linear functionals separate the points
of the target, then every operator on vector-valued c₀ factors through
restriction to countably many coordinates. With separable coefficients
the range of every such operator is separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {I E F A : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [Countable A]

/-- Simultaneous countable support for a countable family of functionals. -/
theorem exists_countable_restriction_functionals (q : A → C₀(I, E) →L[ℝ] ℝ) :
    ∃ D : Set I, D.Countable ∧
      ∀ a f, q a (insertCoordinates D (restrictCoordinates D f)) = q a f := by
  let D := ⋃ a, {i : I | vectorDualEquivL1 I E (q a) i ≠ 0}
  refine ⟨D, countable_iUnion fun a ↦ countable_support_vector_dual _, fun a f ↦ ?_⟩
  rw [vector_dual_eq_tsum, vector_dual_eq_tsum (q a) f]
  refine tsum_congr fun i ↦ ?_
  by_cases hi : i ∈ D
  · exact congrArg (vectorDualEquivL1 I E (q a) i)
      (insertCoordinates_apply D (restrictCoordinates D f) ⟨i, hi⟩)
  have h : vectorDualEquivL1 I E (q a) i = 0 :=
    by_contra fun hn ↦ hi (mem_iUnion.mpr ⟨a, hn⟩)
  rw [h]
  rfl

/-- A countable separating family on the target forces every operator
to factor through countably many coordinates. -/
theorem exists_countable_restriction_of_separating (p : A → F →L[ℝ] ℝ)
    (hp : ∀ x, (∀ a, p a x = 0) → x = 0) (T : C₀(I, E) →L[ℝ] F) :
    ∃ D : Set I, D.Countable ∧ ∀ f, T (insertCoordinates D (restrictCoordinates D f)) = T f := by
  obtain ⟨D, hd, he⟩ := exists_countable_restriction_functionals fun a ↦ (p a).comp T
  refine ⟨D, hd, fun f ↦ sub_eq_zero.mp (hp _ fun a ↦ ?_)⟩
  rw [map_sub]
  exact sub_eq_zero.mpr (he a f)

/-- The range is separable for separable coefficients. -/
theorem isSeparable_range_of_separating [SeparableSpace E] (p : A → F →L[ℝ] ℝ)
    (hp : ∀ x, (∀ a, p a x = 0) → x = 0) (T : C₀(I, E) →L[ℝ] F) :
    IsSeparable (Set.range T) := by
  obtain ⟨D, hd, he⟩ := exists_countable_restriction_of_separating p hp T
  have : Countable D := hd.to_subtype
  have : SeparableSpace C₀(D, E) := separableSpace_vector_of_countable
  have hr : Set.range T = Set.range (T ∘ insertCoordinates (E := E) D) := by
    refine Subset.antisymm ?_ (range_comp_subset_range _ _)
    rintro _ ⟨f, rfl⟩
    exact ⟨restrictCoordinates D f, he f⟩
  rw [hr]
  exact isSeparable_range (T.continuous.comp (insertCoordinates D).continuous)

/-- A dense operator from vector-valued c₀ with separable coefficients
forces a target with countably many separating functionals to be separable. -/
theorem separableSpace_of_denseRange_of_separating [SeparableSpace E] (p : A → F →L[ℝ] ℝ)
    (hp : ∀ x, (∀ a, p a x = 0) → x = 0) {T : C₀(I, E) →L[ℝ] F}
    (ht : DenseRange T) : SeparableSpace F := by
  have h := (isSeparable_range_of_separating p hp T).closure
  rwa [ht.closure_range, isSeparable_univ_iff] at h

end TopologyByExample.BanachCK.C0
