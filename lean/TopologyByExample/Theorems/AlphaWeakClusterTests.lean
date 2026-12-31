/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakCluster
public import TopologyByExample.Theorems.AlphaWeakClusterCharacter
public import TopologyByExample.Theorems.AlphaWeakClusterAbsorb
public import TopologyByExample.Theorems.AlphaWeakClusterLayers
public import TopologyByExample.Theorems.AlphaWeakClusterNodec
public import TopologyByExample.Theorems.AlphaTypeOneNodec
public import TopologyByExample.Theorems.CountableCompactSubsets
import all TopologyByExample.Theorems.AlphaTypeOneTests
import TopologyByExample.Theorems.CompactClosuresAndCuts

/-!
# From α₄ to α₁ by countable paracompactness and weak bases

The points relevant to convergence at x form part of a closed
countably compact set. Several covering hypotheses make that set
compact. Weak σ-discreteness also permits a direct countability test
on the nonisolated points when singletons are open or closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [RadialMore.Weak X]
  [CountablyParacompactSpace X] [Space .four X]

/-- A countability test on nonisolated points of closed countably
compact subspaces suffices for both conclusions. -/
theorem weak_cluster_test (h : ∀ K : Set X, IsClosed K → IsCountablyCompact K →
    {y ∈ K | ¬IsOpen ({y} : Set X)}.Countable) :
    Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) := by
  have hh := CountableCsStar.of_clusterPt fun x ↦
    h _ isClosed_setOfPred_clusterPt (countablyCompact_clusterPt x)
  exact ⟨hh.alphaOne, fun _ ↦ hh.first_of_frechet⟩

/-- Only the finite initial segments of the discrete decomposition
are needed to count the nonisolated points. -/
theorem weak_cluster_layers [WeaklySigmaDiscreteSpace X] (h : THalfSpace X) :
    Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  weak_cluster_test fun _ ↦ RadialMore.Weak.countable_closed_cc_half h

/-- Countability of compact sets suffices when closed countably compact
sets are compact. -/
theorem weak_cluster_compact (hc : CompactSetsCountable X)
    (hk : ∀ K : Set X, IsClosed K → IsCountablyCompact K → IsCompact K) :
    Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  weak_cluster_test fun K ho h ↦ (hc K (hk K ho h)).mono fun _ hy ↦ hy.1

/-- Point-countable refinements on closed subspaces. -/
theorem weak_cluster_meta [MetaLindelofSpace X] (hc : CompactSetsCountable X) :
    Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  weak_cluster_compact hc fun _ ↦ compact_of_meta

/-- Refinements attaining finite order on closed subspaces. -/
theorem weak_cluster_submeta [SubmetacompactSpace X] (hc : CompactSetsCountable X) :
    Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  weak_cluster_compact hc fun _ ↦ compact_of_submeta

/-- Closed discrete kernels on countably compact sets. -/
theorem weak_cluster_d (hd : VanDouwenDSpace X) (hc : CompactSetsCountable X) :
    Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  weak_cluster_compact hc fun _ ↦ hd.compact_of_countablyCompact

/-- Countably compact σ-discrete subspaces are compact. -/
theorem weak_cluster_sigma [SigmaDiscreteSpace X] (hc : CompactSetsCountable X) :
    Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  weak_cluster_compact hc fun _ _ ↦ compact_sigma

/-- Countably compact Δ-spaces are compact. -/
theorem weak_cluster_delta (hd : DeltaSetSpace X) (hc : CompactSetsCountable X) :
    Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  weak_cluster_compact hc fun _ _ ↦ compact_delta hd

/-- Use Chaber's theorem on countably compact subspaces. -/
theorem weak_cluster_diagonal (hd : IsGδ (diagonal X)) (hc : CompactSetsCountable X) :
    Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  weak_cluster_compact hc fun _ _ ↦ compact_diagonal hd

omit [Space .four X] in
/-- The stronger argument for nodec spaces gives the fourth α-property
without a selection hypothesis. -/
theorem first_of_weak_nodec [FrechetUrysohnSpace X] (hd : NodecSpace X)
    (hc : CompactSetsCountable X) : FirstCountableTopology X := by
  have := three_four (two_three (one_two (one_of_weak_nodec hd)))
  refine (weak_cluster_compact hc ?_).2 inferInstance
  intro F _ hf
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  exact isCompact_iff_compactSpace.mpr (hd.of_isEmbedding IsEmbedding.subtypeVal).compact

end TopologyByExample.Alpha
