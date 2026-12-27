/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervalRegions
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Sequences

/-!
# Connectedness and paths in regions with ultrafilter endpoints

The ordinary trace is dense, and each missing ordinary point separates
the parts of the region to its left and right. Every ultrafilter point
is a singleton path component, since a path cannot approach it without
being locally constant there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterIntervals

open Space

variable {U : Set ℝ} {x : ℝ} {s : Bool} {p : StoneCechRemainder}

/-- Both fibres above every point of the trace belong to the region. -/
theorem tip_mem_fill (ho : IsOpen U) (hx : x ∈ U) : tip x s p ∈ fill U := by
  obtain ⟨a, b, h, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
  exact segment_subset_fill (h.1.trans h.2) hs (tip_mem_segment.mpr (Or.inl h))

/-- The ordinary line is dense. Each patch contains a band meeting the line. -/
theorem dense_line : DenseRange line := by
  intro y
  apply mem_closure_iff.mpr
  intro W hw hy
  cases y with
  | line x => exact ⟨line x, hy, x, rfl⟩
  | tip x s p =>
    obtain ⟨A, ha, hs⟩ := patch_subset hw hy
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem ha
    obtain ⟨z, hz⟩ := nonempty_Ioo.mpr (lo_lt_hi x s n)
    exact ⟨line z, hs (Or.inr (mem_iUnion₂.mpr ⟨n, hn, line_mem_segment.mpr hz⟩)), z, rfl⟩

/-- The dense line is sequentially closed. -/
theorem isSeqClosed_line : IsSeqClosed (range line) := by
  rintro u (x | ⟨x, s, p⟩) h hu
  · exact ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := (eventually_tip hu).exists
  obtain ⟨t, ht⟩ := h n
  cases ht.trans hn

/-- Every path from an ultrafilter point has that same endpoint. -/
theorem eq_of_joined_tip {y : Space} (h : Joined (tip x s p) y) : y = tip x s p := by
  obtain ⟨f⟩ := h
  have hc : IsSeqClosed ({tip x s p}ᶜ : Set Space) := by
    intro u z hu ht hz
    obtain rfl : z = tip x s p := hz
    obtain ⟨n, hn⟩ := (eventually_tip ht).exists
    exact hu n hn
  have ho : IsClopen (f ⁻¹' {tip x s p}) :=
    ⟨isClosed_singleton.preimage f.continuous,
      isClosed_compl_iff.mp (hc.preimage f.continuous.seqContinuous).isClosed⟩
  have he := ho.eq_univ ⟨0, f.source⟩
  have hm : (1 : unitInterval) ∈ f ⁻¹' {tip x s p} := he.symm ▸ mem_univ _
  exact f.target.symm.trans hm

private theorem disjoint_sides (x : ℝ) : Disjoint (fill (Iio x)) (fill (Ioi x)) := by
  rw [Set.disjoint_left]
  rintro (t | ⟨t, _ | _, p⟩) hl hr
  · exact lt_asymm (show t < x from hl) hr
  · obtain ⟨a, ha, hs⟩ := hl
    obtain ⟨b, hb, hu⟩ := hr
    obtain ⟨z, hz, h⟩ := exists_between (max_lt ha hb)
    obtain ⟨ha', hb'⟩ := max_lt_iff.mp hz
    exact lt_asymm (hs ⟨ha', h⟩) (hu ⟨hb', h⟩)
  obtain ⟨a, ha, hs⟩ := hl
  obtain ⟨b, hb, hu⟩ := hr
  obtain ⟨z, hz, h⟩ := exists_between (lt_min ha hb)
  obtain ⟨ha', hb'⟩ := lt_min_iff.mp h
  exact lt_asymm (hs ⟨hz, ha'⟩) (hu ⟨hz, hb'⟩)

private theorem cover_sides (hx : x ∉ U) : fill U ⊆ fill (Iio x) ∪ fill (Ioi x) := by
  rintro (t | ⟨t, _ | _, p⟩) ht
  · exact lt_or_gt_of_ne fun h ↦ hx (h ▸ (show t ∈ U from ht))
  · obtain ⟨a, ha, _⟩ := ht
    rcases le_or_gt t x with h | h
    · exact Or.inl ⟨a, ha, fun _ hz ↦ hz.2.trans_le h⟩
    exact Or.inr ⟨x, h, Ioo_subset_Ioi_self⟩
  obtain ⟨a, ha, _⟩ := ht
  rcases le_or_gt x t with h | h
  · exact Or.inr ⟨a, ha, fun _ hz ↦ h.trans_lt hz.1⟩
  exact Or.inl ⟨x, h, Ioo_subset_Iio_self⟩

namespace Domain

variable (D : Domain)

/-- A region is connected precisely when the ordinary trace is order-convex. -/
theorem connectedSpace_iff : ConnectedSpace D.Region ↔ D.carrier.OrdConnected := by
  rw [← isConnected_iff_connectedSpace]
  constructor
  · intro h
    apply ordConnected_iff.mpr
    rintro a ha b hb _ x ⟨ha', hb'⟩
    by_contra hx
    have hal := lt_of_le_of_ne ha' fun e ↦ hx (e ▸ ha)
    have hbr := lt_of_le_of_ne hb' fun e ↦ hx (e.symm ▸ hb)
    obtain ⟨y, _, hy, hy'⟩ := h.2 _ _ (isOpen_fill isOpen_Iio) (isOpen_fill isOpen_Ioi)
      (cover_sides hx) ⟨line a, ha, hal⟩ ⟨line b, hb, hbr⟩
    exact Set.disjoint_left.mp (disjoint_sides x) hy hy'
  intro h
  have h' : IsConnected D.carrier := ⟨D.nonempty, isPreconnected_iff_ordConnected.mpr h⟩
  apply (h'.image line embedding_line.continuous.continuousOn).subset_closure
  · rintro _ ⟨x, hx, rfl⟩
    exact hx
  intro y hy
  refine closure_mono ?_ ((isOpen_fill D.isOpen).closure_inter ⟨dense_line y, hy⟩)
  rintro _ ⟨⟨z, rfl⟩, hz⟩
  exact ⟨z, hz, rfl⟩

/-- The separable ordinary line is dense, and every region is open. -/
theorem separableSpace : SeparableSpace D.Region := by
  let : SeparableSpace Space := dense_line.separableSpace embedding_line.continuous
  exact (isOpen_fill D.isOpen).isOpenEmbedding_subtypeVal.separableSpace

/-- The ordinary trace in every region is dense, proper and sequentially closed. -/
theorem not_sequentialSpace : ¬ SequentialSpace D.Region := by
  intro h
  have hd := (show Dense (range line) from dense_line).preimage
    (isOpen_fill D.isOpen).isOpenEmbedding_subtypeVal.isOpenMap
  have hc : IsClosed ((Subtype.val : D.Region → Space) ⁻¹' range line) :=
    (isSeqClosed_line.preimage continuous_subtypeVal.seqContinuous).isClosed
  obtain ⟨x, hx⟩ := D.nonempty
  obtain ⟨p⟩ := (inferInstance : Nonempty StoneCechRemainder)
  let t : D.Region := ⟨tip x true p, tip_mem_fill D.isOpen hx⟩
  obtain ⟨_, he⟩ := closure_minimal Subset.rfl hc (hd t)
  cases he

/-- The trace is nonempty and every ultrafilter point is a singleton path component. -/
theorem not_pathConnectedSpace : ¬ PathConnectedSpace D.Region := by
  intro h
  obtain ⟨x, hx⟩ := D.nonempty
  obtain ⟨p⟩ := (inferInstance : Nonempty StoneCechRemainder)
  have hj := (h.joined ⟨tip x true p, tip_mem_fill D.isOpen hx⟩
    ⟨line x, hx⟩).map continuous_subtypeVal
  cases eq_of_joined_tip hj

end Domain

end TopologyByExample.UltrafilterIntervals
