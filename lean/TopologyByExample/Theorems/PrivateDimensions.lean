/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.LeafBundle020

/-!
# Countable dimension of the private extension

The original copy has discrete complement, since all leaves are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- Countable dimension is preserved and reflected by the private extension. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (PrivateExtension X) ↔ CountableDimensionalSpace X := by
  refine countableDimensional_iff_of_discrete_remainder embedding.isEmbedding
    (S := (range base)ᶜ) (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_) (fun _ ↦ (em _).symm)
  rintro (x | ⟨x, i⟩) hx
  · exact (hx (mem_range_self x)).elim
  · exact ⟨_, open_leaf x i, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

/-- Adjoining the private leaves preserves countable dimension. -/
theorem countableDimensional [CountableDimensionalSpace X] :
    CountableDimensionalSpace (PrivateExtension X) :=
  countableDimensional_iff.mpr inferInstance

end TopologyByExample.PrivateExtension
