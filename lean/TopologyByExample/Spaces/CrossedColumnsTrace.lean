/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.Spaces.CrossedColumns
public import TopologyByExample.Spaces.CrossedColumns

/-!
# Compactness away from the root tops

When columns are attached to a space, a compact set may contain infinitely many root
tops. Its trace on the columns is compact outside any open neighbourhood of all those
tops. This suffices for the finite-column argument and, once the root tops have been
covered separately, for coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CrossedColumns

variable {R : Type*}

open Label

/-- The top at which to attach the point with index `i`. -/
def anchor (i : R) : CrossedColumns R := mk (root (some i)) ⊤

/-- A compact set meets only finitely many attachment points. -/
theorem finite_anchors {K : Set (CrossedColumns R)} (hk : IsCompact K) :
    (K ∩ range anchor).Finite := by
  refine (((finite_cols hk).union (finite_extra hk)).image (fun p ↦ mk p ⊤)).subset ?_
  rintro _ ⟨hx, i, rfl⟩
  refine ⟨root (some i), ?_, rfl⟩
  by_cases h : root (some i) ∈ cols K
  · exact Or.inl h
  refine Or.inr ⟨hx, fun p hp h' ↦ ?_⟩
  rcases h' with rfl | hp'
  · exact h hp
  · exact hp'

/-- A trace that is compact outside every neighbourhood of the attachment points. -/
def CompactOffAnchors (K : Set (CrossedColumns R)) : Prop :=
  ∀ V, IsOpen V → range anchor ⊆ V → IsCompact (K \ V)

private theorem finite_cols_off {K : Set (CrossedColumns R)} (hk : CompactOffAnchors K) :
    (cols K).Finite := by
  by_contra hinf
  obtain ⟨S, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  choose a ha using show ∀ p ∈ S, ∃ a : OmegaOne, mk p a ∈ K from fun p hp ↦ hs hp
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hc.biUnion fun p hp ↦
    countable_singleton (a p hp))
  have hv := hk (test ∅ ∅ δ)
    (isOpen_test (fun _ h ↦ h.elim) (fun _ _ _ h ↦ h.elim)) (by
      rintro _ ⟨i, rfl⟩
      exact ⟨notMem_empty _, Or.inr (WithTop.coe_lt_top _)⟩)
  refine hi ((finite_cols hv).subset fun p hp ↦ ⟨a p hp, ha p hp, fun h ↦ ?_⟩)
  exact (h.2.resolve_left (notMem_empty _)).not_ge
    (WithTop.coe_le_coe.mpr (hδ (mem_iUnion₂.mpr ⟨p, hp, rfl⟩)))

private theorem finite_common {K L : Set (CrossedColumns R)}
    (hk : CompactOffAnchors K) (hl : CompactOffAnchors L)
    (h : ∀ p ∈ cols K, p ∉ cols L) : ((K ∩ L) \ range anchor).Finite := by
  by_contra hinf
  obtain ⟨A, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  let S := label '' A
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable ((hc.image label).image cap)
  let V := test ∅ S δ
  have ho : IsOpen V := isOpen_test (fun _ ht ↦ hδ (mem_image_of_mem _ ht))
    (fun _ hp ↦ hp.elim)
  have ha : range anchor ⊆ V := by
    rintro _ ⟨i, rfl⟩
    refine ⟨?_, Or.inr (WithTop.coe_lt_top _)⟩
    rintro ⟨⟨p, a⟩, hx, he⟩
    change p = root (some i) at he
    subst p
    cases a with
    | coe a => exact h _ ⟨a, (hs hx).1.1⟩ ⟨a, (hs hx).1.2⟩
    | top => exact (hs hx).2 (mem_range_self i)
  have hf := finite_inter_of_disjoint_cols (hk V ho ha) (hl V ho ha) (by
    rintro p ⟨a, ha⟩ ⟨b, hb⟩
    exact h p ⟨a, ha.1⟩ ⟨b, hb.1⟩)
  refine hi (hf.subset fun x hx ↦ ?_)
  have hn : x ∉ V := fun hv ↦ hv.1 (mem_image_of_mem _ hx)
  exact ⟨⟨(hs hx).1.1, hn⟩, (hs hx).1.2, hn⟩

private theorem CompactOffAnchors.diff {K V : Set (CrossedColumns R)}
    (h : CompactOffAnchors K) (ho : IsOpen V) : CompactOffAnchors (K \ V) := by
  intro U hu ha
  rw [sdiff_sdiff]
  exact h _ (ho.union hu) (ha.trans subset_union_right)

/-- After covering the common root tops, the remaining intersection is compact. -/
theorem isCompact_inter_off {K L W : Set (CrossedColumns R)}
    (hk : CompactOffAnchors K) (hl : CompactOffAnchors L)
    (sk : IsUpperSet K) (sl : IsUpperSet L) (hw : IsOpen W)
    (hf : (((K ∩ L) \ W) ∩ range anchor).Finite) :
    IsCompact ((K ∩ L) \ W) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  have hcols : (cols ((K ∩ L) \ W)).Finite :=
    (finite_cols_off hk).subset fun _ ⟨a, ha⟩ ↦ ⟨a, ha.1.1⟩
  obtain ⟨t, ht⟩ := cover_below hcols U ho hc
  let V := W ∪ ⋃ i ∈ t, U i
  have hv : IsOpen V := hw.union (isOpen_biUnion fun i _ ↦ ho i)
  have hdis : ∀ p ∈ cols (K \ V), p ∉ cols (L \ V) := by
    rintro p ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩
    rcases le_total a b with h | h
    · refine hb' (Or.inr (ht p b ⟨⟨sk ?_ ha, hb⟩, fun hn ↦ hb' (Or.inl hn)⟩))
      exact Or.inl ⟨rfl, WithTop.coe_le_coe.mpr h⟩
    · refine ha' (Or.inr (ht p a ⟨⟨ha, sl ?_ hb⟩, fun hn ↦ ha' (Or.inl hn)⟩))
      exact Or.inl ⟨rfl, WithTop.coe_le_coe.mpr h⟩
  have hfin : ((K ∩ L) \ V).Finite := by
    refine (hf.union (finite_common (hk.diff hv) (hl.diff hv) hdis)).subset ?_
    rintro x ⟨⟨hx, hy⟩, hn⟩
    by_cases ha : x ∈ range anchor
    · exact Or.inl ⟨⟨⟨hx, hy⟩, fun h ↦ hn (Or.inl h)⟩, ha⟩
    exact Or.inr ⟨⟨⟨hx, hn⟩, hy, hn⟩, ha⟩
  obtain ⟨s, hs⟩ := hfin.isCompact.elim_finite_subcover U ho
    (fun _ h ↦ hc ⟨h.1, fun h' ↦ h.2 (Or.inl h')⟩)
  refine ⟨t ∪ s, fun x hx ↦ ?_⟩
  by_cases h : x ∈ V
  · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (h.resolve_left hx.2)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hm⟩
  · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hs ⟨hx.1, h⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hm⟩

end TopologyByExample.CrossedColumns
