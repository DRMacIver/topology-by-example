/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteLineSums
public import TopologyByExample.Operators.CofinitePointTests
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesOperators2
import TopologyByExample.Theorems.SizeThreeGapResolutions
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Compact tests and countable dispersion sets for sums of lines with two cofinite points

Countably many lines allow a countable dispersion set. With uncountably
many lines an entire line survives any countable deletion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofiniteLineSums

open CofinitePoint

variable {D : Type*} [TopologicalSpace D] [DiscreteTopology D]

/-- Compact Hausdorff subspaces suffice to test closedness. -/
theorem kThree : CompactTests.KThree (Space D) := by
  have := CompactTests.t2_k1h (X := D × ℝ)
  exact kThree_iff.mpr (kThree_iff.mpr CompactTests.one_three)

/-- The sum is locally compact Hausdorff, and both extensions preserve the Baire property. -/
theorem baire : BaireSpace (Space D) :=
  baireSpace_iff.mpr (baireSpace_iff.mpr inferInstance)

/-- A countable dispersion set is obtained by deleting the poles and the rational points. -/
theorem dispersion [Countable D] : HasCountableDispersionSet (Space D) := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : HasCountableDispersionSet ℝ := PolishSpaces.embeddableInRealLine_hasCountableDispersionSet
  exact dispersion_transfer.mpr (dispersion_transfer.mpr
    PolishSpaces.prod_hasCountableDispersionSet_of_countable_td_cds)

omit [DiscreteTopology D] in
/-- Countably many points cannot meet all the lines when there are uncountably many. -/
theorem no_dispersion [Uncountable D] : ¬HasCountableDispersionSet (Space D) := by
  have hr : ¬TotallyDisconnectedSpace ℝ :=
    fun _ ↦ not_subsingleton ℝ subsingleton_of_preconnected_totallyDisconnected
  exact fun h ↦ SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left
    not_countable hr (dispersion_transfer.mp (dispersion_transfer.mp h))

/-- The open sum already has uncountably many disjoint nonempty open sets. -/
theorem not_ccc [Uncountable D] :
    ¬∀ S : Set (Set (Space D)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  apply not_countableChainCondition_of_isOpenEmbedding openEmbedding
  apply not_countableChainCondition_of_isOpenEmbedding openEmbedding
  intro h
  exact not_countable (countable_of_ccc_of_discreteTopology
    (ccc_of_continuous_surjective continuous_fst (fun x ↦ ⟨(x, (0 : ℝ)), rfl⟩) h))

end TopologyByExample.CofiniteLineSums
