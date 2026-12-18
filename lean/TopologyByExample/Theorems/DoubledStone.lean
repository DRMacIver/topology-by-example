/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Theorems.ParacompactScattered
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SemilatticeSeedCompletions
import Mathlib.Tactic.TypeStar

/-!
# Two charts over a compact zero-dimensional space

Doubling a point gives an open cover by two copies of the original space.
Clopen neighbourhoods in the charts give a compact open basis, and refining
in each chart separately bounds the multiplicity of a refinement by two.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace OnePoint Function

namespace TopologyByExample.WithOrigins

variable {X : Type*} [TopologicalSpace X] [T1Space X] [ZeroDimensionalSpace X]

/-- Each compact clopen neighbourhood on one sheet remains compact and open
in the full space, even with infinitely many origins. -/
theorem prespectral_of_compact_zeroDimensional [CompactSpace X] (p : X) (I : Type*) :
    PrespectralSpace (WithOrigins X p I) where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    intro q U hq hU
    obtain ⟨x, i, rfl⟩ := exists_mk q
    have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1
      (inferInstance : ZeroDimensionalSpace X)
    have hx : x ∈ chart i ⁻¹' U := hq
    obtain ⟨V, hV, hxV, hVU⟩ := hb.exists_subset_of_mem_open hx
      (hU.preimage (continuous_chart i))
    exact ⟨chart i '' V, ⟨isOpenMap_chart i V hV.2, hV.1.isCompact.image (continuous_chart i)⟩,
      ⟨x, hxV, rfl⟩, image_subset_iff.mpr hVU⟩

/-- The countably many sheets give a countable cover by zero-dimensional subspaces. -/
theorem countableDimensional_of_countable_origins (p : X) (I : Type*) [Countable I] [Nonempty I] :
    CountableDimensionalSpace (WithOrigins X p I) := by
  obtain ⟨f, hf⟩ := exists_surjective_nat I
  refine ⟨fun n ↦ range (chart (f n)), eq_univ_of_forall ?_, fun n ↦ ?_⟩
  · intro q
    obtain ⟨x, i, rfl⟩ := exists_mk q
    obtain ⟨n, rfl⟩ := hf i
    exact mem_iUnion.mpr ⟨n, x, rfl⟩
  · exact (Homeomorph.zeroDimensionalSpace_iff
      (isOpenEmbedding_chart (p := p) (f n)).isEmbedding.toHomeomorph).mp inferInstance

/-- On doubling a point two disjoint refinements, one per sheet, suffice. -/
theorem dimAtMostOne_of_lindelof_zeroDimensional [LindelofSpace X] (p : X) :
    DimAtMostOneSpace (WithOrigins X p Bool) := by
  let A (i : Bool) := range (chart i : X → WithOrigins X p Bool)
  have hd (i : Bool) : CoveringDimLe (A i) 0 :=
    Homeomorph.coveringDimLe_of_homeomorph
      (isOpenEmbedding_chart (p := p) i).isEmbedding.toHomeomorph
      PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero
  have hu : A false ∪ A true = univ := by
    refine eq_univ_of_forall fun q ↦ ?_
    obtain ⟨x, i, rfl⟩ := exists_mk q
    cases i
    · exact Or.inl ⟨x, rfl⟩
    · exact Or.inr ⟨x, rfl⟩
  exact ⟨SemilatticeSeedCompletions.coveringDimLe_of_two_open_cover
    (isOpen_range_chart (p := p) false) (isOpen_range_chart (p := p) true) hu (hd false) (hd true)⟩

end TopologyByExample.WithOrigins

namespace TopologyByExample.OmegaOnePlusOneDoubledEndpoint

private theorem chart_zeroDimensional : ZeroDimensionalSpace (OnePoint OmegaOne) := by
  have : ScatteredSpace (OnePoint OmegaOne) :=
    scatteredSpace_onePoint_iff.mpr OmegaOne.scatteredSpace
  exact zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace

/-- The doubled ordinal has a basis of compact open sets. -/
theorem prespectral : PrespectralSpace OmegaOnePlusOneDoubledEndpoint := by
  have := chart_zeroDimensional
  exact WithOrigins.prespectral_of_compact_zeroDimensional ∞ Bool

/-- Two zero-dimensional sheets cover the doubled ordinal. -/
theorem countableDimensional : CountableDimensionalSpace OmegaOnePlusOneDoubledEndpoint := by
  have := chart_zeroDimensional
  exact WithOrigins.countableDimensional_of_countable_origins ∞ Bool

/-- Covering dimension of the doubled ordinal is at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace OmegaOnePlusOneDoubledEndpoint := by
  have := chart_zeroDimensional
  exact WithOrigins.dimAtMostOne_of_lindelof_zeroDimensional ∞

end TopologyByExample.OmegaOnePlusOneDoubledEndpoint
