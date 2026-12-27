/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionDiagonal
public import TopologyByExample.Spaces.MoreDeletionProjections
import TopologyByExample.Spaces.DeletionGDelta
import TopologyByExample.Spaces.DeletionMoore
import TopologyByExample.Spaces.LeafBundle010
import TopologyByExample.Theorems.DiagonalCoordinates

/-!
# The diagonal of Moore's space

Moore's L-space and its countable-deletion refinement both have
Gδ points but fail to have a Gδ diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

namespace Moore

open OpenProblemFrontierSpaces OpenProblems.Solutions.MooreLSpace

/-- A countable set of separating coordinates would make Moore's space
countable. -/
theorem not_diagonal : ¬ IsGδ (diagonal MooreZfcLSpace) := by
  have := mooreZfcLSpace_hereditarilyLindelof
  have := uncountable
  intro hd
  obtain ⟨M, hm, hs⟩ := separating_coordinates (isInducing_embed _ _) hd
  let f (x : MooreZfcLSpace) := fun a : M ↦ coordinate a x
  have hi : Injective f := fun x y he ↦ hs x y fun i h ↦ congrFun he ⟨i, h⟩
  have : Countable (range f) := (countable_projections M hm).to_subtype
  exact not_countable (α := MooreZfcLSpace) (hi.codRestrict mem_range_self).countable

/-- The obstruction remains after countable deletion. -/
theorem refined_not_diagonal : ¬ IsGδ (diagonal (CountableDeletion MooreZfcLSpace)) := by
  have := mooreZfcLSpace_hereditarilyLindelof
  have := BasicSeparation.mooreZfcLSpace_t2
  exact fun h ↦ not_diagonal ((diagonal_iff fun _ ↦ original_gdelta.out isClosed_singleton).mp h)

end Moore

end TopologyByExample.CountableDeletion
