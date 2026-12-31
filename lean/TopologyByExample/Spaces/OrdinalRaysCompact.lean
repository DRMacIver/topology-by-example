/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Spaces.OrdinalRays

/-!
# Compact tails and compact intersections in coarsenings of the ordinals

A closed set for the order topology is compact in the coarsening if it
contains a point all of whose neighbourhoods contain a final segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OrdinalRays

open Set Filter Topology

variable {B : Set OmegaOne}

instance (B : Set OmegaOne) : T1Space (Space B) :=
  letI := unique B
  t1Space_of_uniqueSequentialLimitsSpace

theorem compact {K : Set (Space B)} (hk : IsClosed (point B ⁻¹' K)) {x : OmegaOne}
    (hx : point B x ∈ K) (hxB : x ∉ B) : IsCompact K := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hu
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu hx)
  obtain ⟨a, ha⟩ := ((ho i).2 x hi).2 hxB
  have hc := ((OmegaOne.isCompact_Iic a).inter_right hk).image (continuous_point B)
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U ho
    (fun _ ⟨_, h, he⟩ ↦ he ▸ hu h.2)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  rcases le_or_gt (ord y) a with h | h
  · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨ord y, ⟨h, hy⟩, rfl⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, ha h⟩

/-- All final segments are compact without the extra bounded neighbourhoods. -/
theorem not_wellFiltered : ¬WellFilteredSpace (Space ∅) := by
  let K (a : OmegaOne) : Set (Space ∅) := ord ⁻¹' Ici a
  have hc (a) : IsCompact (K a) :=
    compact (show IsClosed (Ici a) from isClosed_Ici) (x := a)
      (show a ≤ a from le_rfl) (notMem_empty a)
  have hd : DirectedOn (· ⊇ ·) (range K) := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact ⟨K (max a b), mem_range_self _, preimage_mono (Ici_subset_Ici.mpr (le_max_left _ _)),
      preimage_mono (Ici_subset_Ici.mpr (le_max_right _ _))⟩
  have he : ⋂₀ range K ⊆ ∅ := by
    intro x hx
    obtain ⟨i, hi⟩ := exists_gt (ord x)
    exact (hi.not_ge (mem_sInter.mp hx _ (mem_range_self i))).elim
  intro h
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty K) hd
    (by rintro _ ⟨x, rfl⟩; exact ⟨hc x, CoherentTotallyDisconnected.isSaturated_of_t1 _⟩)
    ∅ isOpen_empty he
  exact ha (show point ∅ a ∈ K a from (show a ≤ a from le_rfl))

/-- The two ordinals outside the bounded rays. -/
noncomputable def tips : Set OmegaOne := {⊥, Order.succ ⊥}

theorem tips_open : IsOpen tips := by
  have he : tips = Iic (Order.succ (⊥ : OmegaOne)) := by
    ext x
    rw [mem_Iic, le_iff_lt_or_eq, Order.lt_succ_iff]
    simp [tips]
  rw [he]
  exact OmegaOne.isOpen_Iic _

theorem tips_finite : tips.Finite := (finite_singleton _).insert _

theorem not_compact : ¬IsCompact (ord (B := tipsᶜ) ⁻¹' tipsᶜ) := by
  let U (a : OmegaOne) : Set (Space tipsᶜ) := ord ⁻¹' (Iic a \ tips)
  have ho (a) : IsOpen (U a) := by
    refine ⟨(OmegaOne.isOpen_Iic a).sdiff tips_finite.isClosed, fun x hx ↦
      ⟨⟨tips, sparse_finite tips_finite, fun y hy ↦ ?_⟩, fun hn ↦ (hn hx.2).elim⟩⟩
    exact ⟨mem_Iic.mpr (le_trans (mem_Iic.mp hy.1) (mem_Iic.mp hx.1)), hy.2⟩
  intro h
  obtain ⟨t, ht⟩ := h.elim_finite_subcover U ho fun y hy ↦
    mem_iUnion.mpr ⟨ord y, mem_Iic.mpr le_rfl, hy⟩
  obtain ⟨b, hb⟩ := (t.finite_toSet.union tips_finite).bddAbove
  obtain ⟨x, hx⟩ := exists_gt b
  have hx' : point tipsᶜ x ∈ ord ⁻¹' tipsᶜ := fun hy ↦ hx.not_ge (hb (.inr hy))
  obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (ht hx')
  exact hx.not_ge (le_trans (mem_Iic.mp hy.1) (hb (.inl hi)))

/-- The intersection of the complements of the two tips is not compact. -/
theorem not_coherent : ¬CoherentSpace (Space tipsᶜ) := by
  let a : OmegaOne := ⊥
  let b := Order.succ a
  have h : a < b := Order.lt_succ a
  let K (x : OmegaOne) : Set (Space tipsᶜ) := ord ⁻¹' insert x tipsᶜ
  have hk (x) (hx : x ∈ tips) : IsCompact (K x) :=
    compact (show IsClosed (insert x tipsᶜ) by
      rw [insert_eq]
      exact isClosed_singleton.union tips_open.isClosed_compl)
      (x := x) (mem_insert x tipsᶜ) (fun hn ↦ hn hx)
  have he : ord (B := tipsᶜ) ⁻¹' tipsᶜ = K a ∩ K b := by
    ext x
    change ord x ∈ tipsᶜ ↔ ord x ∈ insert a tipsᶜ ∧ ord x ∈ insert b tipsᶜ
    simp only [mem_insert_iff]
    exact ⟨fun hx ↦ ⟨.inr hx, .inr hx⟩, by
      rintro ⟨ha | ha, hb | hb⟩
      · exact (h.ne (ha.symm.trans hb)).elim
      · exact hb
      · exact ha
      · exact ha⟩
  intro hc
  apply not_compact
  rw [he]
  exact hc.isCompact_inter _ _ (hk a (.inl rfl)) (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    (hk b (.inr rfl)) (CoherentTotallyDisconnected.isSaturated_of_t1 _)

end TopologyByExample.OrdinalRays
