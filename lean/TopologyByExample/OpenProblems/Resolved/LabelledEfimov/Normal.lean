/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Resolution

/-!
# Complete normality of the labelled resolution

On each bounded initial segment, separate sets on the last fibre and on
the earlier bands. Enlarging a set to the union of all earlier bands it
meets adds no new closure points on the last fibre. For the unbounded
case the guessing property makes two separated unbounded sets omit all
fibres on a common club.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace OnePoint Order

namespace TopologyByExample.EfimovResolution

noncomputable section

private theorem separate_pieces {Y ι : Type} [TopologicalSpace Y]
    (A B : Set Y) (W : ι → Set Y) (ho : ∀ i, IsOpen (W i))
    (hu : ∀ {i j p}, p ∈ W i → p ∈ W j → i = j)
    (hs : ∀ i, SeparatedNhds (A ∩ W i) (B ∩ W i)) :
    SeparatedNhds (A ∩ ⋃ i, W i) (B ∩ ⋃ i, W i) := by
  choose U V hU hV hA hB hd using hs
  refine ⟨⋃ i, U i ∩ W i, ⋃ i, V i ∩ W i,
    isOpen_iUnion fun i ↦ (hU i).inter (ho i),
    isOpen_iUnion fun i ↦ (hV i).inter (ho i), ?_, ?_, disjoint_left.mpr ?_⟩
  · rintro p ⟨ha, hp⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    exact mem_iUnion.mpr ⟨i, hA i ⟨ha, hi⟩, hi⟩
  · rintro p ⟨hb, hp⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    exact mem_iUnion.mpr ⟨i, hB i ⟨hb, hi⟩, hi⟩
  · intro p hp hq
    obtain ⟨i, hi, hi'⟩ := mem_iUnion.mp hp
    obtain ⟨j, hj, hj'⟩ := mem_iUnion.mp hq
    exact disjoint_left.mp (hd i) hi (hu hj' hi' ▸ hj)

variable (G : Scheme) {X : Type} [TopologicalSpace X] (f : ℕ ↪ X)

omit [TopologicalSpace X] in
private theorem fibre_eq {b : OmegaOne} {p q : Space G f} (hp : p ∈ fibre G f b)
    (hq : q ∈ fibre G f b) (he : coord G f b p = coord G f b q) : p = q := by
  change height G f p = OnePoint.some b at hp
  change height G f q = OnePoint.some b at hq
  refine same_point G f (hp.trans hq.symm) fun a ha ↦ ?_
  rw [OnePoint.coe_injective (ha.symm.trans hp)]
  exact he

variable [CompactSpace X] [T2Space X]

private theorem near_fibre {b : OmegaOne} {p : Space G f} (hp : p ∈ fibre G f b)
    {U : Set (Space G f)} (ho : IsOpen U) (hu : p ∈ U) :
    ∃ V : Set X, IsOpen V ∧ coord G f b p ∈ V ∧ ∃ s : Finset ℕ,
      ∀ n ∉ s, f (label n) ∈ V → band G f b n ⊆ U := by
  let K := initial G f b \ U
  have hk : IsCompact K := (initial_clopen G f b).isClosed.isCompact.diff ho
  have hcov : K ∩ coord G f b ⁻¹' {coord G f b p} ⊆ ⋃ n, band G f b n := by
    rintro q ⟨⟨hq, hq'⟩, he⟩
    rw [initial_eq] at hq
    exact hq.resolve_left fun h ↦ hq' (fibre_eq G f h hp he ▸ hu)
  obtain ⟨s, hs⟩ := IsCompact.elim_finite_subcover
    (hk.inter_right (isClosed_singleton.preimage (coord_cont G f b))) _
    (fun n ↦ (band_clopen G f b n).isOpen) hcov
  let L := K \ ⋃ n ∈ s, band G f b n
  have hl : IsCompact L := hk.diff (isOpen_biUnion fun n _ ↦ (band_clopen G f b n).isOpen)
  refine ⟨(coord G f b '' L)ᶜ, (hl.image (coord_cont G f b)).isClosed.isOpen_compl,
    ?_, s, ?_⟩
  · rintro ⟨q, hq, he⟩
    exact hq.2 (hs ⟨hq.1, he⟩)
  intro n hn hv q hq
  by_contra h
  refine hv ⟨q, ⟨⟨G.subset_cut b n hq, h⟩, ?_⟩, (q.property b).2 n hq⟩
  intro h'
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp h'
  exact hn (G.unique hi' hq ▸ hi)

private theorem separate_cross {A B : Set (Space G f)} (hab : Disjoint (closure A) B)
    (b : OmegaOne) :
    SeparatedNhds (A ∩ ⋃ n, band G f b n) (B ∩ fibre G f b) := by
  let W := ⋃ n ∈ {n | (A ∩ band G f b n).Nonempty}, band G f b n
  have hw : IsOpen W := isOpen_biUnion fun n _ ↦ (band_clopen G f b n).isOpen
  refine ⟨W, (closure W)ᶜ, hw, isClosed_closure.isOpen_compl, ?_, ?_,
    disjoint_left.mpr fun _ h h' ↦ h' (subset_closure h)⟩
  · rintro p ⟨ha, hp⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    exact mem_iUnion₂.mpr ⟨n, ⟨p, ha, hn⟩, hn⟩
  rintro p ⟨hb, hp⟩ hcl
  obtain ⟨V, hv, hpv, s, hs⟩ := near_fibre G f hp isClosed_closure.isOpen_compl
    (show p ∉ closure A from fun h ↦ disjoint_left.mp hab h hb)
  have hpo : p ∉ ⋃ n ∈ s, band G f b n := by
    intro h
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp h
    exact G.out b n ((show height G f p = OnePoint.some b from hp) ▸
      (show height G f p ∈ G.block b n from hn))
  obtain ⟨q, ⟨hq, hqo⟩, hqw⟩ := mem_closure_iff.mp hcl _
    ((hv.preimage (coord_cont G f b)).sdiff
      (isClosed_biUnion_finset fun n _ ↦ (band_clopen G f b n).isClosed)) ⟨hpv, hpo⟩
  obtain ⟨n, ⟨a, ha, han⟩, hn⟩ := mem_iUnion₂.mp hqw
  have he : coord G f b q = f (label n) := (q.property b).2 n hn
  exact hs n (fun h ↦ hqo (mem_iUnion₂.mpr ⟨n, h, hn⟩))
    (he ▸ (show coord G f b q ∈ V from hq)) han (subset_closure ha)

private theorem projection_separated {A B : Set (Space G f)} (hab : Disjoint (closure A) B)
    (b : OmegaOne) :
    Disjoint (closure (coord G f b '' (A ∩ fibre G f b))) (coord G f b '' (B ∩ fibre G f b)) := by
  apply disjoint_left.mpr
  rintro _ h ⟨p, ⟨hb, hp⟩, rfl⟩
  obtain ⟨q, hq, he⟩ := (coord_cont G f b).isClosedMap.closure_image_subset _ h
  have hf : IsClosed (fibre G f b) := isClosed_singleton.preimage (height_cont G f)
  have heq := fibre_eq G f (closure_minimal inter_subset_right hf hq) hp he
  exact disjoint_left.mp hab (closure_mono inter_subset_left hq) (heq.symm ▸ hb)

variable [CompletelyNormalSpace X]

private theorem separate_initial {A B : Set (Space G f)}
    (hab : Disjoint (closure A) B) (hba : Disjoint (closure B) A) (b : OmegaOne) :
    SeparatedNhds (A ∩ initial G f b) (B ∩ initial G f b) := by
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    have hf := separatedNhds_iff_disjoint.mpr <|
      completely_normal (projection_separated G f hab b) (projection_separated G f hba b).symm
    have hf' : SeparatedNhds (A ∩ fibre G f b) (B ∩ fibre G f b) :=
      (hf.preimage (coord_cont G f b)).mono (subset_preimage_image _ _) (subset_preimage_image _ _)
    have hl : SeparatedNhds (A ∩ ⋃ n, band G f b n) (B ∩ ⋃ n, band G f b n) := by
      refine separate_pieces A B _ (fun n ↦ (band_clopen G f b n).isOpen)
        (fun h h' ↦ G.unique h h') fun n ↦ ?_
      by_cases hn : (G.block b n).Nonempty
      · obtain ⟨a, ha, hsub⟩ := G.below hn
        have hs : band G f b n ⊆ initial G f a := preimage_mono hsub
        exact (ih a ha).mono (inter_subset_inter_right _ hs) (inter_subset_inter_right _ hs)
      have he : A ∩ band G f b n = ∅ := eq_empty_iff_forall_notMem.mpr fun p hp ↦
        hn ⟨height G f p, hp.2⟩
      rw [he]
      exact .empty_left _
    rw [initial_eq, inter_union_distrib_left, inter_union_distrib_left]
    exact (hf'.union_right (separate_cross G f hba b).symm).union_left
      ((separate_cross G f hab b).union_right hl)

private theorem separate_bounded {A B : Set (Space G f)}
    (hab : Disjoint (closure A) B) (hba : Disjoint (closure B) A) (b : OmegaOne)
    (ha : A ⊆ initial G f b) : SeparatedNhds A B := by
  obtain ⟨U, V, hu, hv, hA, hB, hd⟩ := separate_initial G f hab hba b
  refine ⟨U ∩ initial G f b, V ∪ (initial G f b)ᶜ,
    hu.inter (initial_clopen G f b).isOpen, hv.union (initial_clopen G f b).isClosed.isOpen_compl,
    fun p hp ↦ ⟨hA ⟨hp, ha hp⟩, ha hp⟩, ?_, disjoint_left.mpr ?_⟩
  · intro p hp
    by_cases h : p ∈ initial G f b
    · exact Or.inl (hB ⟨hp, h⟩)
    exact Or.inr h
  rintro p ⟨hp, hp'⟩ (hv | hv)
  · exact disjoint_left.mp hd hp hv
  exact hv hp'

omit [CompletelyNormalSpace X] in
private theorem avoids_top {A : Set (Space G f)}
    (ha : ¬ ∃ b, A ⊆ initial G f b) (p : Space G f) (hp : height G f p = ∞) :
    p ∈ closure A := by
  by_contra h
  have hc : closure A ⊆ ⋃ b, initial G f b := by
    intro q hq
    cases he : height G f q with
    | none =>
      have heq := same_point G f (he.trans hp.symm) (fun b hb ↦
        (OnePoint.coe_ne_infty b (hb.symm.trans he)).elim)
      exact (h (heq ▸ hq)).elim
    | some a =>
      exact mem_iUnion.mpr ⟨a, show height G f q ∈ cut a from he.symm ▸ cut_mem.mpr le_rfl⟩
  have hm : Monotone (initial G f) := fun _ _ h ↦
    preimage_mono (image_mono (Iic_subset_Iic.mpr h))
  obtain ⟨b, hb⟩ := isClosed_closure.isCompact.elim_directed_cover _
    (fun b ↦ (initial_clopen G f b).isOpen) hc hm.directed_le
  exact ha ⟨b, subset_closure.trans hb⟩

/-- Every nonempty open set of the label space meets every tail of the labels. -/
@[expose] public def DenseTails : Prop :=
  ∀ V : Set X, IsOpen V → V.Nonempty → ∀ k : ℕ, ∃ n ≥ k, f n ∈ V

omit [CompletelyNormalSpace X] in
private theorem club_fibres (hf : DenseTails f) {A : Set (Space G f)}
    (ha : ¬ ∃ b, A ⊆ initial G f b) (ht : ∀ p ∈ A, height G f p ≠ ∞) :
    ∃ C : Set OmegaOne, IsClub C ∧ ∀ b ∈ C, fibre G f b ⊆ closure A := by
  let D := OnePoint.some ⁻¹' (height G f '' A)
  have hD : ¬ BddAbove D := by
    rintro ⟨b, hb⟩
    refine ha ⟨b, fun p hp ↦ ?_⟩
    cases he : height G f p with
    | none => exact (ht p hp he).elim
    | some a =>
      have h : a ≤ b := hb (show a ∈ D from ⟨p, hp, he⟩)
      exact show height G f p ∈ cut b from he.symm ▸ cut_mem.mpr h
  obtain ⟨C, hC, hc⟩ := G.guesses D hD
  refine ⟨C, hC, fun b hb p hp ↦ mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨V, hv, hpv, s, hs⟩ := near_fibre G f hp ho hu
  obtain ⟨l, hl⟩ := s.exists_nat_subset_range
  obtain ⟨k, hk⟩ := hc b hb
  obtain ⟨m, hkm, hm⟩ := hf V hv ⟨_, hpv⟩ (max k l)
  obtain ⟨n, hn, he, a, ⟨q, hq, hqa⟩, han⟩ := hk m (le_max_left _ _ |>.trans hkm)
  have hout : n ∉ s := fun h ↦
    (le_max_right _ _ |>.trans (hkm.trans hn)).not_gt (Finset.mem_range.mp (hl h))
  have hqn : q ∈ band G f b n := show height G f q ∈ G.block b n from hqa.symm ▸ han
  exact ⟨q, hs n hout (he.symm ▸ hm) hqn, hq⟩

private def gap {C : Set OmegaOne} (b : C) : Set Height :=
  interior (cut b.val \ ⋃ a ∈ C ∩ Iio b.val, cut a)

private theorem gap_cover {C : Set OmegaOne} (hC : IsClub C) {t : OmegaOne} (ht : t ∉ C) :
    ∃ b : C, OnePoint.some t ∈ gap b := by
  obtain ⟨b, ⟨hb, htb⟩, hmin⟩ := wellFounded_lt.has_min (C ∩ Ici t) (hC.isCofinal t)
  refine ⟨⟨b, hb⟩, mem_interior_iff_mem_nhds.mpr ?_⟩
  have hin := (cut_clopen b).isOpen.mem_nhds (cut_mem.mpr htb)
  rw [sdiff_eq]
  refine inter_mem hin ?_
  let S := C ∩ Iio b
  have hbnd : t ∈ upperBounds S :=
    fun a ha ↦ le_of_not_gt fun h ↦ hmin _ ⟨ha.1, h.le⟩ ha.2
  by_cases hs : S.Nonempty
  · have hsC := hC.csSup_mem (show S ⊆ C from inter_subset_left) hs ⟨t, hbnd⟩
    have hlt : sSup S < t := (csSup_le hs hbnd).lt_of_ne fun he ↦ ht (he ▸ hsC)
    have hout : OnePoint.some t ∉ cut (sSup S) := fun h ↦ hlt.not_ge (cut_mem.mp h)
    apply mem_of_superset ((cut_clopen _).isClosed.isOpen_compl.mem_nhds hout)
    intro x hx h
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp h
    exact hx (image_mono (Iic_subset_Iic.mpr (le_csSup ⟨t, hbnd⟩ ha)) hxa)
  apply mem_of_superset univ_mem
  intro x _ h
  obtain ⟨a, ha, -⟩ := mem_iUnion₂.mp h
  exact hs ⟨a, ha⟩

private theorem gap_unique {C : Set OmegaOne} {a b : C} {x : Height}
    (ha : x ∈ gap a) (hb : x ∈ gap b) : a = b := by
  have hu := interior_subset ha
  have hv := interior_subset hb
  refine Subtype.ext (le_antisymm (le_of_not_gt fun h ↦ ?_) (le_of_not_gt fun h ↦ ?_))
  · exact hu.2 (mem_iUnion₂.mpr ⟨b.val, ⟨b.property, h⟩, hv.1⟩)
  exact hv.2 (mem_iUnion₂.mpr ⟨a.val, ⟨a.property, h⟩, hu.1⟩)

omit [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] in
private theorem avoids_club {A B : Set (Space G f)}
    (h : Disjoint (closure B) A) (ht : ∀ p ∈ A, height G f p ≠ ∞)
    {C : Set OmegaOne} (hc : IsClub C) (hb : ∀ b ∈ C, fibre G f b ⊆ closure B) :
    A ⊆ ⋃ b : C, height G f ⁻¹' gap b := by
  intro p hp
  cases he : height G f p with
  | none => exact (ht p hp he).elim
  | some t =>
    obtain ⟨b, hgap⟩ := gap_cover hc (show t ∉ C from fun h' ↦
      disjoint_left.mp h (hb _ h' he) hp)
    exact mem_iUnion.mpr ⟨b, show height G f p ∈ gap b from he.symm ▸ hgap⟩

/-- Dense tails of the labels and complete normality of the label space give complete
normality of the resolution. -/
public theorem completelyNormal (hf : DenseTails f) : CompletelyNormalSpace (Space G f) := by
  refine ⟨fun A B hab hba ↦ separatedNhds_iff_disjoint.mp ?_⟩
  by_cases ha : ∃ b, A ⊆ initial G f b
  · obtain ⟨b, h⟩ := ha
    exact separate_bounded G f hab hba.symm b h
  by_cases hb : ∃ b, B ⊆ initial G f b
  · obtain ⟨b, h⟩ := hb
    exact (separate_bounded G f hba.symm hab b h).symm
  have hta : ∀ p ∈ A, height G f p ≠ ∞ :=
    fun p hp he ↦ disjoint_left.mp hba hp (avoids_top G f hb p he)
  have htb : ∀ p ∈ B, height G f p ≠ ∞ :=
    fun p hp he ↦ disjoint_left.mp hab (avoids_top G f ha p he) hp
  obtain ⟨C, hC, hca⟩ := club_fibres G f hf ha hta
  obtain ⟨D, hD, hdb⟩ := club_fibres G f hf hb htb
  have hc := hC.inter cof_ne hD
  have hA := avoids_club G f hba.symm hta hc fun b h ↦ hdb b h.2
  have hB := avoids_club G f hab htb hc fun b h ↦ hca b h.1
  have hsep : ∀ b : ↥(C ∩ D), SeparatedNhds (A ∩ height G f ⁻¹' gap b)
      (B ∩ height G f ⁻¹' gap b) := by
    intro b
    have hs : height G f ⁻¹' gap b ⊆ initial G f b.val :=
      preimage_mono (interior_subset.trans sdiff_subset)
    exact (separate_initial G f hab hba.symm b.val).mono
      (inter_subset_inter_right _ hs) (inter_subset_inter_right _ hs)
  exact (separate_pieces A B _ (fun b ↦ isOpen_interior.preimage (height_cont G f))
    (fun ha hb ↦ gap_unique ha hb) hsep).mono (subset_inter subset_rfl hA)
      (subset_inter subset_rfl hB)

end

end TopologyByExample.EfimovResolution
