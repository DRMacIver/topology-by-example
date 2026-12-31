/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneExactSequence
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UltraconnectedFixedPoints
public import TopologyByExample.Theorems.FiniteDiscreteChain
public import TopologyByExample.Theorems.RothbergerSelections
import TopologyByExample.Theorems.Subspaces.Selection
import TopologyByExample.Theorems.Subspaces.Closed

/-!
# Sequences in closed compact subspaces

An ultraconnected space, a space without infinite discrete subspaces,
a Rothberger space and a c-space all have sequentially compact
one-point compactifications.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

variable {X : Type*} [TopologicalSpace X]

/-- Use ultraconnectedness in each closed compact subspace. -/
theorem seqCompact_ultra [UltraconnectedSpace X] : SeqCompactSpace (OnePoint X) := by
  refine seqCompact_iff.mpr fun K hc hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have := isCompact_iff_compactSpace.mp hk
  have : UltraconnectedSpace K := Subspaces.ultraconnected hc.isClosedEmbedding_subtypeVal
  exact UltraconnectedSpace.seqCompact_of_countablyCompact

/-- Discrete subsets of compact subspaces are finite too. -/
theorem seqCompact_finite [NoInfiniteDiscreteSubspace X] : SeqCompactSpace (OnePoint X) := by
  refine seqCompact_iff.mpr fun K _ hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have := isCompact_iff_compactSpace.mp hk
  have : NoInfiniteDiscreteSubspace K := NoInfiniteDiscreteSubspace.of_embedding
    IsEmbedding.subtypeVal
  exact NoInfiniteDiscreteSubspace.seqCompact

/-- Rothberger selections restrict to closed subspaces. -/
theorem seqCompact_rothberger (h : CoverGames.Wins .point .one .sequence X) :
    SeqCompactSpace (OnePoint X) := by
  refine seqCompact_iff.mpr fun K hc hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have := isCompact_iff_compactSpace.mp hk
  exact CoverGames.rothberger_seqCompact
    (CoverGames.Wins.of_closedEmbedding hc.isClosedEmbedding_subtypeVal h)

/-- In a c-space, one neighbourhood of a cluster point gives a convergent subsequence
whose limit is a specialisation of the cluster point. -/
theorem seqCompact_cspace [CSpace X] : SeqCompactSpace (OnePoint X) := by
  refine seqCompact_iff.mpr fun K hc hk ↦ ?_
  intro u hu
  obtain ⟨x, hx, hcl⟩ := hk.isCountablyCompact.seq_clusterPt u (Eventually.of_forall hu)
  obtain ⟨y, -, hy⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x (mem_univ _)
  rw [saturation_singleton_eq] at hy
  have aux {z : X} (hz : z ∈ interior {w | SpecLE y w}) : z ⤳ y :=
    specLE_iff_specializes.mp (show z ∈ {w | SpecLE y w} from interior_subset hz)
  obtain ⟨φ, hφ, hp⟩ := extraction_of_frequently_atTop
    (mapClusterPt_iff_frequently.mp hcl _ (isOpen_interior.mem_nhds hy))
  refine ⟨y, (aux hy).mem_closed hc hx, φ, hφ, tendsto_def.mpr fun V hv ↦ ?_⟩
  exact Eventually.of_forall fun n ↦
    (aux (hp n)).pure_le_nhds hv

end TopologyByExample.OnePointTests
