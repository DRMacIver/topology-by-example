/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Square
public import TopologyByExample.Spaces.BoundaryGerms.Partitions
public import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.CompactDispersionRemainder

/-!
# Countable dimension of the enlarged square

Take the ordinary square and the extra points separately.
The former is a product of two subspaces of the real line,
the latter is zero-dimensional.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open PolishSpaces
open scoped unitInterval

theorem countable_dimension : CountableDimensionalSpace Square := by
  let S : Bool → Set Square := fun b ↦ if b then range square.extra else range square.old
  refine countableDimensional_of_countable_cover S (eq_univ_of_forall fun x ↦ ?_) ?_
  · rcases square.old_or_extra x with h | ⟨p, -, h⟩
    · exact mem_iUnion.mpr ⟨false, square.project x, h.symm⟩
    exact mem_iUnion.mpr ⟨true, p, h.symm⟩
  rintro (_ | _)
  · have : EmbeddableInRealLine I := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
    have : CountableDimensionalSpace I := embeddableInRealLine_countableDimensional
    exact (Homeomorph.countableDimensionalSpace_iff square.old_open.isEmbedding.toHomeomorph).mp
      prod_countableDimensional
  have := chosen.zero_dimensional
  exact (Homeomorph.countableDimensionalSpace_iff square.closed_extra.isEmbedding.toHomeomorph).mp
    zeroDimensional_countableDimensional

end TopologyByExample.BoundaryGerms
