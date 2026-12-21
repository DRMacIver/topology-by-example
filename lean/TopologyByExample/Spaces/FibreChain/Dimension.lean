/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibreChain.Base
public import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Dimension after replacing points by finite chains

An open cover can be shrunk on the bottom section and lifted back with the
same multiplicity bound. For countable dimension, the ranges of countably
many continuous sections cover the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FibreChain

variable {X : Type} [TopologicalSpace X] (n : X → ℕ)

/-- A covering dimension bound on the base holds on the space of finite chains. -/
theorem coveringDimLe {d : ℕ} (h : CoveringDimLe X d) : CoveringDimLe (Space n) d := by
  intro m U ho hc
  obtain ⟨V, hv, hs, hcover, horder⟩ := h m (fun i ↦ bottom n ⁻¹' U i)
    (fun i ↦ (ho i).preimage continuous_bottom) (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun i ↦ Space.base ⁻¹' V i, fun i ↦ (hv i).preimage continuous_base,
    fun i z hz ↦ (specializes_bottom z).mem_open (ho i) (hs i hz), ?_, fun z ↦ horder z.base⟩
  rw [← preimage_iUnion, hcover, preimage_univ]

/-- In particular chains preserve covering dimension at most one. -/
theorem dimAtMostOneSpace [DimAtMostOneSpace X] : DimAtMostOneSpace (Space n) :=
  ⟨coveringDimLe n DimAtMostOneSpace.out⟩

/-- Chains preserve finite covering dimension. -/
theorem finiteDimensionalSpace [FiniteDimensionalSpace X] : FiniteDimensionalSpace (Space n) := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact ⟨d, coveringDimLe n hd⟩

private def atLevel (k : ℕ) (x : X) : Space n :=
  ⟨x, ⟨min k (n x), Nat.lt_succ_of_le (min_le_right _ _)⟩⟩

/-- Chains over a countable-dimensional space form a countable-dimensional space. -/
theorem countableDimensionalSpace [CountableDimensionalSpace X] :
    CountableDimensionalSpace (Space n) := by
  refine CountableDimensionalSpace.of_cover (fun k ↦ range (atLevel n k)) ?_ fun k ↦ ?_
  · rintro ⟨x, i⟩ _
    refine mem_iUnion.mpr ⟨i.val, x, ?_⟩
    simp [atLevel, min_eq_left (Nat.le_of_lt_succ i.isLt)]
  have hi : IsEmbedding (atLevel n k) :=
    .of_comp (continuous_section (fun _ ↦ rfl)) continuous_base (.id (X := X))
  exact (Homeomorph.countableDimensionalSpace_iff hi.toHomeomorph).mp inferInstance

/-- For a σ-compact metrizable base with a countable dispersion set, the chain
space has covering dimension at most one and is countable-dimensional. -/
theorem dimensions_of_dispersion [MetrizableSpace X] [SigmaCompactSpace X]
    [HasCountableDispersionSet X] : DimAtMostOneSpace (Space n) ∧
    CountableDimensionalSpace (Space n) := by
  let : MetricSpace X := metrizableSpaceMetric X
  have : DimAtMostOneSpace X :=
    PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
  have : CountableDimensionalSpace X :=
    PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional
  exact ⟨dimAtMostOneSpace n, countableDimensionalSpace n⟩

end TopologyByExample.FibreChain
