/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SquareFlaps
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.TinyBundle045
import Mathlib.Analysis.Real.Cardinality

/-!
# Dimension and dispersion of the square with flaps

The space lies in three-space and contains a closed square. The vertical segments of that
square prevent a countable set from having totally disconnected complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal
open scoped unitInterval

namespace TopologyByExample.SquareFlaps

/-- The coordinates of the cube give a Euclidean embedding. -/
theorem euclideanEmbeddable : EuclideanEmbeddable Space := by
  have h : EuclideanEmbeddable I :=
    EuclideanEmbeddable.of_embedding IsEmbedding.subtypeVal EuclideanEmbeddable.real
  exact EuclideanEmbeddable.of_embedding IsEmbedding.subtypeVal (h.prod (h.prod h))

/-- The original square is a closed copy of the two-dimensional cube. -/
theorem isClosedEmbedding_sheet : IsClosedEmbedding (fun p : I × I ↦ sheet p.1 p.2) := by
  apply Continuous.isClosedEmbedding
  · unfold sheet
    fun_prop
  · intro p q h
    exact Prod.ext (congrArg projection h) (congrArg (fun x : Space ↦ x.val.2.1) h)

/-- The closed square prevents the space from having covering dimension at most one. -/
theorem not_dimAtMostOneSpace : ¬ DimAtMostOneSpace Space := by
  intro h
  exact PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
    (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding isClosedEmbedding_sheet)

/-- Every countable set misses a nondegenerate vertical segment of the square. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Space := by
  rintro ⟨D, hD, hd⟩
  have hu : ¬ (univ : Set I).Countable := by
    rw [not_countable_univ_iff, ← aleph0_lt_mk_iff, mk_unitInterval]
    exact aleph0_lt_continuum
  apply hu
  apply (hD.image projection).mono
  intro t _
  by_contra ht
  have hsub : range (sheet t) ⊆ Dᶜ :=
    range_subset_iff.mpr fun y hy ↦ ht ⟨sheet t y, hy, rfl⟩
  have hc : IsPreconnected (range (sheet t)) := isPreconnected_range (by unfold sheet; fun_prop)
  have he := hd _ hsub hc (mem_range_self 0) (mem_range_self 1)
  exact zero_ne_one (congrArg (fun x : Space ↦ x.val.2.1) he)

end TopologyByExample.SquareFlaps
