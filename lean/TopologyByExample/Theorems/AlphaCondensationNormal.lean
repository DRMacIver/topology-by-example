/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCondensationFibres
public import TopologyByExample.Theorems.AlphaTypeThreeDiscrete
public import TopologyByExample.Theorems.AlphaCompactTestsSelection
public import TopologyByExample.Theorems.Subspaces.LocallyClosed
import TopologyByExample.Theorems.SigmaDiscreteCharacter

/-!
# Compact sets in σ-discrete spaces with weak bases

Pass to the compact closure to retain the weak bases. On this
subspace the fourth α-property and Fréchet selection give first
countability and hence countability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X]

/-- Count a compact set using the selection properties on its closure. -/
theorem compact_of_layers_selection [R1Space X] [SigmaDiscreteSpace X]
    (h : ∀ K : Set X, IsCompact K → Alpha.Space .four K ∧ FrechetUrysohnSpace K) :
    CompactSetsCountable X := by
  intro K hk
  have hc := hk.closure
  obtain ⟨ha, hf⟩ := h _ hc
  have : Weak (closure K) := Subspaces.weaklyFirstCountable IsEmbedding.subtypeVal
    isClosed_closure.isClosedEmbedding_subtypeVal.isClosed_range.isLocallyClosed
  have : SigmaDiscreteSpace (closure K) :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  have : FirstCountableTopology (closure K) := csStar_of_layers.first_of_frechet
  have : CompactSpace (closure K) := isCompact_iff_compactSpace.mp hc
  have he := SigmaDiscreteSpace.compactSetsCountable (X := closure K) univ isCompact_univ
  exact (countable_coe_iff.mp (countable_univ_iff.mp he)).mono subset_closure

/-- Complete normality and R₀ give both selection properties on each
compact subspace, by the test for spaces of pointwise countable type. -/
theorem compact_of_normal_layers [R0Space X] [CompletelyNormalSpace X] [SigmaDiscreteSpace X] :
    CompactSetsCountable X := by
  apply compact_of_layers_selection
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SigmaDiscreteSpace K :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  have ht : PointwiseCountableType K := fun x ↦
    ⟨univ, mem_univ x, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩
  exact ⟨Alpha.three_four (Alpha.three_of_discrete_type_r0 ht),
    Alpha.frechet_of_discrete_type_r0 ht⟩

/-- Hereditary realcompactness gives both selection properties on
each compact subspace. -/
theorem compact_of_real_layers [HereditarilyRealcompactSpace X] [SigmaDiscreteSpace X] :
    CompactSetsCountable X := by
  have : RealcompactSpace X := realcompact_of_hereditary
  apply compact_of_layers_selection
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : HereditarilyRealcompactSpace K := hereditaryRealcompact_of_embedding IsEmbedding.subtypeVal
  exact ⟨Alpha.three_four Alpha.three_of_hereditary_realcompact_local,
    Alpha.frechet_of_hereditary_realcompact_local⟩

end TopologyByExample.RadialMore.Weak
