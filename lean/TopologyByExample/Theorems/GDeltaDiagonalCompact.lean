/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactSequenceTests
public import TopologyByExample.Theorems.PerfectDiagonal
public import TopologyByExample.Theorems.FilteredCompactSequences
import TopologyByExample.Theorems.LeafBundle027

/-!
# Compact intersections under a Gδ diagonal

Each compact subspace has a countable network, hence is hereditarily Lindelöf and
sequentially compact. Uniqueness of sequential limits then controls intersections
and gives well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactSequenceTests

variable {X : Type*} [TopologicalSpace X]

/-- Uniqueness of sequential limits keeps successive extractions in the intersection. -/
theorem inter [UniqueSequentialLimitsSpace X] {A B : Set X}
    (ha : IsSeqCompact A) (hb : IsSeqCompact B) : IsSeqCompact (A ∩ B) := by
  intro u hu
  obtain ⟨a, ha', φ, hp, ht⟩ := ha (x := u) fun n ↦ (hu n).1
  obtain ⟨b, hb', ψ, hq, ht'⟩ := hb (x := u ∘ φ) fun n ↦ (hu (φ n)).2
  have e : a = b := UniqueSequentialLimitsSpace.eq_of_tendsto (ht.comp hq.tendsto_atTop) ht'
  subst b
  exact ⟨a, ⟨ha', hb'⟩, φ ∘ ψ, hp.comp hq, ht'⟩

/-- Each compact subspace of a space with a Gδ diagonal is sequentially compact. -/
theorem seqCompact_of_diagonal (hd : IsGδ (diagonal X)) (K : Set X) (hk : IsCompact K) :
    IsSeqCompact K := by
  have := GDeltaSpace.network_of_compact_diagonal hd hk
  have := CountableNetwork.hereditarilyLindelof (X := K)
  have := isCompact_iff_compactSpace.mp hk
  exact isSeqCompact_iff_seqCompactSpace.mpr SequenceLimits.compactHL

/-- A Gδ diagonal and uniqueness of sequential limits imply coherence. -/
theorem coherent_diagonal [UniqueSequentialLimitsSpace X] (hd : IsGδ (diagonal X)) :
    CoherentSpace X := by
  refine ⟨fun A B ha _ hb _ ↦ ?_⟩
  have := GDeltaSpace.network_of_compact_diagonal hd ha
  have := CountableNetwork.hereditarilyLindelof (X := A)
  have hl : IsLindelof (A ∩ B) := by
    have h := (HereditarilyLindelofSpace.isLindelof ((↑) ⁻¹' B : Set A)).image
      continuous_subtypeVal
    rwa [image_preimage_eq_inter_range, Subtype.range_coe, inter_comm] at h
  exact hl.isCompact (inter (seqCompact_of_diagonal hd A ha)
    (seqCompact_of_diagonal hd B hb)).isCountablyCompact

/-- A Gδ diagonal and uniqueness of sequential limits imply well-filteredness. -/
theorem wellFiltered_diagonal {X : Type*} [TopologicalSpace X] [UniqueSequentialLimitsSpace X]
    (hd : IsGδ (diagonal X)) : WellFilteredSpace X :=
  wellFiltered_of_US (fun x ↦ hd.preimage (continuous_id.prodMk (continuous_const (y := x))))
    (seqCompact_of_diagonal hd)

end TopologyByExample.CompactSequenceTests
