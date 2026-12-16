/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# The countable ordinals with an endpoint approached along isolated points

Every sequence is contained in a compact initial interval together with
the new point. Each compact subspace has bounded ordinal part, so it sees
the endpoint as an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- An endpoint with a basis of tails of isolated ordinals. -/
inductive IsolatedEnd
  | ord (a : OmegaOne)
  | top

namespace IsolatedEnd

instance : Nonempty IsolatedEnd := ⟨top⟩
instance : Nontrivial IsolatedEnd := ⟨top, ord ⊥, by simp⟩

instance : TopologicalSpace IsolatedEnd where
  IsOpen U := IsOpen (ord ⁻¹' U) ∧
    (top ∈ U → ∃ a, ∀ b > a, IsOpen ({b} : Set OmegaOne) → ord b ∈ U)
  isOpen_univ := ⟨by simp, fun _ ↦ ⟨⊥, by simp⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hu.2 h.1
    obtain ⟨b, hb⟩ := hv.2 h.2
    exact ⟨max a b, fun c hc ho ↦
      ⟨ha c ((le_max_left _ _).trans_lt hc) ho, hb c ((le_max_right _ _).trans_lt hc) ho⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨U, hu, ht⟩
      obtain ⟨a, ha⟩ := (hs U hu).2 ht
      exact ⟨a, fun b hb ho ↦ subset_sUnion_of_mem hu (ha b hb ho)⟩

private theorem inj : Function.Injective ord := fun _ _ ↦ ord.inj

private theorem embedding : IsOpenEmbedding ord := by
  have ho : IsOpenMap ord := by
    intro U hu
    refine ⟨by rwa [preimage_image_eq _ inj], ?_⟩
    simp
  exact .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) inj ho

private def hood (a : OmegaOne) :=
  insert top (ord '' {b | a < b ∧ IsOpen ({b} : Set OmegaOne)})

private theorem mem_hood {a b} :
    ord b ∈ hood a ↔ a < b ∧ IsOpen ({b} : Set OmegaOne) := by simp [hood]

private theorem open_hood (a) : IsOpen (hood a) := by
  refine ⟨?_, fun _ ↦ ⟨a, fun _ hb ho ↦ mem_hood.mpr ⟨hb, ho⟩⟩⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  exact ⟨{x}, singleton_subset_iff.mpr hx, (mem_hood.mp hx).2, rfl⟩

private theorem sep (a) : SeparatedNhds {ord a} {top} := by
  refine ⟨_, _, embedding.isOpenMap _ (OmegaOne.isOpen_Iic a), open_hood a,
    singleton_subset_iff.mpr (mem_image_of_mem ord self_mem_Iic), singleton_subset_iff.mpr
      (mem_insert _ _), disjoint_left.mpr ?_⟩
  rintro _ ⟨b, hb, rfl⟩ h
  exact (mem_hood.mp h).1.not_ge hb

instance : T2Space IsolatedEnd where
  t2 := by
    rintro (a | _) (b | _) h
    · obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation (show a ≠ b from
        fun he ↦ h (congrArg ord he))
      exact ⟨_, _, embedding.isOpenMap U hu, embedding.isOpenMap V hv, mem_image_of_mem _ ha,
        mem_image_of_mem _ hb, disjoint_image_of_injective inj hd⟩
    · obtain ⟨_, _, hu, hv, ha, hb, hd⟩ := sep a
      exact ⟨_, _, hu, hv, ha rfl, hb rfl, hd⟩
    · obtain ⟨_, _, hu, hv, ha, hb, hd⟩ := sep b
      exact ⟨_, _, hv, hu, hb rfl, ha rfl, hd.symm⟩
    · exact (h rfl).elim

private theorem bounded {S : Set IsolatedEnd} (hs : S.Countable) :
    ∃ a, S ⊆ insert top (ord '' Iic a) := by
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hs.preimage inj)
  refine ⟨a, ?_⟩
  rintro (b | _) hb
  · exact Or.inr ⟨b, ha hb, rfl⟩
  · exact Or.inl rfl

/-- Countable subsets have compact closure. -/
theorem omegaBounded (S : Set IsolatedEnd) (hs : S.Countable) : IsCompact (closure S) := by
  obtain ⟨a, ha⟩ := bounded hs
  have h := ((OmegaOne.isCompact_Iic a).image embedding.continuous).insert top
  exact h.of_isClosed_subset isClosed_closure (closure_minimal ha h.isClosed)

instance : SeqCompactSpace IsolatedEnd where
  isSeqCompact_univ := by
    intro x _
    obtain ⟨a, ha⟩ := bounded (countable_range x)
    by_cases h : ∃ᶠ n in atTop, x n ∈ ord '' Iic a
    · obtain ⟨z, _, φ, hm, ht⟩ := ((OmegaOne.isCompact_Iic a).isSeqCompact.image
        embedding.continuous.seqContinuous).subseq_of_frequently_in h
      exact ⟨z, trivial, φ, hm, ht⟩
    · refine ⟨top, trivial, id, strictMono_id, tendsto_const_nhds.congr' ?_⟩
      rw [not_frequently] at h
      filter_upwards [h] with n hn
      exact ((mem_insert_iff.mp (ha (mem_range_self n))).resolve_right hn).symm

private theorem compact_bounded {K : Set IsolatedEnd} (hk : IsCompact K) :
    BddAbove (ord ⁻¹' K) := by
  have hc : IsCompact (K ∩ (hood ⊥)ᶜ) := hk.inter_right (open_hood _).isClosed_compl
  have hr : K ∩ (hood ⊥)ᶜ ⊆ range ord := by
    rintro (b | _) hb
    · exact mem_range_self b
    · exact (hb.2 (mem_insert _ _)).elim
  have hp : IsCompact (ord ⁻¹' (K ∩ (hood ⊥)ᶜ)) := by
    rw [embedding.isEmbedding.isCompact_iff, image_preimage_eq_of_subset hr]
    exact hc
  obtain ⟨a, ha⟩ := hp.bddAbove
  have hclosed : IsClosed ((ord ⁻¹' K) ∩ Ioi a) :=
    (hk.isClosed.preimage embedding.continuous).inter (by
      simpa using (OmegaOne.isOpen_Iic a).isClosed_compl)
  have hb := OmegaOne.bddAbove_of_isClosed hclosed (by
    intro b h
    have hlt : a < b := h.2
    by_contra hn
    exact hlt.not_ge (ha (show b ∈ ord ⁻¹' (K ∩ (hood ⊥)ᶜ) from
      ⟨h.1, fun hu ↦ hn (mem_hood.mp hu).2⟩)))
  obtain ⟨b, hb⟩ := hb
  exact ⟨max a b, fun c hc ↦ (le_or_gt c a).elim (fun h ↦ h.trans (le_max_left _ _))
    fun h ↦ (hb (show c ∈ (ord ⁻¹' K) ∩ Ioi a from ⟨hc, h⟩)).trans (le_max_right _ _)⟩

/-- The singleton endpoint is open in every compact subspace but not globally. -/
theorem not_k1 : ¬CompactlyCoherentSpace IsolatedEnd := by
  intro h
  have ho : IsOpen {top} := by
    apply CompactlyCoherentSpace.isOpen_iff.mpr
    intro K hk
    obtain ⟨a, ha⟩ := compact_bounded hk
    have he : (Subtype.val : K → IsolatedEnd) ⁻¹' {top} = Subtype.val ⁻¹' hood a := by
      ext ⟨x, hx⟩
      cases x with
      | top => exact iff_of_true rfl (mem_insert _ _)
      | ord b =>
        exact iff_of_false (by simp) fun h ↦ (mem_hood.mp h).1.not_ge (ha hx)
    rw [he]
    exact (open_hood a).preimage continuous_subtypeVal
  obtain ⟨a, ha⟩ := ho.2 rfl
  have he : Ioi a ∩ Iic (Order.succ a) = {Order.succ a} := by
    ext b
    simp only [mem_inter_iff, mem_Ioi, mem_Iic, mem_singleton_iff]
    rw [← Order.succ_le_iff_of_not_isMax (not_isMax a), and_comm, le_antisymm_iff.symm]
  have hi : IsOpen (Ioi a ∩ Iic (Order.succ a)) :=
    isOpen_Ioi.inter (OmegaOne.isOpen_Iic (Order.succ a))
  rw [he] at hi
  have := ha _ (Order.lt_succ a) hi
  simp at this

end IsolatedEnd
end TopologyByExample
