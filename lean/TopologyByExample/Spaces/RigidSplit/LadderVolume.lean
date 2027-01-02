/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidSplit.Ladder
public import TopologyByExample.Spaces.RigidSplit.Measure
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import TopologyByExample.Spaces.RigidSplit.Moves
import TopologyByExample.Theorems.HomeomorphismPieces.CompactOpenSets

/-!
# Copies of a rigid compact space along the countable ordinals

This file contains the properties of the space and of its homeomorphisms.

We use the space that consists of a copy of a rigid compact space for each countable ordinal and
of a point for each countable limit ordinal.

The space is strongly 2-homogeneous. Its homeomorphism group is a topological group in the
compact-open topology, because no homeomorphism maps a compact open set `C` onto a proper subset of
`C`: the sum of the measures of the parts of a compact open set in the copies of the rigid space is
finite and is preserved by all homeomorphisms.

Let `h` be a homeomorphism. Every compact set lies below a countable ordinal. Therefore there
is a countable limit ordinal `d` such that `h` maps the open set of all points with index less than
`d` onto itself. The boundary of this set consists of the point that belongs to `d`, and so `h`
fixes this point.

The space is not separable, and there is a homeomorphism of infinite order that moves only points of
one copy.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

open Set Function Filter Topology TopologyByExample.OmegaOne
open scoped ENNReal

namespace TopologyByExample.RigidLadder

open RigidSplit FanSwap

/-! ### Sums of measures -/

private theorem exists_small_cover {R : Set Split} (hR : R.Finite) :
    ∀ ε : ℝ≥0∞, 0 < ε → ∃ V, IsClopen V ∧ R ⊆ V ∧ size V < ε := by
  induction R, hR using Set.Finite.induction_on with
  | empty => exact fun ε hε ↦ ⟨∅, isClopen_empty, subset_rfl, by rwa [size_empty]⟩
  | @insert x R _ _ ih =>
    intro ε hε
    obtain ⟨V, hV, hRV, hVs⟩ := ih (ε / 2) (ENNReal.half_pos hε.ne')
    obtain ⟨W, hW, hxW, -, hWs⟩ := exists_small (p := x) univ_mem (ENNReal.half_pos hε.ne')
    refine ⟨W ∪ V, hW.union hV, insert_subset (Or.inl hxW) (hRV.trans subset_union_right),
      (size_union_le _ _).trans_lt ?_⟩
    exact (ENNReal.add_lt_add hWs hVs).trans_eq (ENNReal.add_halves ε)

/-- Disjoint clopen sets have total measure at most that of a set that contains them. -/
private theorem tsum_le {ι : Type} {E : ι → Set Split} {D : Set Split} (hE : ∀ i, IsClopen (E i))
    (hd : ∀ i j, i ≠ j → Disjoint (E i) (E j)) (hED : ∀ i, E i ⊆ D) :
    ∑' i, size (E i) ≤ size D := by
  classical
  rw [tsum_eq_iSup_sum]
  refine iSup_le fun F ↦ ?_
  suffices h : ∑ i ∈ F, size (E i) = size (⋃ i ∈ F, E i) by
    rw [h]
    exact size_mono (iUnion₂_subset fun i _ ↦ hED i)
  induction F using Finset.induction_on with
  | empty => simp [size_empty]
  | insert i F hi ih =>
    rw [Finset.sum_insert hi, ih, Finset.set_biUnion_insert, size_union (hE i)]
    refine disjoint_iUnion₂_right.2 fun j hj ↦ hd i j ?_
    rintro rfl
    exact hi hj

private theorem size_biUnion_le {ι : Type} (E : ι → Set Split) (F : Finset ι) :
    size (⋃ i ∈ F, E i) ≤ ∑ i ∈ F, size (E i) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp [size_empty]
  | insert i F hi ih =>
    rw [Finset.sum_insert hi, Finset.set_biUnion_insert]
    exact (size_union_le _ _).trans (add_le_add_right ih _)

/-- Clopen sets that cover all but finitely many points of a clopen set have at least the measure
of the set. -/
private theorem le_tsum {ι : Type} {E : ι → Set Split} {D : Set Split} (hD : IsClopen D)
    (hE : ∀ i, IsClopen (E i)) (hR : (D \ ⋃ i, E i).Finite) : size D ≤ ∑' i, size (E i) := by
  classical
  refine ENNReal.le_of_forall_pos_le_add fun ε hε _ ↦ ?_
  obtain ⟨V, hV, hRV, hVs⟩ := exists_small_cover hR ε (ENNReal.coe_pos.2 hε)
  obtain ⟨F, hF⟩ := (hD.diff hV).isClosed.isCompact.elim_finite_subcover E
    (fun i ↦ (hE i).isOpen) fun x hx ↦ by
      by_contra h
      exact hx.2 (hRV ⟨hx.1, h⟩)
  have h1 := size_biUnion_le E F
  calc size D ≤ size ((⋃ i ∈ F, E i) ∪ V) := size_mono fun x hx ↦ by
        by_cases hxV : x ∈ V
        · exact Or.inr hxV
        · exact Or.inl (hF ⟨hx, hxV⟩)
    _ ≤ size (⋃ i ∈ F, E i) + size V := size_union_le _ _
    _ ≤ ∑' i, size (E i) + ε := add_le_add (h1.trans (sum_le_tsum F)) hVs.le

/-! ### The volume of a set -/

/-- The sum of the measures of the sections. -/
private noncomputable def vol (K : Set Pts) : ℝ≥0∞ := ∑' α, size (sec K α)

private theorem vol_mono {K L : Set Pts} (h : K ⊆ L) : vol K ≤ vol L :=
  tsum_le_tsum fun _ ↦ size_mono fun _ hs ↦ h hs

private theorem vol_union_le (K L : Set Pts) : vol (K ∪ L) ≤ vol K + vol L := by
  rw [vol, vol, vol, ← tsum_add]
  exact tsum_le_tsum fun α ↦ size_union_le (sec K α) (sec L α)

private theorem vol_ne_top {K : Set Pts} (hK : IsCompact K) : vol K ≠ ∞ := by
  refine hK.induction_on (p := fun S ↦ vol S ≠ ∞) ?_ (fun S T hST hT ↦ ?_) (fun S T hS hT ↦ ?_)
    fun x _ ↦ ?_
  · have : vol ∅ = 0 := tsum_eq_zero_iff.2 fun α ↦ size_empty
    simp [this]
  · exact ne_top_of_le_ne_top hT (vol_mono hST)
  · exact ne_top_of_le_ne_top (ENNReal.add_ne_top.2 ⟨hS, hT⟩) (vol_union_le S T)
  · rcases x with ⟨α, s⟩ | d
    · refine ⟨_, mem_nhdsWithin_of_mem_nhds
        ((isOpen_image α isOpen_univ).mem_nhds ⟨s, mem_univ _, rfl⟩), ?_⟩
      have h1 : ∀ β ≠ α, size (sec (inj α '' univ) β) = 0 := fun β hβ ↦ by
        have : sec (inj α '' univ) β = ∅ := eq_empty_iff_forall_notMem.2 fun t ⟨u, _, hu⟩ ↦
          hβ (congrArg Prod.fst (Sum.inl_injective hu)).symm
        rw [this, size_empty]
      rw [vol, tsum_eq_single α h1]
      exact size_ne_top _
    · refine ⟨_, mem_nhdsWithin_of_mem_nhds
        ((isClopen_tail d 0).isOpen.mem_nhds (mem_insert _ _)), ?_⟩
      refine ne_top_of_le_ne_top (size_ne_top univ) (tsum_le
        (fun α ↦ isClopen_sec (isClopen_tail d 0) α)
        (fun α β hαβ ↦ disjoint_left.2 fun s hs hs' ↦ ?_)
        fun α ↦ subset_univ _)
      obtain ⟨n, -, h1, h2⟩ := mem_sec_tail.1 hs
      obtain ⟨m, -, h3, h4⟩ := mem_sec_tail.1 hs'
      exact hαβ (by rw [← h2, ← h4, fan_part.disjoint _ _ _ h1 h3])

/-- A compact set contains only finitely many of the added points. -/
private theorem finite_added {K : Set Pts} (hK : IsCompact K) :
    {d : Lim | Sum.inr d ∈ K}.Finite := by
  refine hK.induction_on (p := fun S ↦ {d : Lim | Sum.inr d ∈ S}.Finite) (by simp)
    (fun S T hST hT ↦ hT.subset fun d hd ↦ hST hd) (fun S T hS hT ↦ hS.union hT) fun x _ ↦ ?_
  rcases x with ⟨α, s⟩ | d
  · refine ⟨_, mem_nhdsWithin_of_mem_nhds
      ((isOpen_image α isOpen_univ).mem_nhds ⟨s, mem_univ _, rfl⟩), finite_empty.subset ?_⟩
    rintro d ⟨t, -, h⟩
    cases h
  · refine ⟨_, mem_nhdsWithin_of_mem_nhds
      ((isClopen_tail d 0).isOpen.mem_nhds (mem_insert _ _)), (finite_singleton d).subset ?_⟩
    exact fun e he ↦ inr_mem_tail.1 he

/-! ### Homeomorphisms preserve the volume -/

/-- The part of the section of `K` at `α` that `h` maps to the copy with index `β`. -/
private def cell (h : Pts ≃ₜ Pts) (K : Set Pts) (α β : OmegaOne) : Set Split :=
  {s | inj α s ∈ K ∧ h (inj α s) ∈ inj β '' univ}

private theorem isClopen_cell (h : Pts ≃ₜ Pts) {K : Set Pts} (hK : IsClopen K) (α β : OmegaOne) :
    IsClopen (cell h K α β) :=
  (hK.preimage (isOpenEmbedding_inj α).continuous).inter
    ((isClopen_image β isClopen_univ).preimage
      (h.continuous.comp (isOpenEmbedding_inj α).continuous))

private theorem isClopen_himage (h : Pts ≃ₜ Pts) {K : Set Pts} (hK : IsClopen K) :
    IsClopen (h '' K) :=
  ⟨h.isClosed_image.2 hK.isClosed, h.isOpen_image.2 hK.isOpen⟩

private theorem size_cell_le (h : Pts ≃ₜ Pts) {K : Set Pts} (hK : IsClopen K) (α β : OmegaOne) :
    size (cell h K α β) ≤ size (cell h.symm (h '' K) β α) := by
  let q : Pts → Split := Sum.elim Prod.snd fun _ ↦ base
  have hq : ∀ s, q (inj β s) = s := fun s ↦ rfl
  let u : Split → Split := fun s ↦ q (h (inj α s))
  have hu : ∀ s ∈ cell h K α β, inj β (u s) = h (inj α s) := by
    rintro s ⟨-, t, -, ht⟩
    change inj β (q (h (inj α s))) = _
    rw [← ht, hq]
  have hc : ContinuousOn u (cell h K α β) := fun s ⟨_, t, _, ht⟩ ↦ by
    refine ContinuousAt.continuousWithinAt ?_
    have h1 : ContinuousAt q (h (inj α s)) := by
      rw [← ht, ← (isOpenEmbedding_inj β).continuousAt_iff]
      exact continuousAt_id
    exact ContinuousAt.comp (f := h ∘ inj α) h1
      (h.continuous.comp (isOpenEmbedding_inj α).continuous).continuousAt
  refine (size_le_image (isClopen_cell h hK α β) hc fun s hs t ht hst ↦ ?_).trans (size_mono ?_)
  · refine inj_injective α (h.injective ?_)
    rw [← hu s hs, ← hu t ht, hst]
  · rintro _ ⟨s, hs, rfl⟩
    refine ⟨⟨inj α s, hs.1, (hu s hs).symm⟩, s, mem_univ _, ?_⟩
    rw [hu s hs, h.symm_apply_apply]

private theorem size_cell (h : Pts ≃ₜ Pts) {K : Set Pts} (hK : IsClopen K) (α β : OmegaOne) :
    size (cell h K α β) = size (cell h.symm (h '' K) β α) := by
  refine (size_cell_le h hK α β).antisymm ?_
  have h1 := size_cell_le h.symm (isClopen_himage h hK) β α
  have h2 : h.symm '' (h '' K) = K := by
    rw [← image_comp, h.symm_comp_self, image_id]
  rwa [h.symm_symm, h2] at h1

private theorem size_sec (h : Pts ≃ₜ Pts) {K : Set Pts} (hK : IsClopen K) (α : OmegaOne) :
    size (sec K α) = ∑' β, size (cell h K α β) := by
  refine (le_tsum (isClopen_sec hK α) (fun β ↦ isClopen_cell h hK α β) ?_).antisymm
    (tsum_le (fun β ↦ isClopen_cell h hK α β) (fun β γ hβγ ↦ disjoint_left.2 ?_)
      fun β s hs ↦ hs.1)
  · have h1 := finite_added
      (isCompact_univ.image (h.continuous.comp (isOpenEmbedding_inj α).continuous))
    refine Finite.subset (Finite.preimage (f := fun s ↦ h (inj α s))
      (h.injective.comp (inj_injective α)).injOn (h1.image Sum.inr)) fun s hs ↦ ?_
    rcases hx : h (inj α s) with ⟨β, t⟩ | d
    · refine (hs.2 (mem_iUnion.2 ⟨β, hs.1, t, mem_univ _, hx.symm⟩)).elim
    · exact ⟨d, ⟨s, mem_univ _, hx⟩, hx.symm⟩
  · rintro s ⟨-, t, -, ht⟩ ⟨-, u, -, hu⟩
    exact hβγ (congrArg Prod.fst (Sum.inl_injective (ht.trans hu.symm)))

private theorem vol_image (h : Pts ≃ₜ Pts) {K : Set Pts} (hK : IsClopen K) :
    vol (h '' K) = vol K := by
  symm
  calc vol K = ∑' α, ∑' β, size (cell h K α β) := tsum_congr fun α ↦ size_sec h hK α
    _ = ∑' β, ∑' α, size (cell h K α β) := tsum_comm
    _ = ∑' β, ∑' α, size (cell h.symm (h '' K) β α) :=
      tsum_congr fun β ↦ tsum_congr fun α ↦ size_cell h hK α β
    _ = vol (h '' K) := tsum_congr fun β ↦ (size_sec h.symm (isClopen_himage h hK) β).symm

/-- No homeomorphism maps a compact open set onto a proper subset of itself. -/
private theorem image_eq (C : Set Pts) (hC : IsCompact C) (hCo : IsOpen C) (h : Pts ≃ₜ Pts)
    (hh : h '' C ⊆ C) : h '' C = C := by
  have hcl : IsClopen C := ⟨hC.isClosed, hCo⟩
  have hcl' : IsClopen (h '' C) := isClopen_himage h hcl
  have hE : IsClopen (C \ h '' C) := hcl.diff hcl'
  have h1 : vol C = vol (h '' C) + vol (C \ h '' C) := by
    rw [vol, vol, vol, ← tsum_add]
    refine tsum_congr fun α ↦ ?_
    have hdis : Disjoint (sec (h '' C) α) (sec (C \ h '' C) α) :=
      disjoint_left.2 fun s hs hs' ↦ (show _ ∧ _ from hs').2 hs
    rw [← size_union (isClopen_sec hcl' α) hdis]
    refine congrArg size (Subset.antisymm (fun s hs ↦ ?_) fun s hs ↦
      hs.elim (fun h ↦ hh h) And.left)
    by_cases h' : Sum.inl (α, s) ∈ h '' C
    · exact Or.inl h'
    · exact Or.inr ⟨hs, h'⟩
  have h2 : vol (C \ h '' C) = 0 := by
    rw [vol_image h hcl] at h1
    refine (ENNReal.add_right_inj (vol_ne_top hC)).1 ?_
    rw [add_zero]
    exact h1.symm
  have h3 : ∀ α, sec (C \ h '' C) α = ∅ := fun α ↦ by
    by_contra hne
    exact (size_pos (isClopen_sec hE α).isOpen (ne_empty_iff_nonempty.1 hne)).ne'
      (tsum_eq_zero_iff.1 h2 α)
  refine hh.antisymm fun x hx ↦ ?_
  by_contra hx'
  rcases x with ⟨α, s⟩ | d
  · exact (h3 α ▸ (⟨hx, hx'⟩ : s ∈ sec (C \ h '' C) α) : s ∈ (∅ : Set Split))
  · obtain ⟨m, hm⟩ := (isOpen_iff.1 hE.isOpen).2 d ⟨hx, hx'⟩
    obtain ⟨n, hn, s, hs⟩ := part_nonempty m
    exact (h3 (ladder d n) ▸ hm n hn hs : s ∈ (∅ : Set Split))

/-! ### Fixed points -/

/-- The index of a point. -/
private def index : Pts → OmegaOne := Sum.elim Prod.fst Subtype.val

private theorem exists_bound {K : Set Pts} (hK : IsCompact K) : ∃ b, ∀ x ∈ K, index x ≤ b := by
  refine hK.induction_on (p := fun S ↦ ∃ b, ∀ x ∈ S, index x ≤ b) ⟨⊥, fun x hx ↦ hx.elim⟩
    (fun S T hST ⟨b, hb⟩ ↦ ⟨b, fun x hx ↦ hb x (hST hx)⟩) (fun S T ⟨b, hb⟩ ⟨c, hc⟩ ↦
      ⟨max b c, fun x hx ↦ hx.elim (fun h ↦ (hb x h).trans (le_max_left _ _))
        fun h ↦ (hc x h).trans (le_max_right _ _)⟩) fun x _ ↦ ?_
  rcases x with ⟨α, s⟩ | d
  · refine ⟨_, mem_nhdsWithin_of_mem_nhds
      ((isOpen_image α isOpen_univ).mem_nhds ⟨s, mem_univ _, rfl⟩), α, ?_⟩
    rintro _ ⟨t, -, rfl⟩
    exact le_rfl
  · refine ⟨_, mem_nhdsWithin_of_mem_nhds
      ((isClopen_tail d 0).isOpen.mem_nhds (mem_insert _ _)), d.val, ?_⟩
    rintro (⟨β, t⟩ | e) hx
    · obtain ⟨n, -, -, h⟩ := mem_sec_tail.1 (show t ∈ sec (tail d 0) β from hx)
      exact (h ▸ ladder_lt d n).le
    · rw [inr_mem_tail.1 hx]
      exact le_rfl

/-- The copies are open compact subspaces and pairwise disjoint. The point of a limit ordinal has a
neighbourhood base of clopen sets, and the largest of them is homeomorphic to a neighbourhood of the
base point of `Split`. A compact set contains only finitely many of the added points and meets only
countably many of the copies, and so the indices of its points are bounded. -/
public theorem topology :
    (∀ α, IsOpenEmbedding (inj α) ∧ IsCompact (range (inj α))) ∧
    (∀ α β, α ≠ β → Disjoint (range (inj α)) (range (inj β))) ∧
    (∀ d : Lim, (∀ m, IsClopen (tail d m)) ∧
      (𝓝 (Sum.inr d : Pts)).HasBasis (fun _ : ℕ ↦ True) (tail d)) ∧
    (∀ d : Lim, ∃ e : (insert base (⋃ n ≥ 0, part n) : Set Split) ≃ₜ tail d 0,
      (e ⟨base, mem_insert _ _⟩ : Pts) = Sum.inr d ∧
      ∀ n s (hs : s ∈ part n),
        (e ⟨s, .inr (mem_iUnion₂.2 ⟨n, n.zero_le, hs⟩)⟩ : Pts) = inj (ladder d n) s) ∧
    ∀ K : Set Pts, IsCompact K → {d : Lim | Sum.inr d ∈ K}.Finite ∧
      {α | (K ∩ range (inj α)).Nonempty}.Countable ∧
      ∃ b, (∀ α s, inj α s ∈ K → α ≤ b) ∧ ∀ d : Lim, Sum.inr d ∈ K → d.val ≤ b := by
  refine ⟨fun α ↦ ⟨isOpenEmbedding_inj α, isCompact_range (isOpenEmbedding_inj α).continuous⟩,
    fun α β hαβ ↦ disjoint_left.2 ?_, fun d ↦ ⟨isClopen_tail d, ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩⟩,
    exists_homeomorph_tail, fun K hK ↦ ⟨finite_added hK, ?_⟩⟩
  · rintro _ ⟨s, rfl⟩ ⟨t, ht⟩
    exact hαβ (congrArg Prod.fst (Sum.inl_injective ht)).symm
  · obtain ⟨V, hVU, hV, hd⟩ := mem_nhds_iff.1 hU
    obtain ⟨m, hm⟩ := exists_tail_subset hV hd
    exact ⟨m, trivial, hm.trans hVU⟩
  · rintro ⟨m, -, hm⟩
    exact mem_of_superset ((isClopen_tail d m).isOpen.mem_nhds (mem_insert _ _)) hm
  · obtain ⟨b, hb⟩ := exists_bound hK
    refine ⟨(countable_Iic b).mono ?_, b, fun α s h ↦ hb _ h, fun d h ↦ hb _ h⟩
    rintro α ⟨_, h, s, rfl⟩
    exact hb _ h

/-- The points up to a given index are mapped below some index. -/
private theorem exists_image_bound (h : Pts ≃ₜ Pts) (a : OmegaOne) :
    ∃ b, ∀ x, index x ≤ a → index (h x) ≤ b := by
  choose b hb using fun α : OmegaOne ↦
    exists_bound (isCompact_univ.image (h.continuous.comp (isOpenEmbedding_inj α).continuous))
  obtain ⟨c, hc⟩ := bddAbove_of_countable ((countable_Iic a).image b)
  obtain ⟨c', hc'⟩ := bddAbove_of_countable (((countable_Iic a).preimage
    (Subtype.val_injective (p := fun d : OmegaOne ↦ Order.IsSuccLimit d))).image
    fun d : Lim ↦ index (h (Sum.inr d)))
  refine ⟨max c c', fun x hx ↦ ?_⟩
  rcases x with ⟨α, s⟩ | d
  · exact ((hb α _ ⟨s, mem_univ _, rfl⟩).trans (hc ⟨α, hx, rfl⟩)).trans (le_max_left _ _)
  · exact (hc' ⟨d, hx, rfl⟩).trans (le_max_right _ _)

private theorem exists_level (h : Pts ≃ₜ Pts) : ∃ d : Lim, ∀ x, index x < d.val →
    index (h x) < d.val ∧ index (h.symm x) < d.val := by
  choose f hf using exists_image_bound h
  choose g hg using exists_image_bound h.symm
  let k : OmegaOne → OmegaOne := fun a ↦ Order.succ (max a (max (f a) (g a)))
  let c : ℕ → OmegaOne := fun n ↦ k^[n] ⊥
  have hc : ∀ n, c (n + 1) = k (c n) := fun n ↦ iterate_succ_apply' k n ⊥
  have hbd := bddAbove_of_countable (countable_range c)
  have hle : ∀ n, c n ≤ ⨆ n, c n := fun n ↦ le_ciSup hbd n
  have hstep : ∀ n, max (c n) (max (f (c n)) (g (c n))) < ⨆ n, c n := fun n ↦
    (Order.lt_succ _).trans_le ((hc n).symm.trans_le (hle (n + 1)))
  have hex : ∀ a < ⨆ n, c n, ∃ n, a < c n := fun a ha ↦ exists_lt_of_lt_ciSup ha
  have hlim : Order.IsSuccLimit (⨆ n, c n) := by
    rw [Order.isSuccLimit_iff, not_isMin_iff, Order.isSuccPrelimit_iff_succ_lt]
    refine ⟨⟨c 0, (le_max_left _ _).trans_lt (hstep 0)⟩, fun a ha ↦ ?_⟩
    obtain ⟨n, hn⟩ := hex a ha
    exact (Order.succ_le_of_lt hn).trans_lt ((le_max_left _ _).trans_lt (hstep n))
  refine ⟨⟨_, hlim⟩, fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := hex _ hx
  refine ⟨(hf _ x hn.le).trans_lt (lt_of_le_of_lt ?_ (hstep n)),
    (hg _ x hn.le).trans_lt (lt_of_le_of_lt ?_ (hstep n))⟩
  · exact (le_max_left _ _).trans (le_max_right _ _)
  · exact (le_max_right _ _).trans (le_max_right _ _)

/-- The only point outside the set of the points below a limit ordinal that belongs to the closure
of this set is the point of the limit ordinal. -/
private theorem mem_closure_below (d : Lim) (x : Pts) (hx : ¬index x < d.val) :
    x ∈ closure {y | index y < d.val} ↔ x = Sum.inr d := by
  refine ⟨fun h ↦ ?_, ?_⟩
  · by_contra hne
    rcases x with ⟨α, s⟩ | e
    · obtain ⟨_, ⟨t, -, rfl⟩, h2⟩ := mem_closure_iff_nhds.1 h _
        ((isOpen_image α isOpen_univ).mem_nhds ⟨s, mem_univ _, rfl⟩)
      exact hx h2
    · have hde : d.val < e.val := lt_of_le_of_ne (not_lt.1 hx) fun h ↦ hne (by
        rw [Subtype.ext h])
      obtain ⟨m, hm⟩ := exists_lt_ladder e hde
      obtain ⟨y, h1, h2⟩ := mem_closure_iff_nhds.1 h _
        ((isClopen_tail e m).isOpen.mem_nhds (mem_insert _ _))
      rcases y with ⟨β, t⟩ | e'
      · obtain ⟨n, hn, -, h3⟩ := mem_sec_tail.1 (show t ∈ sec (tail e m) β from h1)
        exact (hm n hn).not_gt (h3 ▸ h2)
      · rw [inr_mem_tail.1 h1] at h2
        exact hx h2
  · rintro rfl
    refine mem_closure_iff.2 fun U hU hd ↦ ?_
    obtain ⟨m, hm⟩ := (isOpen_iff.1 hU).2 d hd
    obtain ⟨n, hn, s, hs⟩ := part_nonempty m
    exact ⟨Sum.inl (ladder d n, s), hm n hn hs, ladder_lt d n⟩

/-- Every homeomorphism has a fixed point. -/
public theorem exists_fixed (h : Pts ≃ₜ Pts) : ∃ x, h x = x := by
  obtain ⟨d, hd⟩ := exists_level h
  let x : Pts := Sum.inr d
  have hx : ¬index x < d.val := lt_irrefl d.val
  have himage : h '' {y | index y < d.val} = {y | index y < d.val} := by
    refine Subset.antisymm ?_ fun y hy ↦ ⟨h.symm y, (hd y hy).2, h.apply_symm_apply y⟩
    rintro _ ⟨y, hy, rfl⟩
    exact (hd y hy).1
  refine ⟨x, (mem_closure_below d (h x) fun h1 ↦ hx ?_).1 ?_⟩
  · have := (hd _ h1).2
    rwa [h.symm_apply_apply] at this
  · rw [← himage, ← h.image_closure]
    exact ⟨x, (mem_closure_below d x hx).2 rfl, rfl⟩

/-! ### Values of properties -/

/-- The homeomorphism group is a topological group in the compact-open topology. -/
public theorem compactOpen : CompactOpenHomeoGroup Pts := compactOpenHomeoGroup image_eq

/-- The sum of the sizes of the sections of a clopen set is finite for compact open sets and is
preserved by homeomorphisms. So no homeomorphism maps a compact open set onto a proper subset of
itself, and the homeomorphism group is a topological group in the compact-open topology. -/
public theorem volume :
    (∀ C : Set Pts, IsCompact C → IsOpen C → ∑' α, size (sec C α) ≠ ∞) ∧
    (∀ (C : Set Pts) (h : Pts ≃ₜ Pts), IsClopen C →
      ∑' α, size (sec (h '' C) α) = ∑' α, size (sec C α)) ∧
    (∀ (C : Set Pts) (h : Pts ≃ₜ Pts), IsCompact C → IsOpen C → h '' C ⊆ C → h '' C = C) ∧
    CompactOpenHomeoGroup Pts :=
  ⟨fun _ hC _ ↦ vol_ne_top hC, fun _ h hC ↦ vol_image h hC,
    fun C h hC hCo hh ↦ image_eq C hC hCo h hh, compactOpen⟩

/-- Every homeomorphism has a fixed point. -/
public theorem fixedPoint : HomeomorphismFixedPointProperty Pts := ⟨exists_fixed⟩

/-- The space is strongly 2-homogeneous. -/
public theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace Pts :=
  swappable.stronglyTwoHomogeneous

/-- The space is not connected. -/
public theorem not_preconnectedSpace : ¬PreconnectedSpace Pts := by
  intro hc
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  rcases isClopen_iff.1 (isClopen_image ⊥ isClopen_univ) with h | h
  · exact (h ▸ ⟨base, mem_univ _, rfl⟩ : inj ⊥ base ∈ (∅ : Set Pts))
  · obtain ⟨s, -, hs⟩ := (h ▸ mem_univ _ : inj a base ∈ inj ⊥ '' univ)
    exact ha.ne (congrArg Prod.fst (Sum.inl_injective hs))

/-- The space is not separable. -/
public theorem not_separableSpace : ¬TopologicalSpace.SeparableSpace Pts := by
  rintro ⟨D, hD, hd⟩
  obtain ⟨b, hb⟩ := bddAbove_of_countable (hD.image index)
  obtain ⟨a, ha⟩ := exists_gt b
  obtain ⟨_, ⟨s, -, rfl⟩, h⟩ := hd.inter_open_nonempty _ (isOpen_image a isOpen_univ)
    ⟨_, base, mem_univ _, rfl⟩
  exact (hb ⟨_, h, rfl⟩).not_gt ha

/-- The space is countable dense homogeneous, because it has no countable dense set. -/
public theorem cdh : CountableDenseHomogeneousSpace Pts :=
  ⟨fun _ _ hc hd ↦ (not_separableSpace ⟨_, hc, hd⟩).elim⟩

/-- The homeomorphism group is not periodic. -/
public theorem not_torsion : ¬TorsionHomeomorphismGroup Pts := by
  intro ht
  obtain ⟨A, hA, hne⟩ := exists_fan base
  have h1 (m : ℕ) : insert (inj ⊥ base) (⋃ n ≥ m, inj ⊥ '' A n) =
      inj ⊥ '' insert base (⋃ n ≥ m, A n) := by
    rw [image_insert_eq, image_iUnion₂]
  have hB : Fan (inj ⊥ base) fun n ↦ inj ⊥ '' A n := by
    refine ⟨fun n ↦ isClopen_image _ (hA.clopen n), fun m n x hm hn ↦ ?_, fun n ↦ ?_, fun m ↦ ?_⟩
    · obtain ⟨s, hs, rfl⟩ := hm
      exact hA.disjoint _ _ _ hs ((inj_injective ⊥).mem_set_image.1 hn)
    · exact fun h ↦ hA.notMem n ((inj_injective ⊥).mem_set_image.1 h)
    · rw [h1]
      exact isClopen_image _ (hA.tail m)
  have hsub (U : Set Pts) (hU : U ∈ 𝓝 (inj ⊥ base)) :
      ∃ m, insert (inj ⊥ base) (⋃ n ≥ m, inj ⊥ '' A n) ⊆ U := by
    obtain ⟨m, hm⟩ := hA.exists_subset
      ((isOpenEmbedding_inj ⊥).continuous.continuousAt.preimage_mem_nhds hU)
    exact ⟨m, (h1 m).trans_subset (image_subset_iff.2 hm)⟩
  have hinf (n : ℕ) : (inj ⊥ '' A n).Infinite := by
    have := neBot (hne n).some
    exact (infinite_of_mem_nhds _ ((hA.clopen n).isOpen.mem_nhds (hne n).some_mem)).image
      (inj_injective ⊥).injOn
  obtain ⟨h, -, h2⟩ := swappable.exists_infiniteOrder hB hsub hinf
  obtain ⟨n, hn, h3⟩ := ht.out h
  obtain ⟨x, -, hx⟩ := h2 n hn
  refine hx ?_
  rw [h3]
  rfl

end TopologyByExample.RigidLadder
