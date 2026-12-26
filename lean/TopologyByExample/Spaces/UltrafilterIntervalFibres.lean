/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervalConnected
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.Compactness

/-!
# Closed fibres and nonclosed compact intervals

Each region contains a closed copy of the Stone–Čech remainder of ℕ.
In contrast, every nonempty open subspace contains a compact interval
whose ordinary endpoints witness failure of closedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterIntervals

open Space StoneCechRemainder

/-- A whole fibre is closed. -/
theorem closed_fibre (x : ℝ) (s : Bool) : IsClosed (range (tip x s)) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  by_cases h : coord y = x
  · cases y with
    | line z =>
      change z = x at h
      subst z
      refine ⟨_, ?_, isOpen_ordinary (sub_lt_self x zero_lt_one) (lt_add_one x), mem_insert _ _⟩
      rintro _ hz ⟨q, rfl⟩
      exact (hz.resolve_left (by simp)).2 rfl
    | tip z t p =>
      change z = x at h
      subst z
      refine ⟨_, ?_, isOpen_patch x t univ, tip_mem_patch.mpr univ_mem⟩
      rintro _ (⟨q, _, hq⟩ | hq) ⟨r, rfl⟩
      · exact hy ⟨p, by rw [(Space.tip.inj hq).2.1]⟩
      obtain ⟨_, _, hm⟩ := mem_iUnion₂.mp hq
      exact coord_ne_of_mem_band hm rfl
  refine ⟨coord ⁻¹' {x}ᶜ, ?_, isClosed_singleton.isOpen_compl.preimage continuous_coord, h⟩
  rintro _ hz ⟨q, rfl⟩
  exact hz rfl

/-- Every nonempty open subspace contains a compact set that is not closed. -/
theorem not_kc_open {Z : Type*} [TopologicalSpace Z] [Nonempty Z]
    {f : Z → Space} (hf : IsOpenEmbedding f) : ¬ KCSpace Z := by
  intro h
  obtain ⟨_, hx, x, rfl⟩ := (show Dense (range line) from dense_line).inter_open_nonempty
    (range f) hf.isOpen_range (range_nonempty f)
  obtain ⟨u, hu, v, hv, hs⟩ := ordinary_subset hf.isOpen_range hx
  obtain ⟨a, hxa, hav⟩ := exists_between hv
  obtain ⟨b, hab, hb⟩ := exists_between hav
  have sub : segment a b ⊆ range f := by
    intro y hy
    exact hs (Or.inr ⟨segment_mono (hu.trans hxa).le hb.le hab hy,
      (hxa.trans_le (coord_mem hab hy).1).ne'⟩)
  have ha : line a ∈ range f :=
    hs (Or.inr ⟨line_mem_segment.mpr ⟨hu.trans hxa, hav⟩, hxa.ne'⟩)
  have hc := hf.isInducing.isCompact_preimage' (compact_segment hab) sub
  obtain ⟨C, hC, he⟩ := hf.isInducing.isClosed_iff.mp (h.isClosed_of_isCompact _ hc)
  have si : Ioo a b ⊆ line ⁻¹' C := by
    intro z hz
    have hm := line_mem_segment.mpr hz
    obtain ⟨t, ht⟩ := sub hm
    have ht' : t ∈ f ⁻¹' C := by rw [he]; exact show f t ∈ segment a b from ht.symm ▸ hm
    exact show line z ∈ C from ht ▸ (show f t ∈ C from ht')
  have ht := closure_minimal si (hC.preimage embedding_line.continuous)
  rw [closure_Ioo hab.ne] at ht
  obtain ⟨z, hz⟩ := ha
  have hz' : z ∈ f ⁻¹' C := show f z ∈ C from hz.symm ▸ ht (left_mem_Icc.mpr hab.le)
  rw [he, mem_preimage, hz] at hz'
  exact lt_irrefl a (line_mem_segment.mp hz').1

namespace Domain

variable (D : Domain)

/-- A closed subspace of every region is homeomorphic to the free ultrafilters. -/
theorem closed_remainder :
    ∃ f : StoneCechRemainder → D.Region, IsClosedEmbedding f := by
  obtain ⟨x, hx⟩ := D.nonempty
  have hs (p) : tip x true p ∈ fill D.carrier := tip_mem_fill D.isOpen hx
  refine ⟨_, (embedding_tip x true).codRestrict _ hs, ?_⟩
  rw [range_codRestrict]
  exact (closed_fibre x true).preimage continuous_subtypeVal

/-- The remainder already contains a copy of the full compactification. -/
theorem containsBetaNat : ContainsBetaNat D.Region := by
  obtain ⟨f, hf⟩ := D.closed_remainder
  exact ⟨⟨_, hf.isEmbedding.comp isClosedEmbedding_betaEmbedding.isEmbedding⟩⟩

/-- The closed fibre prevents sequential compactness. -/
theorem not_seqCompactSpace : ¬ SeqCompactSpace D.Region := by
  intro h
  obtain ⟨_, hf⟩ := D.closed_remainder
  exact StoneCechRemainder.not_seqCompactSpace hf.seqCompactSpace

/-- Every region contains a nonclosed compact interval. -/
theorem not_kcSpace : ¬ KCSpace D.Region := by
  obtain ⟨x, hx⟩ := D.nonempty
  have : Nonempty D.Region := ⟨⟨line x, hx⟩⟩
  exact not_kc_open (isOpen_fill D.isOpen).isOpenEmbedding_subtypeVal

/-- No point can have a Hausdorff neighbourhood. -/
theorem not_locallyHausdorffSpace : ¬ LocallyHausdorffSpace D.Region := by
  intro h
  obtain ⟨x, hx⟩ := D.nonempty
  obtain ⟨S, hs, ht⟩ := h.out ⟨line x, hx⟩
  obtain ⟨V, hv, ho, hx'⟩ := mem_nhds_iff.mp hs
  have : Nonempty V := ⟨⟨_, hx'⟩⟩
  have : T2Space V := (IsEmbedding.codRestrict IsEmbedding.subtypeVal S
    (fun v : V ↦ hv v.property)).t2Space
  exact not_kc_open ((isOpen_fill D.isOpen).isOpenEmbedding_subtypeVal.comp
    ho.isOpenEmbedding_subtypeVal) kcSpace_of_t2Space

end Domain

end TopologyByExample.UltrafilterIntervals
