/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Dispersion
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.DispersionSubspaceDimension
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Tactic.TypeStar

/-!
# Countable dimension from local compactness and dispersion

Use countably many compact metrizable neighbourhoods. A countable
dispersion set gives dimension at most one on each of the pieces,
even when the whole space has infinite covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open PolishSpaces

variable {X : Type*} [TopologicalSpace X] [HasCountableDispersionSet X]

private theorem compact_piece [MetrizableSpace X] [CompactSpace X] :
    CountableDimensionalSpace X := by
  let := metrizableSpaceMetric X
  have := smallInductiveDimensionLE_one_of_sigmaCompact_dispersion X
  have := dimAtMostOne_of_smallInductiveDimensionLE_one (X := X)
  exact dimAtMostOne_secondCountable_regular_countableDimensional

/-- Countable dimension from local compactness in metrizable charts and dispersion. -/
theorem countable_dimensional [LocallyMetrizableSpace X] [LocallyCompactSpace X]
    [LindelofSpace X] : CountableDimensionalSpace X := by
  have h (x : X) : ∃ K : Set X, K ∈ 𝓝 x ∧ IsCompact K ∧ MetrizableSpace K := by
    obtain ⟨V, hv, hm⟩ := LocallyMetrizableSpace.out x
    obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds hv
    exact ⟨K, hk, hc, (IsEmbedding.inclusion hs).metrizableSpace⟩
  choose K hk hc hm using h
  obtain ⟨s, hs, he⟩ := isLindelof_univ.elim_countable_subcover
    (fun x ↦ interior (K x)) (fun _ ↦ isOpen_interior)
    fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hk x)⟩
  have : Countable s := hs
  refine countableDimensional_of_countable_cover (fun x : s ↦ K x) ?_ ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (he (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, interior_subset hxy⟩
  intro x
  have := isCompact_iff_compactSpace.mp (hc x)
  have := hm x
  have : HasCountableDispersionSet (K x) :=
    pull_dispersion IsEmbedding.subtypeVal inferInstance
  exact compact_piece

end TopologyByExample.LineBridges
