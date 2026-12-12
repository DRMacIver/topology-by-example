/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Countable spaces are countable-dimensional

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- Singletons give a countable cover by zero-dimensional subspaces. -/
theorem countableDimensionalSpace_of_countable {X : Type*} [TopologicalSpace X] [Countable X] :
    CountableDimensionalSpace X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact PolishSpaces.countableDimensional_of_isEmpty
  | inr h =>
    obtain ⟨f, hf⟩ := exists_surjective_nat X
    refine ⟨fun n ↦ {f n}, eq_univ_of_forall fun x ↦ ?_, fun _ ↦ inferInstance⟩
    obtain ⟨n, rfl⟩ := hf x
    exact mem_iUnion.mpr ⟨n, rfl⟩

end TopologyByExample
