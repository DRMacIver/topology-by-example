/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneCoverStrict
public import TopologyByExample.Theorems.AlphaSpreadGame
public import TopologyByExample.Theorems.AlphaParacompact
public import TopologyByExample.Theorems.NodecParacompact
import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.R1CompactTests
import TopologyByExample.Theorems.CountablyParacompactRelative
import TopologyByExample.Theorems.NodecCompact

/-!
# Compact tests for selection in nodec spaces

A compact nodec space is hereditarily paracompact. Under either of two
separation hypotheses this gives strict Fréchet selection and α₁ on all
compact tests. For the strategic variant, countable paracompactness
suffices because every countably compact nodec space is compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open CoverGames KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- A countably paracompact space in which every closed countably
compact set is compact admits the compact tests in the k-Menger game. -/
theorem game_of_closed_countable [CountablyParacompactSpace X] [Space .four X] {k : Kind}
    (h : Wins .compact .fin .history X)
    (hc : ∀ K : Set X, IsClosed K → IsCountablyCompact K → IsCompact K)
    (hK : ∀ K : Set X, IsCompact K → Space k K) : Space k X := by
  refine of_compact_tails ?_ hK
  intro x s hs
  obtain ⟨V, hv, hx, ha⟩ := relative_absorption h x
  exact ⟨closure V, hc _ isClosed_closure hv.isCountablyCompact_closure,
    subset_closure (hx (mem_saturation_singleton x)),
    fun n ↦ (ha _ (hs n)).subset (sdiff_subset_sdiff_right subset_closure)⟩

/-- The compact tests for α₁ and strict Fréchet selection both hold. -/
theorem compact_nodec_selection (hd : NodecSpace X)
    (hs : R1Space X ∨ CompactTests.KOneHausdorff X) (K : Set X) (hk : IsCompact K) :
    Space .one K ∧ StrictlyFrechetUrysohn K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : HereditarilyParacompactSpace K :=
    (hd.of_isEmbedding IsEmbedding.subtypeVal).hereditarilyParacompact
  have : R1Space K := by
    rcases hs with hr | hh
    · infer_instance
    have := CompactTests.KOneHausdorff.out K hk
    infer_instance
  have : FrechetUrysohnSpace K := by
    have := t2Space_iff_r1Space.mpr (inferInstance : R1Space K)
    have := compactSpace_iff.mpr (inferInstance : CompactSpace K)
    have := hereditarilyParacompactSpace_iff.mpr (inferInstance : HereditarilyParacompactSpace K)
    exact frechetUrysohnSpace_iff.mp
      CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
  have ht : PointwiseCountableType K := fun y ↦
    ⟨univ, mem_univ y, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩
  obtain ⟨ha, hf⟩ := selection_of_paracompact_type ht
  exact ⟨ha, hf CompactHausdorff.sequential_countablyTight⟩

/-- Sequentiality follows by checking closedness on the compact subspaces. -/
theorem sequential_of_nodec [CompactlyCoherentSpace X] (hd : NodecSpace X)
    (hs : R1Space X ∨ CompactTests.KOneHausdorff X) : SequentialSpace X := by
  constructor
  intro A ha
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  have := (compact_nodec_selection hd hs K hk).2.frechet
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

/-- The first α-property needs no ambient compact coherence. -/
theorem one_of_nodec_type (hd : NodecSpace X) (hs : R1Space X ∨ CompactTests.KOneHausdorff X)
    (ht : PointwiseCountableType X) : Space .one X :=
  of_pointwise_compact ht fun K hk ↦ (compact_nodec_selection hd hs K hk).1

/-- Strict Fréchet selection requires the compact test for closedness,
automatic under the first separation hypothesis. -/
theorem strict_of_nodec_type (hd : NodecSpace X)
    (hs : R1Space X ∨ CompactTests.KOneHausdorff X ∧ CompactlyCoherentSpace X)
    (ht : PointwiseCountableType X) : StrictlyFrechetUrysohn X := by
  have : CompactlyCoherentSpace X := hs.elim (fun _ ↦ ht.coherent_of_r1) And.right
  exact strict_of_pointwise_compact ht fun K hk ↦
    (compact_nodec_selection hd (hs.imp_right And.left) K hk).2

/-- A k-Menger strategy combined with α₄ allows the same compact test. -/
theorem one_of_nodec_game [CountablyParacompactSpace X] [Space .four X]
    (hd : NodecSpace X) (hs : R1Space X ∨ CompactTests.KOneHausdorff X)
    (h : Wins .compact .fin .history X) : Space .one X := by
  refine game_of_closed_countable h ?_ fun K hk ↦ (compact_nodec_selection hd hs K hk).1
  intro K _ hk
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp hk
  exact isCompact_iff_compactSpace.mpr (hd.of_isEmbedding .subtypeVal).compact

end TopologyByExample.Alpha
