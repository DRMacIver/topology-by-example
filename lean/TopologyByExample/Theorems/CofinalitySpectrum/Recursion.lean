/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Word

/-!
# Increasing sequences with local requirements

At a given index only the requirements on the chosen object and its relations with all
earlier ones have to be verified. This form of recursion will serve for both cofinal
sequences and chains in word trees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

/-- Recursive choice with a specified relation between earlier and later objects. -/
theorem sequence_of_step {I Y : Type u} [LinearOrder I] [WellFoundedLT I] [Nonempty Y]
    (P : I → Y → Prop) (R : Y → Y → Prop)
    (step : ∀ i : I, ∀ f : Iio i → Y, (∀ j, P j.val (f j)) →
      (∀ ⦃j k⦄, j < k → R (f j) (f k)) → ∃ y, P i y ∧ ∀ j, R (f j) y) :
    ∃ f : I → Y, (∀ i, P i (f i)) ∧ ∀ ⦃i j⦄, i < j → R (f i) (f j) := by
  classical
  let F (i : I) (g : Iio i → Y) := {y | P i y ∧ ∀ j, R (g j) y}
  let f : I → Y := wellFounded_lt.fix fun i rec ↦
    Classical.epsilon fun y ↦ y ∈ F i (fun j ↦ rec j.val j.property)
  have he (i : I) : f i = Classical.epsilon (fun y ↦ y ∈ F i (fun j ↦ f j.val)) := by
    conv => lhs; unfold f; rw [WellFounded.fix_eq]
  have hf (i : I) : f i ∈ F i (fun j ↦ f j.val) := by
    refine wellFounded_lt.induction (C := fun i ↦ f i ∈ F i (fun j ↦ f j.val)) i ?_
    intro i ih
    have hn : (F i fun j ↦ f j.val).Nonempty := by
      refine step i (fun j ↦ f j.val) (fun j ↦ (ih j.val (mem_Iio.1 j.property)).1) ?_
      intro j k hjk
      exact (ih k.val (mem_Iio.1 k.property)).2 ⟨j.val, hjk⟩
    rw [he i]
    exact Classical.epsilon_spec hn
  exact ⟨f, fun i ↦ (hf i).1, fun i j h ↦ (hf j).2 ⟨i, h⟩⟩

end TopologyByExample.CofinalitySpectrum
