/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Basics
public import TopologyByExample.Theorems.LuzinResolution.Hereditary
import all TopologyByExample.Theorems.LuzinResolution.Partition
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.InductiveDimension.Functions
import Mathlib.Tactic.NormNum

/-!
# Dimension of a midpoint axis

Only the position can affect the choice of piece in the
zero-dimensional cover. Two pieces now suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

open ZeroLayers

private theorem choose (x : ℝ) :
    ∃ i : Fin 2, x ∈ avoid (i.val+1) ∧ (0 : ℝ) ∈ avoid (i.val+1) := by
  have hz : (0 : ℝ) ∉ avoid 0 := by
    intro h
    exact h ⟨0, by simp⟩
  have h (i : ℕ) : (0 : ℝ) ∈ avoid (i+1) :=
    by_contra fun hn ↦ Nat.succ_ne_zero i (unique_miss hn hz)
  by_cases hx : x ∈ avoid 1
  · exact ⟨0, hx, h 0⟩
  exact ⟨1, by_contra fun hn ↦ (show (1 : ℕ) ≠ 2 by decide) (unique_miss hx hn), h 1⟩

/-- Arbitrary midpoint axes are countable-dimensional. -/
theorem countable_dimension (E : Set ℝ) : CountableDimensionalSpace (Points E) := by
  have := ZeroLayers.countable E
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

/-- In the thin case every subspace of the axis has covering
dimension at most one. -/
theorem subdimension {E : Set ℝ} (h : Thin E) {Y : Type*} [TopologicalSpace Y]
    {f : Y → Points E} (hf : IsEmbedding f) : DimAtMostOneSpace Y := by
  have := h.perfect
  have : HereditarilyLindelofSpace (Space E) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have hi := IsEmbedding.subtypeVal.comp hf
  have := hi.isInducing.completelyNormalSpace
  let A (i : Fin 2) := ZeroLayers.trace E (avoid (i.val+1))
  refine ⟨ZeroLayers.dimension (fun i ↦ (Subtype.val ∘ f) ⁻¹' A i) ?_ ?_ ?_⟩
  · refine eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_
    obtain ⟨i, ht, hz⟩ := choose (pos (f y))
    exact ⟨i, ht, (centre (f y).property).symm ▸ hz, (level (f y).property).symm ▸ hz,
      fun x hx ↦ ((f y).property.1 x hx).symm ▸ hz⟩
  · intro i
    exact isLindelof_iff_lindelofSpace.mp
      (hi.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _))
  intro i
  have := zero_avoid (i.val+1)
  exact ((A i).restrictPreimage_isInducing hi.isInducing).hasSmallInductiveDimensionLT
    (zero_trace _ _)

end Axis

end TopologyByExample.LuzinResolution
