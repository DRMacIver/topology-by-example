/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDimension.Squares
public import TopologyByExample.Theorems.ChartDimension.Projection
public import TopologyByExample.Spaces.ChartLoops.Results
public import TopologyByExample.Spaces.RudinDiagonal.Normal
public import TopologyByExample.Spaces.RudinDiagonal.Original
import Mathlib.Tactic.FinCases

/-!
# Exact dimensions of two Rudin surfaces

The lower subspace has covering dimension one. The full surface
has covering dimension two and splits into three zero-dimensional
subspaces. No two such subspaces cover it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

namespace Rudin

open ChartLoops.Rudin RudinManifold RudinManifold.Panel PolishSpaces TopologicalSpace

variable {X : Type} [TopologicalSpace X] (A : Atlas X)

/-- The dimensions of the lower part and the whole surface, together
with sharp finite covers by zero-dimensional sets. -/
structure Calculation : Prop where
  /-- Covering dimension at most one below the axis. -/
  lower_one : CoveringDimLe (lowerPart A) 1
  /-- The fibres prevent a smaller bound. -/
  lower_positive : ¬ CoveringDimLe (lowerPart A) 0
  /-- Two pieces suffice on the lower part. -/
  lower_pieces : Pieces (lowerPart A) 2
  /-- The whole surface has covering dimension at most two. -/
  upper_bound : CoveringDimLe X 2
  /-- The embedded square prevents lowering this bound. -/
  lower_bound : ¬ DimAtMostOneSpace X
  /-- Three pieces suffice on the whole surface. -/
  three : Pieces X 3
  /-- Two pieces cannot cover even the embedded square. -/
  sharp : ¬ Pieces X 2

private theorem more {Y : Type} [TopologicalSpace Y] (h : Pieces Y 2) : Pieces Y 3 := by
  obtain ⟨S, hs, hc⟩ := h
  refine ⟨![S 0, S 1, S 0], fun i ↦ ?_, fun x ↦ ?_⟩
  · fin_cases i
    exacts [hs 0, hs 1, hs 0]
  obtain ⟨i, hi⟩ := hc x
  fin_cases i
  · exact ⟨0, hi⟩
  exact ⟨1, hi⟩

/-- The two calculations use the same chart and trace hypotheses. -/
theorem calculate [T2Space X] [NormalSpace X] (hf : Continuous (flat ∘ A.raw))
    (h : RudinDiagonal.SmallIntersections (A.raw.symm ∘ incl true)) : Calculation A := by
  have := local_second A
  have hc : IsClosed (lowerPart A) := by
    rw [lower_zero]
    exact isClosed_singleton.preimage hf.snd
  have hg : IsGδ (lowerPart A) := by
    rw [lower_zero]
    exact isClosed_singleton.isGδ.preimage hf.snd
  have := hc.isClosedEmbedding_subtypeVal.normalSpace
  have hp : Continuous (abscissa A) := hf.fst.comp continuous_subtypeVal
  have hd := CountableTraces.one (countable_traces A hc h) hp (onto A)
    IsEmbedding.subtypeVal (coordinate A) (countable_chart A)
  obtain ⟨S, hs, ht⟩ := (countable_chart A).pieces hp (coordinate A)
  have hb : Pieces (lowerPart A) 2 := by
    refine ⟨![S, Sᶜ], fun i ↦ ?_, fun x ↦ ?_⟩
    · fin_cases i
      exacts [hs, ht]
    by_cases hx : x ∈ S
    · exact ⟨0, hx⟩
    exact ⟨1, hx⟩
  obtain ⟨f, he⟩ := upper_euclidean A
  exact ⟨hd, lower_nonzero A, hb, dimension_union hc hg (hd.mono (by decide : 1 ≤ 2))
    (euclidean he).1, not_one A, Pieces.join hc hg (more hb) (euclidean_pieces he), not_two A⟩


namespace Original

/-- Exact dimension and a minimal cover by zero-dimensional pieces. -/
theorem calculation : Calculation original := by
  have := RudinManifold.normal_hausdorff.1
  exact calculate original continuous_flat RudinDiagonal.Original.small

/-- Covering dimension two is finite. -/
theorem finite : FiniteDimensionalSpace Space :=
  ⟨2, calculation.upper_bound⟩

/-- The closed embedded square obstructs dimension at most one. -/
theorem not_one : ¬ DimAtMostOneSpace Space := calculation.lower_bound

/-- Three zero-dimensional pieces give a countable-dimensional space. -/
theorem countable : CountableDimensionalSpace Space := calculation.three.countable

end Original

namespace Translated

/-- Exact dimension and a minimal cover by zero-dimensional pieces. -/
theorem calculation : Calculation translated := by
  exact calculate translated RudinDiagonal.continuous_projection RudinDiagonal.small

/-- Covering dimension two is finite. -/
theorem finite : FiniteDimensionalSpace RudinDiagonal.Surface :=
  ⟨2, calculation.upper_bound⟩

/-- The closed embedded square obstructs dimension at most one. -/
theorem not_one : ¬ DimAtMostOneSpace RudinDiagonal.Surface := calculation.lower_bound

/-- Three zero-dimensional pieces give a countable-dimensional space. -/
theorem countable : CountableDimensionalSpace RudinDiagonal.Surface := calculation.three.countable

end Translated

end Rudin

end TopologyByExample.ChartDimension
