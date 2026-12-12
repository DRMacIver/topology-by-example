/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateTransfers
import all TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# Covering properties of the Alexandroff duplicate

A sequence in the base without a cluster point gives an infinite closed set of isolated
points in the duplicate. Conversely, sequence cluster points lift unless an isolated
outer point occurs infinitely often, in which case it is itself a cluster point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem eventual_avoid {u : ℕ → AlexandroffDuplicate X}
    (h : ¬∃ y, ∃ᶠ n in atTop, u n = outer y) {F : Set X} (hf : F.Finite) :
    ∀ᶠ n in atTop, u n ∉ outer '' F := by
  have hs : ∀ᶠ n in atTop, ∀ y ∈ F, ¬ u n = outer y :=
    hf.eventually_all.mpr fun y _ ↦ not_frequently.mp fun hy ↦ h ⟨y, hy⟩
  exact hs.mono fun _ hn ⟨y, hy, he⟩ ↦ hn y hy he.symm

private theorem converges_inner {u : ℕ → AlexandroffDuplicate X} {x : X}
    (ht : Tendsto (fst ∘ u) atTop (𝓝 x))
    (h : ¬∃ y, ∃ᶠ n in atTop, u n = outer y) : Tendsto u atTop (𝓝 (inner x)) := by
  refine tendsto_nhds.mpr fun W ho hw ↦ ?_
  obtain ⟨U, F, hu, hx, hf, hb⟩ := exists_block ho hw
  have hm : ∀ᶠ n in atTop, fst (u n) ∈ U := ht (hu.mem_nhds hx)
  exact (hm.and (eventual_avoid h hf)).mono fun _ hn ↦ hb hn

theorem countablyCompactSpace_iff :
    CountablyCompactSpace (AlexandroffDuplicate X) ↔ CountablyCompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.countablyCompactSpace, fun h ↦ ?_⟩
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
  by_cases hr : ∃ y, ∃ᶠ n in atTop, u n = outer y
  · obtain ⟨y, hy⟩ := hr
    exact ⟨outer y, trivial, mapClusterPt_iff_frequently.mpr fun _ hw ↦
      hy.mono fun _ he ↦ he.symm ▸ mem_of_mem_nhds hw⟩
  obtain ⟨x, _, hx⟩ := (isCountablyCompact_univ_iff.mpr h).seq_clusterPt
    (fst ∘ u) (Eventually.of_forall fun _ ↦ trivial)
  refine ⟨inner x, trivial, mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_⟩
  obtain ⟨V, hVW, hv, hvx⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, F, ho, hu, hf, hb⟩ := exists_block hv hvx
  exact ((mapClusterPt_iff_frequently.mp hx U (ho.mem_nhds hu)).and_eventually
    (eventual_avoid hr hf)).mono fun _ hn ↦ hVW (hb hn)

theorem seqCompactSpace_iff :
    SeqCompactSpace (AlexandroffDuplicate X) ↔ SeqCompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.seqCompactSpace, fun h ↦ ⟨fun u _ ↦ ?_⟩⟩
  by_cases hr : ∃ y, ∃ᶠ n in atTop, u n = outer y
  · obtain ⟨y, hy⟩ := hr
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hy
    exact ⟨outer y, trivial, φ, hφ, tendsto_const_nhds.congr
      (fun i ↦ (he i).symm)⟩
  obtain ⟨x, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq (fst ∘ u)
  refine ⟨inner x, trivial, φ, hφ, converges_inner ht ?_⟩
  rintro ⟨y, hy⟩
  exact hy (hφ.tendsto_atTop.eventually (not_frequently.mp (fun hh ↦ hr ⟨y, hh⟩)))

private theorem closed_isolated_of_not_countablyCompact (h : ¬ CountablyCompactSpace X) :
    ∃ S : Set (AlexandroffDuplicate X), S.Infinite ∧ IsClosed S ∧ ∀ x ∈ S, IsOpen {x} := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_seq_clusterPt] at h
  push Not at h
  obtain ⟨u, _, hu⟩ := h
  have he (x : X) : ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, u n ∉ U := by
    have hx := hu x trivial
    rw [mapClusterPt_iff_frequently] at hx
    push Not at hx
    exact hx
  have hi : (range u).Infinite := by
    intro hf
    have hev : ∀ᶠ n in atTop, ∀ x ∈ range u, u n ≠ x := by
      refine hf.eventually_all.mpr fun x _ ↦ ?_
      obtain ⟨U, hm, he'⟩ := he x
      exact he'.mono fun n hn hne ↦ hn (hne.symm ▸ mem_of_mem_nhds hm)
    obtain ⟨n, hn⟩ := hev.exists
    exact hn _ (mem_range_self _) rfl
  refine ⟨outer '' range u, hi.image (fun _ _ _ _ hx ↦ outer_inj.mp hx), ?_, ?_⟩
  · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_)
    induction z using induction with
    | outer y =>
      exact mem_of_superset ((isOpen_singleton_outer y).mem_nhds rfl)
        (singleton_subset_iff.mpr hz)
    | inner x =>
      obtain ⟨U, hm, he'⟩ := he x
      obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hm
      obtain ⟨N, hN⟩ := eventually_atTop.mp he'
      refine mem_of_superset ((isOpen_block hv ((finite_Iio N).image u)).mem_nhds
        (show inner x ∈ block V _ from ⟨hx, by simp⟩)) ?_
      rintro _ hp ⟨_, ⟨n, rfl⟩, rfl⟩
      exact hp.2 ⟨u n, ⟨n, lt_of_not_ge fun hge ↦ hN n hge (hs hp.1), rfl⟩, rfl⟩
  · rintro _ ⟨x, _, rfl⟩
    exact isOpen_singleton_outer x

theorem pseudocompactSpace_iff :
    PseudocompactSpace (AlexandroffDuplicate X) ↔ CountablyCompactSpace X := by
  constructor
  · intro hp
    by_contra hn
    obtain ⟨_, hi, hc, ho⟩ := closed_isolated_of_not_countablyCompact hn
    exact not_pseudocompactSpace_of_isClosed_of_isOpen_singleton hi hc ho hp
  · intro h
    have := countablyCompactSpace_iff.mpr h
    infer_instance

theorem limitPointCompact_iff :
    (∀ s : Set (AlexandroffDuplicate X), s.Infinite → ∃ x, AccPt x (𝓟 s)) ↔
      CountablyCompactSpace X := by
  constructor
  · intro hp
    by_contra hn
    obtain ⟨S, hi, hc, ho⟩ := closed_isolated_of_not_countablyCompact hn
    obtain ⟨x, hx⟩ := hp S hi
    by_cases hs : x ∈ S
    · obtain ⟨y, ⟨he, _⟩, hy⟩ := accPt_iff_nhds.mp hx _ ((ho x hs).mem_nhds rfl)
      exact hy he
    · obtain ⟨y, ⟨he, hy⟩, _⟩ := accPt_iff_nhds.mp hx _ (hc.isOpen_compl.mem_nhds hs)
      exact he hy
  · intro h
    have := countablyCompactSpace_iff.mpr h
    exact limitPointCompact_of_countablyCompactSpace

theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (AlexandroffDuplicate X) ↔ SigmaCompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.sigmaCompactSpace, fun h ↦ ?_⟩
  obtain ⟨K, hk, he⟩ := h.isSigmaCompact_univ
  exact ⟨⟨fun n ↦ fst ⁻¹' K n, fun n ↦ compact_preimage (hk n), by
    rw [← preimage_iUnion, he, preimage_univ]⟩⟩

theorem locallyRelativelyCompactSpace_iff :
    LocallyRelativelyCompactSpace (AlexandroffDuplicate X) ↔ LocallyRelativelyCompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.locallyRelativelyCompactSpace,
    fun h ↦ locallyRelativelyCompactSpace_iff_closed.mpr fun p ↦ ?_⟩
  induction p using induction with
  | outer x => exact ⟨_, (isOpen_singleton_outer x).mem_nhds rfl,
      (isClopen_singleton_outer x).1, isCompact_singleton⟩
  | inner x =>
    obtain ⟨K, hm, hc, hk⟩ := locallyRelativelyCompactSpace_iff_closed.mp h x
    exact ⟨fst ⁻¹' K, continuous_fst.continuousAt.preimage_mem_nhds hm,
      hc.preimage continuous_fst, compact_preimage hk⟩

theorem omegaBounded_iff :
    (∀ S : Set (AlexandroffDuplicate X), S.Countable → IsCompact (closure S)) ↔
      ∀ S : Set X, S.Countable → IsCompact (closure S) := by
  constructor
  · intro h S hs
    have he : closure S = inner ⁻¹' closure (inner '' S) :=
      innerEmbedding.isInducing.closure_eq_preimage_closure_image _
    rw [he]
    exact closedInnerEmbedding.isCompact_preimage (h _ (hs.image inner))
  · intro h S hs
    exact (compact_preimage (h _ (hs.image fst))).of_isClosed_subset isClosed_closure
      (closure_minimal (subset_preimage_image _ _ |>.trans (preimage_mono subset_closure))
        (isClosed_closure.preimage continuous_fst))

theorem lindelofSpace_iff :
    LindelofSpace (AlexandroffDuplicate X) ↔ LindelofSpace X := by
  classical
  refine ⟨fun _ ↦ closedInnerEmbedding.LindelofSpace, fun h ↦ ?_⟩
  refine isLindelof_univ_iff.mp (isLindelof_iff_countable_subcover.mpr fun U hu hc ↦ ?_)
  choose g hg using fun p ↦ mem_iUnion.mp (hc (mem_univ p))
  choose V F hv hx hf hb using fun x ↦ exists_block (hu _) (hg (inner x))
  obtain ⟨I, hi, hI⟩ := (isLindelof_univ (X := X)).elim_countable_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let A := ⋃ x ∈ I, F x
  have ha : A.Countable := hi.biUnion fun x _ ↦ (hf x).countable
  refine ⟨(g ∘ inner) '' I ∪ (g ∘ outer) '' A, (hi.image _).union (ha.image _), fun p _ ↦ ?_⟩
  obtain ⟨x, hxi, hxv⟩ := mem_iUnion₂.mp (hI (mem_univ (fst p)))
  by_cases he : p ∈ outer '' F x
  · obtain ⟨y, hy, rfl⟩ := he
    exact mem_iUnion₂.mpr ⟨_, Or.inr ⟨y, mem_iUnion₂.mpr ⟨x, hxi, hy⟩, rfl⟩, hg _⟩
  · exact mem_iUnion₂.mpr ⟨_, Or.inl ⟨x, hxi, rfl⟩, hb x ⟨hxv, he⟩⟩

omit [TopologicalSpace X] in
private theorem inner_cover {U : Set (Set (AlexandroffDuplicate X))} (hc : ⋃₀ U = univ) :
    ⋃₀ ((inner ⁻¹' ·) '' U) = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (inner x))
  exact mem_sUnion.mpr ⟨_, ⟨W, hw, rfl⟩, hx⟩

private theorem inner_open {U : Set (Set (AlexandroffDuplicate X))}
    (ho : ∀ W ∈ U, IsOpen W) : ∀ V ∈ ((inner ⁻¹' ·) '' U), IsOpen V := by
  rintro _ ⟨W, hw, rfl⟩
  exact (ho W hw).preimage continuous_inner

private def pointFinite {Y : Type*} (V : Set (Set Y)) :=
  ∀ x, {v : V | x ∈ (v : Set Y)}.Finite

private theorem lift_refinement {U : Set (Set (AlexandroffDuplicate X))}
    (ho : ∀ W ∈ U, IsOpen W) (hc : ⋃₀ U = univ)
    {V : Set (Set X)} (hv : ∀ v ∈ V, IsOpen v) (hV : ⋃₀ V = univ)
    (hr : ∀ v ∈ V, ∃ W ∈ ((inner ⁻¹' ·) '' U), v ⊆ W) :
    ∃ T : Set (Set (AlexandroffDuplicate X)), (∀ t ∈ T, IsOpen t) ∧ ⋃₀ T = univ ∧
      (LocallyFinite (fun v : V ↦ (v : Set X)) →
        LocallyFinite (fun t : T ↦ (t : Set (AlexandroffDuplicate X)))) ∧
      (pointFinite V → pointFinite T) ∧ ∀ t ∈ T, ∃ W ∈ U, t ⊆ W := by
  classical
  have he (v : V) : ∃ W ∈ U, (v : Set X) ⊆ inner ⁻¹' W := by
    obtain ⟨_, ⟨W, hw, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨W, hw, hs⟩
  choose W hw hs using he
  let L (v : V) := (fst ⁻¹' (v : Set X)) ∩ W v
  have hl (v : V) : IsOpen (L v) :=
    (isOpen_fst_preimage (hv _ v.property)).inter (ho _ (hw v))
  have hi (x : X) : inner x ∈ ⋃ v, L v := by
    obtain ⟨v, h, hx⟩ := mem_sUnion.mp (hV.symm ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨⟨v, h⟩, hx, hs ⟨v, h⟩ hx⟩
  let A := (⋃ v, L v)ᶜ
  let D (a : A) := ({a.val} : Set (AlexandroffDuplicate X))
  have hd (a : A) : IsOpen (D a) := by
    rcases a with ⟨p, hp⟩
    induction p using induction with
    | inner x => exact (hp (hi x)).elim
    | outer x => exact isOpen_singleton_outer x
  have hdf : LocallyFinite D := by
    intro p
    by_cases hp : p ∈ A
    · let a : A := ⟨p, hp⟩
      refine ⟨D a, (hd a).mem_nhds rfl, (finite_singleton a).subset ?_⟩
      rintro b ⟨q, hq, hq'⟩
      exact Subtype.ext ((show q = b.val from hq).symm.trans hq')
    · exact ⟨_, (isOpen_iUnion hl).mem_nhds (not_not.mp hp), finite_empty.subset
        (fun a ⟨q, (heq : q = a.val), hq⟩ ↦ (a.property (heq ▸ hq)).elim)⟩
  let G := Sum.elim L D
  refine ⟨range G, forall_mem_range.mpr ?_, ?_, ?_, ?_, forall_mem_range.mpr ?_⟩
  · exact fun i ↦ Sum.rec (motive := fun i ↦ IsOpen (G i)) hl hd i
  · rw [sUnion_range]
    apply eq_univ_of_forall
    intro p
    by_cases hp : p ∈ A
    · exact mem_iUnion.mpr ⟨Sum.inr ⟨p, hp⟩, rfl⟩
    obtain ⟨v, hv'⟩ := mem_iUnion.mp (not_not.mp hp)
    exact mem_iUnion.mpr ⟨Sum.inl v, hv'⟩
  · intro lf
    have hl' : LocallyFinite L :=
      (lf.preimage_continuous continuous_fst).subset fun _ ↦ inter_subset_left
    exact (hl'.sumElim hdf).on_range
  · intro pf p
    have hf : {i | p ∈ G i}.Finite := finite_preimage_inl_and_inr.mp
      ⟨(pf (fst p)).subset (fun _ h ↦ h.1), hdf.point_finite p⟩
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (hf.image G).subset
    rintro _ ⟨⟨_, ⟨i, rfl⟩⟩, h, rfl⟩
    exact ⟨i, h, rfl⟩
  · rintro (v | a)
    · exact ⟨W v, hw v, inter_subset_right⟩
    · obtain ⟨u, hu, ha⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ a.val)
      exact ⟨u, hu, singleton_subset_iff.mpr ha⟩

theorem paracompactSpace_iff :
    ParacompactSpace (AlexandroffDuplicate X) ↔ ParacompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.paracompactSpace, fun h ↦
    paracompactSpace_iff_sets.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨_, hv, hV, hl, hr⟩ :=
    paracompactSpace_iff_sets.mp h _ (inner_open ho) (inner_cover hc)
  obtain ⟨T, ht, hT, lf, _, hs⟩ := lift_refinement ho hc hv hV hr
  exact ⟨T, ht, hT, lf hl, hs⟩

theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (AlexandroffDuplicate X) ↔ CountablyParacompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.countablyParacompactSpace, fun h ↦ ⟨fun U hu ho hc ↦ ?_⟩⟩
  obtain ⟨_, hv, hV, hl, hr⟩ :=
    h.locallyFinite_refinement _ (hu.image _) (inner_open ho) (inner_cover hc)
  obtain ⟨T, ht, hT, lf, _, hs⟩ := lift_refinement ho hc hv hV hr
  exact ⟨T, ht, hT, lf hl, hs⟩

theorem metacompactSpace_iff :
    MetacompactSpace (AlexandroffDuplicate X) ↔ MetacompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.metacompactSpace, fun h ↦ ⟨fun U ho hc ↦ ?_⟩⟩
  obtain ⟨_, hv, hV, hl, hr⟩ := h.pointFinite_refinement _ (inner_open ho) (inner_cover hc)
  obtain ⟨T, ht, hT, _, pf, hs⟩ := lift_refinement ho hc hv hV hr
  exact ⟨T, ht, hT, pf hl, hs⟩

theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (AlexandroffDuplicate X) ↔ CountablyMetacompactSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.countablyMetacompactSpace, fun h ↦ ⟨fun U hu ho hc ↦ ?_⟩⟩
  obtain ⟨_, hv, hV, hl, hr⟩ :=
    h.pointFinite_refinement _ (hu.image _) (inner_open ho) (inner_cover hc)
  obtain ⟨T, ht, hT, _, pf, hs⟩ := lift_refinement ho hc hv hV hr
  exact ⟨T, ht, hT, pf hl, hs⟩

omit [TopologicalSpace X] in
private theorem cover_by_layers (S : Set (AlexandroffDuplicate X)) :
    S ⊆ inner '' (fst '' S) ∪ outer '' (fst '' S) := by
  intro p hp
  induction p using induction with
  | inner x => exact Or.inl ⟨x, ⟨_, hp, rfl⟩, rfl⟩
  | outer x => exact Or.inr ⟨x, ⟨_, hp, rfl⟩, rfl⟩

theorem anticompactSpace_iff :
    AnticompactSpace (AlexandroffDuplicate X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    exact ⟨fun K hk ↦ (finite_image_iff innerEmbedding.injective.injOn).mp
      (h.finite_of_isCompact _ (hk.image continuous_inner))⟩
  · intro h
    refine ⟨fun S hs ↦ ?_⟩
    have hf := h.finite_of_isCompact _ (hs.image continuous_fst)
    exact ((hf.image inner).union (hf.image outer)).subset (cover_by_layers S)

omit [TopologicalSpace X] in
theorem finite_iff : Finite (AlexandroffDuplicate X) ↔ Finite X := by
  constructor
  · intro h
    exact Finite.of_injective (inner : X → AlexandroffDuplicate X) (fun _ _ he ↦ inner_inj.mp he)
  · intro h
    have hs := (toFinite (univ : Set X)).subset (subset_univ (fst '' (univ :
      Set (AlexandroffDuplicate X))))
    exact finite_univ_iff.mp (((hs.image inner).union (hs.image outer)).subset
      (cover_by_layers univ))

theorem countableExtent_reflect
    (h : ∀ S : Set (AlexandroffDuplicate X), ¬ S.Countable → ∃ p, AccPt p (𝓟 S)) :
    ∀ S : Set X, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) :=
  countableExtent_of_isClosedEmbedding closedInnerEmbedding h

theorem countableExtent_preserve [T1Space X]
    (h : ∀ S : Set X, ¬ S.Countable → ∃ x, AccPt x (𝓟 S)) :
    ∀ S : Set (AlexandroffDuplicate X), ¬ S.Countable → ∃ p, AccPt p (𝓟 S) := by
  intro S hs
  obtain ⟨x, hx⟩ := h (fst '' S) (fun hc ↦ hs (((hc.image inner).union
    (hc.image outer)).mono (cover_by_layers S)))
  refine ⟨inner x, accPt_iff_nhds.mpr fun W hw ↦ ?_⟩
  obtain ⟨V, hs', hv, hm⟩ := mem_nhds_iff.mp hw
  obtain ⟨U, F, ho, hu, hf, hb⟩ := exists_block hv hm
  have hF : IsOpen (U \ (F \ {x})) := ho.sdiff (hf.sdiff.isClosed)
  obtain ⟨_, ⟨⟨hy, hn⟩, ⟨p, hp, rfl⟩⟩, hne⟩ := accPt_iff_nhds.mp hx _
    (hF.mem_nhds ⟨hu, fun h ↦ h.2 rfl⟩)
  refine ⟨p, ⟨hs' (hb ⟨hy, ?_⟩), hp⟩, fun he ↦ hne (congrArg fst he)⟩
  rintro ⟨z, hz, rfl⟩
  exact hn ⟨hz, hne⟩

theorem scatteredSpace_iff :
    ScatteredSpace (AlexandroffDuplicate X) ↔ ScatteredSpace X := by
  refine ⟨fun _ ↦ ScatteredSpace.of_injective innerEmbedding.injective continuous_inner,
    fun _ ↦ scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_⟩
  by_cases ho : ∃ y, outer y ∈ S
  · obtain ⟨y, hy⟩ := ho
    exact ⟨_, hy, _, (isOpen_singleton_outer y).mem_nhds rfl, inter_subset_left⟩
  apply ScatteredSpace.exists_isolated_of_isEmbedding innerEmbedding _ hs
  intro p hp
  induction p using induction with
  | outer y => exact (ho ⟨y, hp⟩).elim
  | inner y => exact mem_range_self y

theorem sequentiallyDiscreteSpace_iff :
    SequentiallyDiscreteSpace (AlexandroffDuplicate X) ↔ SequentiallyDiscreteSpace X := by
  constructor
  · intro h
    exact ⟨fun u x ht ↦ (h.eventually_eq_of_tendsto _ _
      ((continuous_inner.tendsto x).comp ht)).mono fun _ he ↦ inner_inj.mp he⟩
  · intro h
    refine ⟨fun u p ht ↦ ?_⟩
    induction p using induction with
    | outer y => exact ht ((isOpen_singleton_outer y).mem_nhds rfl)
    | inner y =>
      have hf := h.eventually_eq_of_tendsto _ _ ((continuous_fst.tendsto _).comp ht)
      have hn : ∀ᶠ n in atTop, u n ≠ outer y :=
        ht ((isOpen_compl_singleton_outer y).mem_nhds (inner_ne_outer y y))
      refine (hf.and hn).mono fun n h ↦ ?_
      have he : fst (u n) = y := h.1
      have h' := h.2
      generalize u n = p at he h' ⊢
      induction p using induction with
      | inner x => exact inner_inj.mpr he
      | outer x => exact (h' (outer_inj.mpr he)).elim

theorem uniqueSequentialLimitsSpace_iff :
    UniqueSequentialLimitsSpace (AlexandroffDuplicate X) ↔ UniqueSequentialLimitsSpace X := by
  constructor
  · intro h
    exact ⟨fun {u x y} hx hy ↦ inner_inj.mp (h.eq_of_tendsto
      ((continuous_inner.tendsto x).comp hx) ((continuous_inner.tendsto y).comp hy))⟩
  · intro h
    refine ⟨fun {u x y} hx hy ↦ ?_⟩
    have houter (x : X) (y : AlexandroffDuplicate X)
        (h₁ : Tendsto u atTop (𝓝 (outer x))) (h₂ : Tendsto u atTop (𝓝 y)) : outer x = y := by
      by_contra hn
      have hp : ∀ᶠ n in atTop, u n = outer x := h₁ ((isOpen_singleton_outer x).mem_nhds rfl)
      have hq : ∀ᶠ n in atTop, u n ≠ outer x :=
        h₂ ((isOpen_compl_singleton_outer x).mem_nhds (Ne.symm hn))
      obtain ⟨_, he, hne⟩ := (hp.and hq).exists
      exact hne he
    induction x using induction with
    | outer x => exact houter x y hx hy
    | inner x =>
      induction y using induction with
      | outer y => exact (houter y _ hy hx).symm
      | inner y =>
        exact inner_inj.mpr (h.eq_of_tendsto ((continuous_fst.tendsto _).comp hx)
          ((continuous_fst.tendsto _).comp hy))

private theorem image_derived (S : Set X) :
    inner '' cbDerivedSet S = cbDerivedSet (inner '' S) := by
  have he (x : X) :
      x ∈ closure (S \ {x}) ↔ inner x ∈ closure ((inner '' S) \ {inner x}) := by
    rw [innerEmbedding.isInducing.closure_eq_preimage_closure_image,
      image_sdiff innerEmbedding.injective, image_singleton]
    rfl
  ext p
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨mem_image_of_mem _ hx.1, (he x).mp hx.2⟩
  · rintro ⟨⟨x, hx, rfl⟩, hm⟩
    exact ⟨x, ⟨hx, (he x).mpr hm⟩, rfl⟩

private theorem monotone_derived {S T : Set (AlexandroffDuplicate X)} (h : S ⊆ T) :
    cbDerivedSet S ⊆ cbDerivedSet T :=
  fun _ hx ↦ ⟨h hx.1, closure_mono (sdiff_subset_sdiff h subset_rfl) hx.2⟩

private theorem derived_bounds (n : ℕ) :
    cbDerivedSetIter (n + 1) (univ : Set (AlexandroffDuplicate X)) ⊆
      inner '' cbDerivedSetIter n univ ∧
    inner '' cbDerivedSetIter n univ ⊆
      cbDerivedSetIter n (univ : Set (AlexandroffDuplicate X)) := by
  induction n with
  | zero =>
    refine ⟨?_, subset_univ _⟩
    intro p hp
    induction p using induction with
    | inner x => exact ⟨x, trivial, rfl⟩
    | outer x =>
      obtain ⟨_, hy, _, hn⟩ := mem_closure_iff.mp hp.2 _ (isOpen_singleton_outer x) rfl
      exact (hn hy).elim
  | succ n ih =>
    simp only [cbDerivedSetIter, image_derived]
    exact ⟨monotone_derived ih.1, monotone_derived ih.2⟩

theorem finiteCantorBendixsonRankSpace_iff :
    FiniteCantorBendixsonRankSpace (AlexandroffDuplicate X) ↔ FiniteCantorBendixsonRankSpace X := by
  constructor
  · rintro ⟨n, hn⟩
    refine ⟨n, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
    have hm := (derived_bounds (X := X) n).2 (mem_image_of_mem _ hx)
    rw [hn] at hm
    exact hm
  · rintro ⟨n, hn⟩
    refine ⟨n + 1, ?_⟩
    exact subset_empty_iff.mp (by simpa only [hn, image_empty] using
      (derived_bounds (X := X) n).1)

theorem hasNontrivialConvergentSequence_iff :
    HasNontrivialConvergentSequence (AlexandroffDuplicate X) ↔
      HasNontrivialConvergentSequence X := by
  constructor
  · rintro ⟨u, p, hi, ht⟩
    have lift (j : X → AlexandroffDuplicate X) (hj : ∀ x, fst (j x) = x)
        (h : ∃ᶠ n in atTop, ∃ y, u n = j y) : HasNontrivialConvergentSequence X := by
      obtain ⟨φ, hφ, hy⟩ := extraction_of_frequently_atTop h
      choose y he using hy
      refine ⟨y, fst p, ?_, ?_⟩
      · intro a b hab
        exact hφ.injective (hi ((he a).trans ((congrArg j hab).trans (he b).symm)))
      · exact (((continuous_fst.tendsto _).comp ht).comp hφ.tendsto_atTop).congr
          fun n ↦ (congrArg fst (he n)).trans (hj _)
    by_cases h : ∃ᶠ n in atTop, ∃ y, u n = inner y
    · exact lift _ fst_inner h
    · refine lift _ fst_outer ((not_frequently.mp h).mono ?_).frequently
      intro n hn
      generalize u n = p at hn ⊢
      induction p using induction with
      | inner x => exact (hn ⟨x, rfl⟩).elim
      | outer x => exact ⟨x, rfl⟩
  · rintro ⟨u, x, hi, ht⟩
    exact ⟨inner ∘ u, inner x, innerEmbedding.injective.comp hi,
      (continuous_inner.tendsto x).comp ht⟩

omit [TopologicalSpace X] in
theorem cocountable_counterexample [Uncountable X] :
    PseudocompactSpace (CocountableTopology X) ∧
      ¬ PseudocompactSpace (AlexandroffDuplicate (CocountableTopology X)) := by
  refine ⟨inferInstance, fun hp ↦ ?_⟩
  have := pseudocompactSpace_iff.mp hp
  have : CompactSpace (CocountableTopology X) := LindelofSpace.compactSpace
  have := CocountableTopology.uncountable (X := X)
  exact infinite_univ ((CocountableTopology.isCompact_iff_finite (X := X)).mp isCompact_univ)

theorem hasIsolatedPoint [Nonempty X] : HasIsolatedPoint (AlexandroffDuplicate X) :=
  ⟨⟨_, isOpen_singleton_outer (Classical.arbitrary X)⟩⟩

theorem hasClosedPoint [Nonempty X] : HasClosedPoint (AlexandroffDuplicate X) :=
  ⟨⟨_, (isClopen_singleton_outer (Classical.arbitrary X)).1⟩⟩

private theorem open_outer_subset {S : Set (AlexandroffDuplicate X)} (hs : S ⊆ range outer) :
    IsOpen S := by
  refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
  obtain ⟨x, rfl⟩ := hs hp
  exact ⟨_, singleton_subset_iff.mpr hp, isOpen_singleton_outer x, rfl⟩

theorem regularSpace_iff :
    RegularSpace (AlexandroffDuplicate X) ↔ RegularSpace X := by
  refine ⟨fun _ ↦ innerEmbedding.isInducing.regularSpace, fun _ ↦
    RegularSpace.of_exists_mem_nhds_isClosed_subset fun p W hw ↦ ?_⟩
  induction p using induction with
  | outer x =>
    exact ⟨_, (isOpen_singleton_outer x).mem_nhds rfl, (isClopen_singleton_outer x).1,
      singleton_subset_iff.mpr (mem_of_mem_nhds hw)⟩
  | inner x =>
    obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hw
    obtain ⟨U, F, ho, hu, hf, hb⟩ := exists_block hv hx
    obtain ⟨K, hm, hc, hk⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hu)
    refine ⟨block K F, ?_, (hc.preimage continuous_fst).sdiff
      (open_outer_subset (image_subset_range _ _)), ?_⟩
    · obtain ⟨O, hOK, hO, hxo⟩ := mem_nhds_iff.mp hm
      exact mem_of_superset ((isOpen_block hO hf).mem_nhds
        (show inner x ∈ block O F from ⟨hxo, by simp⟩))
          (sdiff_subset_sdiff (preimage_mono hOK) subset_rfl)
    · exact (sdiff_subset_sdiff (preimage_mono hk) subset_rfl).trans (hb.trans hs)

theorem totallySeparatedSpace_iff :
    TotallySeparatedSpace (AlexandroffDuplicate X) ↔ TotallySeparatedSpace X := by
  simp only [totallySeparatedSpace_iff_exists_isClopen]
  constructor
  · intro h x y hn
    obtain ⟨U, hu, hx, hy⟩ := h (innerEmbedding.injective.ne hn)
    exact ⟨_, hu.preimage continuous_inner, hx, hy⟩
  · intro h p q hn
    induction p using induction with
    | outer x => exact ⟨_, isClopen_singleton_outer x, rfl, Ne.symm hn⟩
    | inner x =>
      induction q using induction with
      | outer y => exact ⟨_, (isClopen_singleton_outer y).compl, hn, not_not.mpr rfl⟩
      | inner y =>
        obtain ⟨U, hu, hx, hy⟩ := h (show x ≠ y from fun he ↦ hn (congrArg inner he))
        exact ⟨_, hu.preimage continuous_fst, hx, hy⟩

theorem discreteTopology_iff :
    DiscreteTopology (AlexandroffDuplicate X) ↔ DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton, discreteTopology_iff_isOpen_singleton]
  constructor
  · intro h x
    have he : inner ⁻¹' {inner x} = {x} := Set.ext fun _ ↦ inner_inj
    rw [← he]
    exact (h (inner x)).preimage continuous_inner
  · intro h p
    induction p using induction with
    | outer x => exact isOpen_singleton_outer x
    | inner x =>
      have he : {inner x} = block {x} {x} := by
        ext z
        induction z using induction <;> simp [block]
      rw [he]
      exact isOpen_block (h x) (finite_singleton x)

private theorem lift_separated {S T : Set (AlexandroffDuplicate X)}
    (hs : Disjoint S (closure T)) (ht : Disjoint (closure S) T)
    (h : SeparatedNhds (inner ⁻¹' S) (inner ⁻¹' T)) : SeparatedNhds S T := by
  obtain ⟨U, V, hu, hv, hsu, htv, hd⟩ := h
  let W (A B : Set (AlexandroffDuplicate X)) (P : Set X) :=
    (fst ⁻¹' P \ closure B) ∪ (A ∩ range outer)
  have ho (A B : Set (AlexandroffDuplicate X)) {P : Set X} (hp : IsOpen P) :
      IsOpen (W A B P) :=
    ((isOpen_fst_preimage hp).sdiff isClosed_closure).union
      (open_outer_subset inter_subset_right)
  have hsub {A B : Set (AlexandroffDuplicate X)} {P : Set X}
      (hab : Disjoint A (closure B)) (ha : inner ⁻¹' A ⊆ P) : A ⊆ W A B P := by
    intro q hq
    induction q using induction with
    | inner x => exact Or.inl ⟨ha hq, disjoint_left.mp hab hq⟩
    | outer x => exact Or.inr ⟨hq, mem_range_self x⟩
  refine ⟨_, _, ho S T hu, ho T S hv, hsub hs hsu, hsub ht.symm htv, disjoint_left.mpr ?_⟩
  rintro p (⟨hp, hn⟩ | ⟨hp, _⟩) (⟨hp', hn'⟩ | ⟨hp', _⟩)
  · exact disjoint_left.mp hd hp hp'
  · exact hn (subset_closure hp')
  · exact hn' (subset_closure hp)
  · exact disjoint_left.mp hs hp (subset_closure hp')

theorem normalSpace_iff :
    NormalSpace (AlexandroffDuplicate X) ↔ NormalSpace X := by
  refine ⟨fun _ ↦ closedInnerEmbedding.normalSpace, fun _ ↦ ⟨fun S T hs ht hd ↦ ?_⟩⟩
  exact lift_separated (by rwa [ht.closure_eq]) (by rwa [hs.closure_eq])
    (normal_separation (hs.preimage continuous_inner) (ht.preimage continuous_inner)
      (hd.preimage inner))

theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (AlexandroffDuplicate X) ↔ CompletelyNormalSpace X := by
  refine ⟨fun _ ↦ innerEmbedding.isInducing.completelyNormalSpace,
    fun _ ↦ ⟨fun {S T} hs ht ↦ separatedNhds_iff_disjoint.mp
      (lift_separated ht hs (separatedNhds_iff_disjoint.mpr ?_))⟩⟩
  exact completely_normal
    ((hs.preimage inner).mono_left (continuous_inner.closure_preimage_subset _))
    ((ht.preimage inner).mono_right (continuous_inner.closure_preimage_subset _))

theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (AlexandroffDuplicate X) ↔ CompletelyRegularSpace X := by
  classical
  refine ⟨fun _ ↦ innerEmbedding.isInducing.completelyRegularSpace,
    fun _ ↦ ⟨fun p K hk hp ↦ ?_⟩⟩
  induction p using induction with
  | outer x =>
    refine ⟨({outer x} : Set _).piecewise (fun _ ↦ 0) (fun _ ↦ 1),
      Continuous.piecewise ?_ continuous_const continuous_const, by simp, ?_⟩
    · simp [(isClopen_singleton_outer x).frontier_eq]
    · exact fun y hy ↦ piecewise_eq_of_notMem _ _ _ (fun he ↦ hp (he ▸ hy))
  | inner x =>
    obtain ⟨U, F, hu, hx, hf, hb⟩ := exists_block hk.isOpen_compl hp
    obtain ⟨f, hfc, hf0, hf1⟩ := CompletelyRegularSpace.completely_regular_isOpen x U hu hx
    have hc : IsClopen (outer '' F) := by
      refine ⟨?_, open_outer_subset (image_subset_range _ _)⟩
      rw [← biUnion_of_singleton (outer '' F)]
      exact (hf.image outer).isClosed_biUnion
        (by rintro _ ⟨y, _, rfl⟩; exact (isClopen_singleton_outer y).1)
    refine ⟨(outer '' F).piecewise (fun _ ↦ 1) (f ∘ fst),
      Continuous.piecewise ?_ continuous_const (hfc.comp continuous_fst), ?_, ?_⟩
    · simp [hc.frontier_eq]
    · simp [piecewise, hf0]
    · intro y hy
      by_cases he : y ∈ outer '' F
      · exact piecewise_eq_of_mem _ _ _ he
      rw [piecewise_eq_of_notMem _ _ _ he]
      exact hf1 (show fst y ∈ Uᶜ from fun hm ↦ hb ⟨hm, he⟩ hy)

private def exceptions (S : Set (AlexandroffDuplicate X)) (x : X) :=
  {y | outer y ∈ S ∧ y ⤳ x}

private theorem infinite_exceptions {S : Set (AlexandroffDuplicate X)} {x : X}
    (hi : (exceptions S x).Infinite) : inner x ∈ seqClosure S := by
  let f := Set.Infinite.natEmbedding _ hi
  refine ⟨fun n ↦ outer (f n).val, fun n ↦ (f n).property.1, tendsto_nhds.mpr fun W ho hw ↦ ?_⟩
  obtain ⟨U, F, hu, hx, hf, hb⟩ := exists_block ho hw
  have he : Tendsto (fun n ↦ (f n).val) atTop cofinite :=
    (Subtype.val_injective.comp f.injective).tendsto_cofinite.mono_left atTop_le_cofinite
  have hn : ∀ᶠ n in atTop, (f n).val ∉ F := he (show Fᶜ ∈ cofinite by simpa using hf)
  exact hn.mono fun n h ↦ hb ⟨(f n).property.2.mem_open hu hx, by simpa using h⟩

private theorem closure_projection {S : Set (AlexandroffDuplicate X)} {x : X}
    (hx : inner x ∈ closure S) {F : Set X} (hf : F.Finite) :
    x ∈ closure (fst '' (S \ outer '' F)) := by
  rw [mem_closure_iff]
  intro U hu hm
  obtain ⟨p, ⟨hp, hn⟩, hs⟩ := mem_closure_iff.mp hx _ (isOpen_block hu hf)
    (show inner x ∈ block U F from ⟨hm, by simp⟩)
  exact ⟨_, hp, p, ⟨hs, hn⟩, rfl⟩

private theorem outer_specializes {u : ℕ → AlexandroffDuplicate X} {x y : X}
    (ht : Tendsto (fst ∘ u) atTop (𝓝 x)) (hy : ∃ᶠ n in atTop, u n = outer y) : y ⤳ x := by
  apply specializes_iff_forall_open.mpr
  intro U ho hx
  obtain ⟨n, he, hm⟩ := (hy.and_eventually (ht.eventually (ho.eventually_mem hx))).exists
  simpa [he] using hm

theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (AlexandroffDuplicate X) ↔ FrechetUrysohnSpace X := by
  refine ⟨fun _ ↦ innerEmbedding.isInducing.frechetUrysohnSpace,
    fun _ ↦ ⟨fun S p hp ↦ ?_⟩⟩
  induction p using induction with
  | outer y =>
    obtain ⟨_, (rfl : _ = outer y), hm⟩ :=
      mem_closure_iff.mp hp _ (isOpen_singleton_outer y) rfl
    exact subset_seqClosure hm
  | inner x =>
    by_cases hf : (exceptions S x).Finite
    · obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp (closure_projection hp hf)
      choose u hu he using hv
      have ht' : Tendsto (fst ∘ u) atTop (𝓝 x) := (show fst ∘ u = v from funext he).symm ▸ ht
      refine ⟨u, fun n ↦ (hu n).1, converges_inner ht' ?_⟩
      rintro ⟨y, hy⟩
      obtain ⟨n, hn⟩ := hy.exists
      exact (hu n).2 ⟨y, ⟨hn ▸ (hu n).1, outer_specializes ht' hy⟩, hn.symm⟩
    · exact infinite_exceptions hf

private theorem closed_projection [SequentialSpace X] {S : Set (AlexandroffDuplicate X)}
    (hs : IsSeqClosed S) (F : Set X) :
    IsClosed {x | ∃ p ∈ S \ outer '' F, fst p ⤳ x} := by
  apply IsSeqClosed.isClosed
  intro u x hu ht
  choose v hv he using hu
  have ht' : Tendsto (fst ∘ v) atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun U ho hx ↦ ?_
    exact (ht.eventually (ho.eventually_mem hx)).mono fun n hn ↦ (he n).mem_open ho hn
  by_cases h : ∃ y, ∃ᶠ n in atTop, v n = outer y
  · obtain ⟨y, hy⟩ := h
    obtain ⟨n, hn⟩ := hy.exists
    exact ⟨outer y, hn ▸ hv n, outer_specializes ht' hy⟩
  · exact ⟨inner x, ⟨hs (fun n ↦ (hv n).1) (converges_inner ht' h), by simp⟩, specializes_refl x⟩

theorem sequentialSpace_iff :
    SequentialSpace (AlexandroffDuplicate X) ↔ SequentialSpace X := by
  refine ⟨fun _ ↦ (IsQuotientMap.of_inverse continuous_inner continuous_fst
    (fun x ↦ fst_inner x)).sequentialSpace, fun _ ↦ ⟨fun S hs ↦ ?_⟩⟩
  apply closure_subset_iff_isClosed.mp
  intro p hp
  induction p using induction with
  | outer y =>
    obtain ⟨_, (rfl : _ = outer y), hm⟩ :=
      mem_closure_iff.mp hp _ (isOpen_singleton_outer y) rfl
    exact hm
  | inner x =>
    by_cases hf : (exceptions S x).Finite
    · have hsub : fst '' (S \ outer '' exceptions S x) ⊆
          {y | ∃ p ∈ S \ outer '' exceptions S x, fst p ⤳ y} := by
        rintro _ ⟨p, hm, rfl⟩
        exact ⟨p, hm, specializes_refl _⟩
      obtain ⟨p, ⟨hm, hn⟩, he⟩ := closure_minimal hsub (closed_projection hs _)
        (closure_projection hp hf)
      induction p using induction with
      | outer y => exact (hn ⟨y, ⟨hm, he⟩, rfl⟩).elim
      | inner y =>
        refine hs (x := fun _ ↦ inner y) (fun _ ↦ hm) (tendsto_nhds.mpr fun U ho hx ↦ ?_)
        exact Eventually.of_forall fun _ ↦ he.mem_open (ho.preimage continuous_inner) hx
    · exact hs.seqClosure_eq ▸ infinite_exceptions hf

end TopologyByExample.AlexandroffDuplicate
