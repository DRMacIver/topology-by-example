/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCarrierBound
public import TopologyByExample.Theorems.StronglyKCTests
public import TopologyByExample.Theorems.SequenceCompactness
import TopologyByExample.Theorems.SmallCountablyCompactSets
import TopologyByExample.Theorems.CompactGDeltaBounds
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.CompactNoSequences

/-!
# Consequences of the carrier bound for strongly KC spaces

If the continuum is smaller than two to the tower number, the compact
subspaces of a strongly KC space are sequentially compact, regardless
of their size. It suffices to cover the range of one sequence at a time
by a small countably compact subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.CompactSplitting

universe u

variable {X : Type u} [TopologicalSpace X]


/-- The strict power gap at the first uncountable cardinal suffices. -/
theorem gap_of_power (hp : ¬(2 : Cardinal.{0}) ^ aleph 1 = 𝔠) : 𝔠 < 2 ^ towerNumber := by
  have hl : 𝔠 ≤ (2 : Cardinal.{0}) ^ aleph 1 := by
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero aleph0_lt_aleph_one.le
  exact (lt_of_le_of_ne hl (Ne.symm hp)).trans_le
    (power_le_power_left two_ne_zero aleph_one_le_towerNumber)

/-- All compact subspaces are sequentially compact below the cardinal bound. -/
theorem small (hs : #X < 2 ^ lift.{u, 0} towerNumber) (K : Set X) (hk : IsCompact K) :
    SeqCompactSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact tower_sequential ((mk_le_of_injective Subtype.val_injective).trans_lt hs)

/-- Total countable compactness suffices below the bound. -/
theorem total (ht : TotallyCountablyCompactSpace X) (hs : #X < 2 ^ lift.{u, 0} towerNumber) :
    SeqCompactSpace X :=
  (TotallyCountablyCompactSpace.iff_seqCompact_of_compact_subspaces (small hs)).mp ht

/-- Below the bound every infinite compact set contains an injective convergent sequence. -/
theorem anti (hs : #X < 2 ^ lift.{u, 0} towerNumber)
    (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompact_of_compact_seqCompact_of_no_sequence (small hs) hn

omit [TopologicalSpace X] in
/-- The lifted strict inequality when the tower number reaches the continuum. -/
theorem bound_of_tower (ht : towerNumber = 𝔠) (hs : #X < 2 ^ 𝔠) :
    #X < 2 ^ lift.{u, 0} towerNumber := by rwa [ht, lift_continuum]

omit [TopologicalSpace X] in
/-- The lifted strict inequality under the cardinal gap. -/
theorem bound_of_gap (hg : 𝔠 < 2 ^ towerNumber) (hs : CardinalityAtMostContinuum X) :
    #X < 2 ^ lift.{u, 0} towerNumber := by
  have hg' : lift.{u, 0} 𝔠 < lift.{u, 0} (2 ^ towerNumber) := lift_lt.mpr hg
  rw [lift_continuum, lift_power, lift_ofNat] at hg'
  exact lt_of_le_of_lt hs hg'

/-- With Gδ points it suffices to apply the cardinal bound within compact sets. -/
theorem small_gdelta (hp : ∀ x : X, IsGδ ({x} : Set X)) (hg : 𝔠 < 2 ^ towerNumber)
    (K : Set X) (hk : IsCompact K) : SeqCompactSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact tower_sequential (bound_of_gap hg (CompactGDelta.cardinal_le
    (gdeltaPoints_of_injective continuous_subtypeVal Subtype.val_injective hp)))

/-- Total countable compactness and Gδ points, with no size restriction on the whole space. -/
theorem total_gdelta (ht : TotallyCountablyCompactSpace X) (hp : ∀ x : X, IsGδ ({x} : Set X))
    (hg : 𝔠 < 2 ^ towerNumber) : SeqCompactSpace X :=
  (TotallyCountablyCompactSpace.iff_seqCompact_of_compact_subspaces (small_gdelta hp hg)).mp ht

/-- With Gδ points the absence of injective convergent sequences forces anticompactness. -/
theorem anti_gdelta (hp : ∀ x : X, IsGδ ({x} : Set X))
    (hn : ¬ HasNontrivialConvergentSequence X) (hg : 𝔠 < 2 ^ towerNumber) :
    AnticompactSpace X :=
  anticompact_of_compact_seqCompact_of_no_sequence (small_gdelta hp hg) hn

/-- The tower number equal to the continuum supplies the gap by Cantor's theorem. -/
theorem gap_of_tower (ht : towerNumber = 𝔠) : 𝔠 < 2 ^ towerNumber := by
  rw [ht]
  exact cantor _

variable [StronglyKCSpace X]

/-- Countably compact hulls of individual sequences now suffice. -/
theorem seqCompact_of_strongKC [CompactSpace X] (hg : 𝔠 < 2 ^ towerNumber) :
    SeqCompactSpace X := by
  refine ⟨fun {u} _ ↦ ?_⟩
  obtain ⟨B, hsub, -, hc, hsize⟩ := exists_isCountablyCompact_mk_le
    isCompact_univ.isCountablyCompact (countable_range u) (subset_univ _)
  have : CompactSpace B := isCompact_iff_compactSpace.mp (StronglyKCSpace.out _ hc).isCompact
  have hB : SeqCompactSpace B := tower_sequential (bound_of_gap hg hsize)
  obtain ⟨x, -, h⟩ := (isSeqCompact_iff_seqCompactSpace.mpr hB)
    (x := u) fun n ↦ hsub (mem_range_self n)
  exact ⟨x, mem_univ _, h⟩

/-- Strong KC also suffices with total countable compactness. -/
theorem total_strongKC (ht : TotallyCountablyCompactSpace X) (hg : 𝔠 < 2 ^ towerNumber) :
    SeqCompactSpace X := by
  refine (TotallyCountablyCompactSpace.iff_seqCompact_of_compact_subspaces ?_).mp ht
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : StronglyKCSpace K := stronglyKC_of_embedding IsEmbedding.subtypeVal
  exact seqCompact_of_strongKC hg

/-- Sequentiality of compactly coherent strongly KC spaces under the cardinal gap. -/
theorem sequential_of_strongKC [CompactlyCoherentSpace X] (hg : 𝔠 < 2 ^ towerNumber) :
    SequentialSpace X := by
  refine StronglyKCSpace.sequential_of_compact_tests fun K hk ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : StronglyKCSpace K := stronglyKC_of_embedding IsEmbedding.subtypeVal
  exact seqCompact_of_strongKC hg

end TopologyByExample.CompactSplitting
