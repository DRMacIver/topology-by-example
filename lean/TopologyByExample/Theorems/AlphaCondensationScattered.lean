/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactTests
public import TopologyByExample.Theorems.AlphaCompactTestsSelection
public import TopologyByExample.Theorems.Subspaces.LocallyClosed
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.WeakBaseLimits
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.LeafBundle025

/-!
# Compact subspaces with Fréchet selection

In a scattered Hausdorff space with weak bases, compact subspaces
are countable if they are Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X] [ScatteredSpace X]

/-- On each compact subspace, Fréchet selection turns the weak bases
into neighbourhood bases. -/
theorem compact_of_scattered_selection [T2Space X]
    (h : ∀ K : Set X, IsCompact K → Weak K → FrechetUrysohnSpace K) : CompactSetsCountable X := by
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : ScatteredSpace K :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  have : Weak K := Subspaces.weaklyFirstCountable IsEmbedding.subtypeVal
    hk.isClosed.isClosedEmbedding_subtypeVal.isClosed_range.isLocallyClosed
  have : FrechetUrysohnSpace K := h K hk this
  have : UniqueSequentialLimitsSpace K := ⟨fun {_ _ _} ↦ tendsto_nhds_unique⟩
  have : FirstCountableTopology K := WeakLimits.bounded_of_unique.first
  exact countable_coe_iff.mp CompactHausdorff.compact_t2_scattered_firstCountable_countable

/-- Sequentiality of the compact sets implies the strong KC condition.
Complete normality then gives Fréchet selection. -/
theorem compact_of_normal_scattered [R0Space X] [CompletelyNormalSpace X] :
    CompactSetsCountable X := by
  have : T1Space X := t1Space_iff_t0Space_and_r0Space.mpr ⟨inferInstance, inferInstance⟩
  apply compact_of_scattered_selection
  intro K hk hw
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SequentialSpace K := RadialMore.sequential
  have : StronglyKCSpace K := SatA.t2_sequential_stronglyKC
  exact Alpha.frechet_of_countablyCompact_stronglyKC

/-- Hereditary realcompactness gives Fréchet selection on the compact sets. -/
theorem compact_of_real_scattered [HereditarilyRealcompactSpace X] : CompactSetsCountable X := by
  have : RealcompactSpace X := realcompact_of_hereditary
  apply compact_of_scattered_selection
  intro K hk _
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : HereditarilyRealcompactSpace K := hereditaryRealcompact_of_embedding IsEmbedding.subtypeVal
  exact Alpha.frechet_of_hereditary_realcompact_local

end TopologyByExample.RadialMore.Weak
