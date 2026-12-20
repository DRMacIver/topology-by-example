/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGDeltaBounds
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.AlephOneSequences
import TopologyByExample.Theorems.Compactness

/-!
# Compact intersections in spaces with Gδ points under CH

Under the continuum hypothesis each compact subspace has size at most
aleph one, so admits convergent subsequences. Uniqueness of sequential
limits gives countable compactness of an intersection of two such sets.
The countably compact subspace theorem then gives compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.CompactGDelta

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Under CH a compact space with Gδ points is sequentially compact. -/
theorem seqCompact_ch [CompactSpace X]
    (ch : continuum.{0} = aleph 1) (hg : ∀ x : X, IsGδ ({x} : Set X)) : SeqCompactSpace X := by
  have he : continuum.{u} = aleph 1 := by
    simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using congrArg lift.{u, 0} ch
  rcases ((cardinal_le hg).trans_eq he).eq_or_lt with h | h
  · exact SequenceLimits.seqCompact_of_alephOne h
  have : Countable X := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
  exact seqCompactSpace_of_compactSpace_of_countable

private theorem subspace (hg : ∀ x : X, IsGδ ({x} : Set X)) (K : Set X)
    (x : K) : IsGδ ({x} : Set K) := by
  have he : (Subtype.val : K → X) ⁻¹' {x.val} = {x} := by
    ext y
    exact Subtype.val_injective.eq_iff
  rw [← he]
  exact (hg x).preimage continuous_subtypeVal

/-- In spaces with unique sequential limits, two sequentially compact sets
have sequentially compact intersection. -/
theorem seqCompact_inter [UniqueSequentialLimitsSpace X] {K L : Set X}
    (hk : IsSeqCompact K) (hl : IsSeqCompact L) : IsSeqCompact (K ∩ L) := by
  intro f hf
  obtain ⟨x, hx, a, ha, ht⟩ := hk (fun n ↦ (hf n).1)
  obtain ⟨y, hy, b, hb, hu⟩ := hl (fun n ↦ (hf (a n)).2)
  have he : x = y := UniqueSequentialLimitsSpace.eq_of_tendsto (ht.comp hb.tendsto_atTop) hu
  exact ⟨y, ⟨he ▸ hx, hy⟩, a ∘ b, ha.comp hb, hu⟩

/-- Compact sets are closed under binary intersection under CH, given Gδ
points and uniqueness of sequential limits. -/
theorem coherent_ch [UniqueSequentialLimitsSpace X]
    (ch : continuum.{0} = aleph 1) (hg : ∀ x : X, IsGδ ({x} : Set X)) : CoherentSpace X := by
  have seq (A : Set X) (ha : IsCompact A) : IsSeqCompact A := by
    have := isCompact_iff_compactSpace.mp ha
    exact isSeqCompact_iff_seqCompactSpace.mpr (seqCompact_ch ch (subspace hg A))
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  have := isCompact_iff_compactSpace.mp hk
  have he : (Subtype.val : K → X) '' (Subtype.val ⁻¹' L) = K ∩ L := by
    rw [image_preimage_eq_inter_range, Subtype.range_coe, inter_comm]
  have hc := (seqCompact_inter (seq K hk) (seq L hl)).isCountablyCompact
  rw [← he, ← Subtype.isCountablyCompact_iff] at hc
  rw [← he, ← Subtype.isCompact_iff]
  exact compact_of_countablyCompact (subspace hg K) hc

end TopologyByExample.CompactGDelta
