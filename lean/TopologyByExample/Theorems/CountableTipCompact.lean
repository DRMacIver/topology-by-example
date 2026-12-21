/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTip
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Compact sets after adjoining a cocountable point

The trace of a compact set on the original sequential Hausdorff space is closed.
Testing on a convergent sequence together with its limit suffices, since the
image of this countable closed set remains closed after adjoining the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountableTip

variable {X : Type} [TopologicalSpace X] {K : Set (Space X)}

private theorem compact_trace_inter (hk : IsCompact K) {C : Set X} (hc : IsClosed C)
    (hcnt : C.Countable) : IsCompact (old ⁻¹' K ∩ C) := by
  have h : IsClosed (old '' C) := by
    apply isOpen_compl_iff.mp
    rw [isOpen_iff, preimage_compl, preimage_image_eq _ old_injective, compl_compl]
    exact ⟨hc.isOpen_compl, fun _ ↦ hcnt⟩
  rw [old_embedding.isEmbedding.isCompact_iff, image_preimage_inter]
  exact hk.inter_right h

variable [T2Space X] [SequentialSpace X]

/-- Every compact set has closed trace on the original space. -/
theorem isClosed_preimage_old (hk : IsCompact K) : IsClosed (old ⁻¹' K) := by
  refine IsSeqClosed.isClosed fun u x hu ht ↦ ?_
  have h := compact_trace_inter hk ht.isCompact_insert_range.isClosed
    ((countable_range u).insert x)
  exact (h.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦
    ⟨hu n, Or.inr (mem_range_self n)⟩)).1

private theorem isClosed_insert_tip (hk : IsCompact K) : IsClosed (insert tip K) := by
  apply isOpen_compl_iff.mp
  have he : old ⁻¹' insert tip K = old ⁻¹' K := by ext; simp
  rw [isOpen_iff, preimage_compl, he]
  exact ⟨(isClosed_preimage_old hk).isOpen_compl, fun h ↦ (h (mem_insert _ _)).elim⟩

/-- The intersection of any two compact sets is compact. -/
theorem coherent : CoherentSpace (Space X) where
  isCompact_inter K L hk _ hl _ := by
    by_cases h : tip ∈ K
    · have hc := isClosed_insert_tip hk
      rw [insert_eq_of_mem h] at hc
      exact hl.inter_left hc
    · have he : K ∩ insert tip L = K ∩ L := by
        ext z
        by_cases hz : z = tip
        · simp [hz, h]
        · simp [hz]
      rw [← he]
      exact hk.inter_right (isClosed_insert_tip hl)

/-- For a Lindelöf base the trace of a compact set is itself compact. -/
theorem isCompact_preimage_old [LindelofSpace X] (hk : IsCompact K) :
    IsCompact (old ⁻¹' K) := by
  have hc := isClosed_preimage_old hk
  apply hc.isLindelof.isCompact
  refine IsCountablyCompact.of_seq_clusterPt fun u hu ↦ ?_
  by_contra h
  have hr : IsClosed (range u) := by
    apply isClosed_range_of_not_tendsto
    intro x φ hφ ht
    exact h ⟨x, hc.mem_of_tendsto ht (hφ.tendsto_atTop.eventually hu),
      ht.mapClusterPt.of_comp hφ.tendsto_atTop⟩
  have ht := compact_trace_inter hk hr (countable_range u)
  obtain ⟨x, hx, hx'⟩ := ht.isCountablyCompact.seq_clusterPt u
    (hu.mono fun n hn ↦ ⟨hn, mem_range_self n⟩)
  exact h ⟨x, hx.1, hx'⟩

end TopologyByExample.CountableTip
