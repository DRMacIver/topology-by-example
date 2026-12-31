/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakHemi
public import TopologyByExample.Theorems.AlphaOneCoverTests
import all TopologyByExample.Theorems.AlphaTypeOneTests
import TopologyByExample.Theorems.NodecCompact
import TopologyByExample.Theorems.TinyBundle057

/-!
# Closed compact tests for weak bases at infinity

A locally relatively compact space has compact closures of compact
sets. For the remaining conditions it suffices to test countably
compact subspaces directly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open RadialMore CompactTests Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Local relative compactness gives compact closures of compact sets. -/
theorem relative_closure [LocallyRelativelyCompactSpace X] (K : Set X) (hk : IsCompact K) :
    IsCompact (closure K) := by
  obtain ⟨_, -, hs, hc⟩ := SatJ.exists_open_compact_closure hk
  exact hc.of_isClosed_subset isClosed_closure (closure_mono hs)

section Relative

variable [SequentialSpace (OnePoint X)] [LocallyRelativelyCompactSpace X]

/-- Countably compact closed sets are compact when the compactification is sequential. -/
theorem relative_closed (F : Set X) (hf : IsClosed F) (hc : IsCountablyCompact F) :
    IsCompact F :=
  closed_compact_of_sequential relative_closure F hf hc

/-- Apply the test to the entire space. -/
theorem relative_compact [CountablyCompactSpace X] : CompactSpace X :=
  ⟨relative_closed _ isClosed_univ CountablyCompactSpace.isCountablyCompact_univ⟩

/-- Countable paracompactness gives Fréchet selection. -/
theorem relative_frechet [CountablyParacompactSpace X] [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (OnePoint X) :=
  (onePoint_cover_test (.inl inferInstance) relative_closed).1 inferInstance

/-- The fourth α-property also gives fan tightness. -/
theorem relative_fan [CountablyParacompactSpace X] [Space .four (OnePoint X)] :
    FanTightness .fin X → FanTightness .fin (OnePoint X) :=
  (cover_transfers relative_closed).fan .fin (.inl inferInstance) inferInstance

end Relative

variable [Weak (OnePoint X)] [CountablyParacompactSpace X]

/-- Apply the closed subset test using local relative compactness. -/
theorem hemi_relative [LocallyRelativelyCompactSpace X] : Hemicompact X := by
  have : SequentialSpace (OnePoint X) := RadialMore.sequential
  exact hemi_of_weak (.inl inferInstance) relative_closed

/-- Closed countably compact subspaces of submetacompact spaces are compact. -/
theorem hemi_submeta [SubmetacompactSpace X] : Hemicompact X :=
  hemi_of_weak (.inl inferInstance) fun _ ↦ compact_of_submeta

/-- Point-countable refinements suffice. -/
theorem hemi_meta [MetaLindelofSpace X] : Hemicompact X :=
  hemi_of_weak (.inl inferInstance) fun _ ↦ compact_of_meta

/-- Countably compact σ-discrete subspaces are compact. -/
theorem hemi_sigma_discrete [SigmaDiscreteSpace X] : Hemicompact X :=
  hemi_of_weak (.inl inferInstance) fun _ _ ↦ Alpha.compact_sigma

/-- Countably compact Δ-subspaces are compact. -/
theorem hemi_delta (h : DeltaSetSpace X) : Hemicompact X :=
  hemi_of_weak (.inl inferInstance) fun _ _ ↦ Alpha.compact_delta h

/-- Chaber's theorem supplies compactness. -/
theorem hemi_diagonal (h : IsGδ (diagonal X)) : Hemicompact X :=
  hemi_of_weak (.inl inferInstance) fun _ _ ↦ Alpha.compact_diagonal h

/-- A countably compact nodec space is compact. -/
theorem hemi_nodec (h : NodecSpace X) : Hemicompact X := by
  refine hemi_of_weak (.inl inferInstance) fun F _ hf ↦ ?_
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  exact isCompact_iff_compactSpace.mpr (h.of_isEmbedding IsEmbedding.subtypeVal).compact

end TopologyByExample.OnePointTests
