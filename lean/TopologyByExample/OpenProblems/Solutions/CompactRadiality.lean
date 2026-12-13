/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactModelReductions
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
import Mathlib.Topology.NatEmbedding

/-!
# Radiality of completely normal compacta under separation hypotheses

Use the model properties of Dow and Tall, Lemma 2.7 and Theorem 4.5.
The countable expansion argument is inspired by the super-density lemma of
Nyikos, Shapirovskii, Szentmiklóssy and Veličković. The model construction is external.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- The compact-set formulation of the expansion property used below.
In a completely normal compactum apply collectionwise Hausdorffness in the
open complement of the accumulation points of the discrete family. Normality
there lets one shrink the disjoint expansion to a locally finite one. -/
def CompactExpansion (X : Type) [TopologicalSpace X] : Prop :=
  ∀ {I : Type} (_ : #I ≤ ℵ₁) (d : I → X),
    (∀ i, ∃ U : Set X, IsOpen U ∧ d i ∈ U ∧ ∀ j, d j ∈ U → j = i) →
    ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ d i ∈ V i) ∧
      ∀ K : Set X, IsCompact K → Disjoint K (closure (range d)) →
        {i | (V i ∩ K).Nonempty}.Finite

variable [CompactSpace X] [T2Space X] {A : Set X} {x : X}

/-- Every infinite closed part of the closure meets the closure of a countable sample. -/
private theorem sample (he : CompactExpansion X) {F : Set X} (hc : IsClosed F)
    (hs : F ⊆ closure A) (hi : F.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ (F ∩ closure B).Nonempty := by
  classical
  have := hi.to_subtype
  obtain ⟨e, h⟩ := exists_topology_isEmbedding_nat F
  let d : ℕ → X := Subtype.val ∘ e
  have hd : IsEmbedding d := IsEmbedding.subtypeVal.comp h
  have hd' : ∀ i, ∃ U : Set X, IsOpen U ∧ d i ∈ U ∧ ∀ j, d j ∈ U → j = i := by
    intro i
    obtain ⟨U, ho, hu⟩ := hd.isInducing.isOpen_iff.mp (isOpen_discrete ({i} : Set ℕ))
    refine ⟨U, ho, show i ∈ d ⁻¹' U from hu.symm ▸ mem_singleton i, fun j hj ↦ ?_⟩
    exact show j ∈ ({i} : Set ℕ) from hu ▸ (show j ∈ d ⁻¹' U from hj)
  obtain ⟨V, hv, hk⟩ := he (by simp) d hd'
  choose a ha using fun i ↦ mem_closure_iff.mp (hs (e i).property) (V i) (hv i).1 (hv i).2
  refine ⟨range a, range_subset_iff.mpr fun i ↦ (ha i).2, countable_range a, ?_⟩
  by_contra hn
  have hf := hk (closure (range a)) isClosed_closure.isCompact
    (disjoint_left.mpr fun _ hy hz ↦ hn ⟨_, closure_minimal
      (range_subset_iff.mpr fun i ↦ (e i).property) hc hz, hy⟩)
  exact infinite_univ (hf.subset fun i _ ↦ ⟨a i, (ha i).1, subset_closure (mem_range_self i)⟩)

omit [T2Space X] in
/-- Compactness turns a family of closed tests isolating a point into convergence. -/
private theorem test_limit {I : Type} [LinearOrder I] [Nonempty I]
    (C : I → Set X) (hc : ∀ i, IsClosed (C i)) (f : I → X) (hf : ∀ i, f i ∈ A)
    (ht : ∀ i j, i ≤ j → f j ∈ C i)
    (hs : ∀ y ∈ closure A, (∀ i, y ∈ C i) → y = x) : Tendsto f atTop (𝓝 x) := by
  classical
  rw [tendsto_nhds]
  intro U ho hx
  have hk := (isClosed_closure (s := A) |>.inter ho.isClosed_compl).isCompact
  obtain ⟨t, h⟩ := hk.elim_finite_subcover (fun i ↦ (C i)ᶜ)
    (fun i ↦ (hc i).isOpen_compl) (by
      rintro y ⟨hy, hn⟩
      by_contra hm
      exact hn ((hs y hy fun i ↦ by
        by_contra hi
        exact hm (mem_iUnion.mpr ⟨i, hi⟩)).symm ▸ hx))
  obtain ⟨b, hb⟩ := t.finite_toSet.bddAbove
  filter_upwards [eventually_ge_atTop b] with j hj
  by_contra hn
  obtain ⟨i, hi, hn'⟩ := mem_iUnion₂.mp (h ⟨subset_closure (hf j), hn⟩)
  exact hn' (ht i j ((hb hi).trans hj))

private theorem hit (he : CompactExpansion X) (hx : x ∈ closure A)
    (hn : ∀ B ⊆ A, B.Countable → x ∉ closure B)
    {I : Type} [Countable I] (C : I → Set X) (hc : ∀ i, IsClosed (C i))
    (hm : ∀ i, C i ∈ 𝓝 x) :
    ∃ B ⊆ A, B.Countable ∧ ∃ y ∈ closure B, ∀ i, y ∈ C i := by
  classical
  let F := closure A ∩ ⋂ i, C i
  have hf : IsClosed F := isClosed_closure.inter (isClosed_iInter hc)
  by_cases hi : F.Infinite
  · obtain ⟨B, hb, hbc, y, hy, hy'⟩ := sample he hf inter_subset_left hi
    exact ⟨B, hb, hbc, y, hy', mem_iInter.mp hy.2⟩
  have ho : (F \ {x})ᶜ ∈ 𝓝 x :=
    ((not_infinite.mp hi).sdiff.isClosed.isOpen_compl).mem_nhds (by simp)
  obtain ⟨K, hk, hkc, hks⟩ := exists_mem_nhds_isClosed_subset ho
  have step (t : Finset I) : ∃ a ∈ A, a ∈ K ∩ ⋂ i ∈ t, C i := by
    have ht : K ∩ ⋂ i ∈ t, C i ∈ 𝓝 x :=
      inter_mem hk ((biInter_finset_mem _).mpr fun i _ ↦ hm i)
    exact (mem_closure_iff_nhds.mp hx _ ht).imp fun _ h ↦ h.symm
  choose a ha ha' using step
  obtain ⟨y, ⟨hy, hyk⟩, hyc⟩ :=
    (isClosed_closure (s := range a) |>.inter hkc).isCompact.inter_iInter_nonempty C hc
      fun t ↦ ⟨a t, ⟨subset_closure (mem_range_self t), (ha' t).1⟩, (ha' t).2⟩
  have hs : range a ⊆ A := range_subset_iff.mpr ha
  have hne : y ≠ x := fun h ↦ hn _ hs (countable_range a) (h ▸ hy)
  exact (hks hyk ⟨⟨closure_mono hs hy, hyc⟩, hne⟩).elim

private abbrev Pick (A : Set X) (x : X) :=
  {p : X × Set X × Set X // p.2.1 ⊆ A ∧ p.2.1.Countable ∧ p.1 ∈ closure p.2.1 ∧
    IsOpen p.2.2 ∧ p.1 ∈ p.2.2 ∧ x ∉ closure p.2.2}

/-- A countable closed cover missing the point forces countable adherence. -/
private theorem no_countable_cover (he : CompactExpansion X) (hx : x ∈ closure A)
    (hn : ∀ B ⊆ A, B.Countable → x ∉ closure B)
    {I : Type} [Countable I] (K : I → Set X) (hk : ∀ i, IsClosed (K i))
    (hm : ∀ i, x ∉ K i) (ha : A ⊆ ⋃ i, K i) : False := by
  classical
  choose C hc hcc hcs using fun i ↦
    exists_mem_nhds_isClosed_subset ((hk i).isOpen_compl.mem_nhds (hm i))
  have step (i : OmegaOne) (g : ∀ j, j < i → Pick A x) :
      ∃ p : Pick A x, (∀ k, p.val.1 ∈ C k) ∧
        ∀ j (h : j < i), p.val.1 ∉ (g j h).val.2.2 ∧ (g j h).val.1 ∉ p.val.2.2 := by
    have := (OmegaOne.countable_Iio i).to_subtype
    let B := ⋃ j : Iio i, (g j j.property).val.2.1
    have hb : x ∉ closure B := hn _ (iUnion_subset fun j ↦ (g j j.property).property.1)
      (countable_iUnion fun j ↦ (g j j.property).property.2.1)
    obtain ⟨T, ht, htc, hts⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hb)
    choose V hv hvc hvs using fun j : Iio i ↦ exists_mem_nhds_isClosed_subset
      (isClosed_closure.isOpen_compl.mem_nhds (g j j.property).property.2.2.2.2.2)
    let W : I ⊕ Iio i → Set X := Sum.elim (fun k ↦ C k ∩ T) (fun j ↦ V j ∩ T)
    have hw : ∀ k, IsClosed (W k) := by
      rintro (k | j)
      · exact (hcc k).inter htc
      · exact (hvc j).inter htc
    have hw' : ∀ k, W k ∈ 𝓝 x := by
      rintro (k | j)
      · exact inter_mem (hc k) ht
      · exact inter_mem (hv j) ht
    obtain ⟨S, hs, hsc, y, hy, hyw⟩ := hit he hx hn W hw hw'
    have hyt : y ∈ T := by
      by_cases h : Nonempty (I ⊕ Iio i)
      · obtain ⟨k | j⟩ := h
        · exact (hyw (.inl k)).2
        · exact (hyw (.inr j)).2
      · have := not_nonempty_iff.mp h
        obtain ⟨z, _, hz⟩ := mem_closure_iff.mp hx univ isOpen_univ trivial
        obtain ⟨k, _⟩ := mem_iUnion.mp (ha hz)
        exact isEmptyElim (Sum.inl k : I ⊕ Iio i)
    have hyx : y ≠ x := fun h ↦ hn _ hs hsc (h ▸ hy)
    obtain ⟨U, hu, hyu, hus⟩ := normal_exists_closure_subset
      (isClosed_singleton (x := y)) ((isClosed_singleton (x := x)).union
        (isClosed_closure (s := B))).isOpen_compl
      (singleton_subset_iff.mpr (not_or.mpr ⟨hyx, hts hyt⟩))
    refine ⟨⟨(y, S, U), hs, hsc, hy, hu, hyu rfl, fun h ↦ hus h (.inl rfl)⟩,
      fun k ↦ (hyw (.inl k)).1, fun j h ↦ ⟨fun h' ↦ hvs ⟨j,h⟩
        (hyw (.inr ⟨j,h⟩)).1 (subset_closure h'), ?_⟩⟩
    exact fun h' ↦ hus (subset_closure h') (.inr (closure_mono
      (subset_iUnion (fun j : Iio i ↦ (g j j.property).val.2.1) ⟨j,h⟩)
      (g j h).property.2.2.1))
  choose pickNext hnext using step
  let p := (wellFounded_lt (α := OmegaOne)).fix pickNext
  have hp (i : OmegaOne) : (∀ k, (p i).val.1 ∈ C k) ∧
      ∀ j, j < i → (p i).val.1 ∉ (p j).val.2.2 ∧ (p j).val.1 ∉ (p i).val.2.2 := by
    have h := hnext i (fun j _ ↦ p j)
    rwa [show pickNext i (fun j _ ↦ p j) = p i from (WellFounded.fix_eq _ _ _).symm] at h
  let d := fun i ↦ (p i).val.1
  have hd : ∀ i, ∃ U : Set X, IsOpen U ∧ d i ∈ U ∧ ∀ j, d j ∈ U → j = i := by
    intro i
    refine ⟨_, (p i).property.2.2.2.1, (p i).property.2.2.2.2.1, fun j hj ↦ ?_⟩
    exact le_antisymm (le_of_not_gt fun h ↦ ((hp j).2 i h).1 hj)
      (le_of_not_gt fun h ↦ ((hp i).2 j h).2 hj)
  obtain ⟨V, hv, hfin⟩ := he (by simp [OmegaOne]) d hd
  have hcnt := countable_iUnion fun k ↦ (hfin (K k) (hk k).isCompact
    (disjoint_left.mpr fun _ hy hz ↦ hcs k (closure_minimal
      (range_subset_iff.mpr fun i ↦ (hp i).1 k) (hcc k) hz) hy)).countable
  apply not_countable_univ (α := OmegaOne)
  apply hcnt.mono
  intro i _
  obtain ⟨a, hav, haa⟩ := mem_closure_iff.mp
    (closure_mono (p i).property.1 (p i).property.2.2.1) (V i) (hv i).1 (hv i).2
  obtain ⟨k, hak⟩ := mem_iUnion.mp (ha haa)
  exact mem_iUnion.mpr ⟨k, a, hav, hak⟩

/-- The conclusion of Lemma 2.7 needed for countable samples, stated on their closures. -/
def CountableSampleLimits (X : Type) [TopologicalSpace X] : Prop :=
  ∀ B : Set X, B.Countable → closure B ⊆ seqClosure B

/-- Completely normal compacta are radial under two consequences of the
Dow–Tall model properties. -/
theorem radial_of_expansion (he : CompactExpansion X) (hl : CountableSampleLimits X) :
    RadialSpace X := by
  classical
  apply RadialSpace.of_net.{0, 0}
  intro A x hx
  by_cases h : ∃ B ⊆ A, B.Countable ∧ x ∈ closure B
  · obtain ⟨B, hb, hc, hm⟩ := h
    obtain ⟨f, hf, ht⟩ := hl B hc hm
    exact ⟨ℕ, inferInstance, inferInstance, inferInstance, f, fun i ↦ hb (hf i), ht⟩
  push Not at h
  let P : Set (Set (Set X)) := {s | (∀ a ∈ s, a ⊆ A ∧ x ∉ closure a) ∧ x ∈ closure (⋃₀ s)}
  have hne : P.Nonempty := by
    refine ⟨(fun a ↦ {a}) '' A, ?_, ?_⟩
    · rintro _ ⟨a, ha, rfl⟩
      exact ⟨singleton_subset_iff.mpr ha, h _ (singleton_subset_iff.mpr ha) (countable_singleton _)⟩
    · exact closure_mono (fun a ha ↦ mem_sUnion.mpr ⟨{a}, mem_image_of_mem _ ha, rfl⟩) hx
  let sizes := (fun t : Set (Set X) ↦ #t) '' P
  obtain ⟨s, hs, heq⟩ := wellFounded_lt.min_mem sizes (hne.image _)
  have hmin (t) (ht : t ∈ P) : #s ≤ #t := by
    change #s = _ at heq
    rw [heq]
    exact WellFoundedLT.min_le (mem_image_of_mem (fun t : Set (Set X) ↦ #t) ht)
  let B := ⋃₀ s
  have hb : B ⊆ A := sUnion_subset fun a ha ↦ (hs.1 a ha).1
  have hn : ∀ D ⊆ B, D.Countable → x ∉ closure D := fun D hd ↦ h D (hd.trans hb)
  have hunc : ¬ s.Countable := by
    intro hc
    have := hc.to_subtype
    apply no_countable_cover he hs.2 hn (fun i : s ↦ closure i.val)
      (fun _ ↦ isClosed_closure) (fun i ↦ (hs.1 i i.property).2)
    intro y hy
    obtain ⟨a, ha, hy⟩ := mem_sUnion.mp hy
    exact mem_iUnion.mpr ⟨⟨a, ha⟩, subset_closure hy⟩
  have hinf : ℵ₀ < #s := lt_of_not_ge (fun hle ↦ hunc (le_aleph0_iff_set_countable.mp hle))
  let I := (#s).ord.ToType
  have hi : #I = #s := by simp [I]
  have : Nonempty I := Cardinal.mk_ne_zero_iff.mp (hi ▸ (aleph0_pos.trans hinf).ne')
  let e : I ≃ s := Classical.choice (Cardinal.eq.mp hi)
  have small (i : I) : #(Iic i) < #s := by
    have hio : #(Iio i) < #s := by simpa [I] using mk_Iio_lt i (by simp [I])
    rw [show Iic i = insert i (Iio i) by ext; simp [le_iff_eq_or_lt]]
    exact mk_insert_le.trans_lt (add_lt_of_lt hinf.le hio (one_lt_aleph0.trans hinf))
  let L (i : I) := ⋃₀ ((fun j ↦ (e j).val) '' Iic i)
  have hL (i : I) : x ∉ closure (L i) := by
    intro hm
    apply (mk_image_le.trans_lt (small i)).not_ge
    refine hmin _ ⟨?_, hm⟩
    rintro _ ⟨j, _, rfl⟩
    exact hs.1 _ (e j).property
  choose C hc hcc hcs using fun i ↦
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds (hL i))
  let F := closure B ∩ ⋂ i, C i
  have hfin : F.Finite := by
    by_contra hin
    obtain ⟨D, hd, hdc, y, hy, hyd⟩ := sample he (isClosed_closure.inter
      (isClosed_iInter hcc)) (inter_subset_left (t := ⋂ i, C i)) hin
    have hd' (z : D) : ∃ i, z.val ∈ (e i).val := by
      obtain ⟨a, ha, hz⟩ := mem_sUnion.mp (hd z.property)
      exact ⟨e.symm ⟨a, ha⟩, by simpa using hz⟩
    choose f hf using hd'
    by_cases hbd : BddAbove (range f)
    · obtain ⟨i, hi⟩ := hbd
      apply hcs i (mem_iInter.mp hy.2 i)
      apply closure_mono _ hyd
      intro z hz
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ (show f ⟨z,hz⟩ ∈ Iic i from
        hi (mem_range_self _)), hf ⟨z,hz⟩⟩
    have := hdc.to_subtype
    apply no_countable_cover he hs.2 hn (fun z ↦ closure (L (f z)))
      (fun _ ↦ isClosed_closure) (fun z ↦ hL (f z))
    intro z hz
    obtain ⟨a, ha, ha'⟩ := mem_sUnion.mp hz
    obtain ⟨i, hi⟩ := e.surjective ⟨a, ha⟩
    obtain ⟨_, ⟨w, rfl⟩, hw⟩ := not_bddAbove_iff.mp hbd i
    exact mem_iUnion.mpr ⟨w, subset_closure (mem_sUnion.mpr
      ⟨_, mem_image_of_mem _ (show i ∈ Iic (f w) from hw.le), by simpa [hi] using ha'⟩)⟩
  obtain ⟨T, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset
    (show (F \ {x})ᶜ ∈ 𝓝 x from hfin.sdiff.isClosed.isOpen_compl.mem_nhds (by simp))
  let W (i : I) := C i ∩ T
  have hw (i : I) : ∃ z ∈ B, ∀ j ≤ i, z ∈ W j := by
    by_contra hno
    push Not at hno
    let a (j : I) := B \ W j
    apply (mk_image_le (f := a) |>.trans_lt (small i)).not_ge
    apply hmin (a '' Iic i)
    constructor
    · rintro _ ⟨j, _, rfl⟩
      exact ⟨sdiff_subset.trans hb, fun hm ↦
        (mem_closure_iff_nhds.mp hm _ (inter_mem (hc j) ht)).elim fun _ hz ↦ hz.2.2 hz.1⟩
    · apply closure_mono _ hs.2
      intro z hz
      obtain ⟨j, hj, hm⟩ := hno z hz
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem a hj, hz, hm⟩
  choose f hf hft using hw
  refine ⟨I, inferInstance, inferInstance, inferInstance, f, fun i ↦ hb (hf i),
    test_limit W (fun i ↦ (hcc i).inter htc) f hf (fun i j h ↦ hft j i h) ?_⟩
  intro y hy hyw
  obtain ⟨i⟩ := ‹Nonempty I›
  by_contra hne
  exact hts (hyw i).2 ⟨⟨hy, mem_iInter.mpr fun j ↦ (hyw j).1⟩, hne⟩

/-- The relevant instance of locally compact collectionwise Hausdorffness.
A discrete family of points in a compactum is closed discrete in the open
complement of its accumulation points. -/
def SeparatePoints (X : Type) [TopologicalSpace X] : Prop :=
  ∀ {I : Type} (_ : #I ≤ ℵ₁) (d : I → X),
    (∀ i, ∃ U : Set X, IsOpen U ∧ d i ∈ U ∧ ∀ j, d j ∈ U → j = i) →
    ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ d i ∈ V i) ∧
      Pairwise fun i j ↦ Disjoint (V i) (V j)

omit [CompactSpace X] [T2Space X] in
/-- Shrink the union of the disjoint expansion away from its exterior. -/
theorem expansion_of_separatePoints [CompletelyNormalSpace X] (h : SeparatePoints X) :
    CompactExpansion X := by
  classical
  intro I hi d hd
  obtain ⟨V, hv, hp⟩ := h hi d hd
  let T := (closure (range d) ∪ ⋃ i, V i)ᶜ
  have ht : Disjoint (closure (range d)) T :=
    disjoint_left.mpr fun _ hz hm ↦ hm (.inl hz)
  have ht' : Disjoint (range d) (closure T) := by
    apply disjoint_left.mpr
    rintro _ ⟨i, rfl⟩ hm
    obtain ⟨z, hz, hzt⟩ := mem_closure_iff.mp hm _ (hv i).1 (hv i).2
    exact hzt (.inr (mem_iUnion.mpr ⟨i, hz⟩))
  obtain ⟨U, hu, W, hw, hdw⟩ := Filter.disjoint_iff.mp (completely_normal ht ht')
  refine ⟨fun i ↦ V i ∩ interior U, fun i ↦ ⟨(hv i).1.inter isOpen_interior,
    (hv i).2, mem_interior_iff_mem_nhds.mpr
      (mem_nhdsSet_iff_forall.mp hu _ (mem_range_self i))⟩, ?_⟩
  intro K hk hdis
  have hs : K ∩ closure U ⊆ ⋃ i, V i := by
    rintro z ⟨hz, hzu⟩
    by_contra hn
    have hzt : z ∈ T := not_or.mpr ⟨disjoint_left.mp hdis hz, hn⟩
    obtain ⟨a, haw, hau⟩ :=
      mem_closure_iff_nhds.mp hzu W (mem_nhdsSet_iff_forall.mp hw z hzt)
    exact disjoint_left.mp hdw hau haw
  obtain ⟨t, ht⟩ := (hk.inter_right isClosed_closure).elim_finite_subcover V (fun i ↦ (hv i).1) hs
  apply t.finite_toSet.subset
  rintro i ⟨z, ⟨hz, hzu⟩, hzk⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (ht ⟨hzk, subset_closure (interior_subset hzu)⟩)
  have hij : i = j := Classical.byContradiction fun hn ↦ disjoint_left.mp (hp hn) hz hzj
  exact hij.symm ▸ hj

/-- In the model of Dow and Tall (2018), Theorem 4.5 gives separation
and Lemma 2.7 gives first countability of each separable closed subspace. -/
theorem radial_of_separable_firstCountable [CompletelyNormalSpace X] (he : SeparatePoints X)
    (hl : ∀ K : Set X, IsClosed K → SeparableSpace K → FirstCountableTopology K) :
    RadialSpace X := by
  apply radial_of_expansion (expansion_of_separatePoints he)
  intro B hb x hx
  let K := closure B
  let D := (Subtype.val : K → X) ⁻¹' B
  have hi : Subtype.val '' D = B := image_preimage_eq_of_subset (by
    rw [Subtype.range_val]
    exact subset_closure)
  have hd : Dense D := by
    intro y
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, hi]
    exact y.property
  have := hl K isClosed_closure ⟨D, hb.preimage Subtype.val_injective, hd⟩
  let y : K := ⟨x, hx⟩
  obtain ⟨f, hf, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure D (hd y)
  exact ⟨fun n ↦ (f n).val, hf, continuous_subtypeVal.continuousAt.tendsto.comp ht⟩

open OpenProblems.FrontierMined Ostaszewski

/-- Opposing implications for TBE-OP-1341. The second hypothesis packages only
the two topological consequences used in the proof, not a forcing certificate. -/
theorem radialitySplit :
    (OrdinalCombinatorics.Diamond → ChZfcBoundary03NotRadialAndT5) ∧
    ((∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
      [CompletelyNormalSpace Y], SeparatePoints Y ∧
        ∀ K : Set Y, IsClosed K → SeparableSpace K → FirstCountableTopology K) →
      ¬ ChZfcBoundary03NotRadialAndT5) := by
  constructor
  · intro h
    exact ⟨OstaszewskiCompact h, inferInstance, compactSpace_ostaszewskiCompact h,
      t2Space_ostaszewskiCompact h, not_radialSpace_ostaszewskiCompact h,
      completelyNormalSpace_ostaszewskiCompact h⟩
  · rintro h ⟨Y, _, _, _, hn, _⟩
    exact hn (radial_of_separable_firstCountable (h Y).1 (h Y).2)

end TopologyByExample.CompactHausdorff
