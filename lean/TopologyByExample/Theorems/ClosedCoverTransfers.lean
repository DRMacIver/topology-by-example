/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FactorTransfers

/-!
# Transfers along a finite closed cover

For a disjoint sum or a wedge at closed points, the inclusions are closed
embeddings and their images cover the target. This suffices for several
convergence, compactness and separation properties, without requiring any
separation hypothesis on the summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Factors

universe u

variable {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Two closed embeddings that together cover the codomain. -/
structure ClosedCover (X Y Z : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] where
  /-- The first map. -/
  f : X → Z
  /-- The second map. -/
  g : Y → Z
  /-- The first summand is closed. -/
  left : IsClosedEmbedding f
  /-- The second summand is closed. -/
  right : IsClosedEmbedding g
  /-- Every point lies in at least one summand. -/
  cover : range f ∪ range g = univ

namespace ClosedCover

/-- The two clopen summands cover their disjoint sum. -/
def sum : ClosedCover X Y (X ⊕ Y) where
  f := Sum.inl
  g := Sum.inr
  left := .inl
  right := .inr
  cover := eq_univ_of_forall fun z ↦ by
    cases z with
    | inl x => exact Or.inl (mem_range_self _)
    | inr y => exact Or.inr (mem_range_self _)

/-- Gluing at closed points gives two closed summands. -/
def wedge [hx : HasClosedPoint X] [hy : HasClosedPoint Y] :
    ClosedCover X Y (ClosedPointWedge X Y) := by
  let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
  refine ⟨e.symm ∘ WedgeAt.inl,e.symm ∘ WedgeAt.inr,
    e.symm.isClosedEmbedding.comp (WedgeAt.isClosedEmbedding_inl
      (ClosedPointWedge.isClosed_canonicalBasepoint hy)),
    e.symm.isClosedEmbedding.comp (WedgeAt.isClosedEmbedding_inr
      (ClosedPointWedge.isClosed_canonicalBasepoint hx)),?_⟩
  rw [range_comp,range_comp,← image_union,WedgeAt.range_inl_union_range_inr,
    image_univ,e.symm.surjective.range_eq]

variable (c : ClosedCover X Y Z)

theorem split (S : Set Z) : S = c.f '' (c.f ⁻¹' S) ∪ c.g '' (c.g ⁻¹' S) := by
  rw [image_preimage_eq_inter_range,image_preimage_eq_inter_range,← inter_union_distrib_left,
    c.cover,inter_univ]

theorem isClosed {S : Set Z} (h : IsClosed (c.f ⁻¹' S)) (k : IsClosed (c.g ⁻¹' S)) :
    IsClosed S := by
  rw [c.split S]
  exact (c.left.isClosedMap _ h).union (c.right.isClosedMap _ k)

theorem isOpen {S : Set Z} (h : IsOpen (c.f ⁻¹' S)) (k : IsOpen (c.g ⁻¹' S)) : IsOpen S :=
  isClosed_compl_iff.mp (c.isClosed h.isClosed_compl k.isClosed_compl)

include c

theorem anti_iff : AnticompactSpace Z ↔ AnticompactSpace X ∧ AnticompactSpace Y := by
  refine ⟨fun _ ↦ ⟨anticompact c.left.isEmbedding,anticompact c.right.isEmbedding⟩,
    fun ⟨h,k⟩ ↦ ⟨?_⟩⟩
  intro S hs
  rw [c.split S]
  exact ((h.finite_of_isCompact _ (c.left.isCompact_preimage hs)).image _).union
    ((k.finite_of_isCompact _ (c.right.isCompact_preimage hs)).image _)

theorem kc_iff : KCSpace Z ↔ KCSpace X ∧ KCSpace Y := by
  have aux {A : Type u} [TopologicalSpace A] {f : A → Z} (hf : IsEmbedding f)
      (h : KCSpace Z) : KCSpace A := by
    refine ⟨fun S hs ↦ ?_⟩
    simpa only [hf.injective.preimage_image] using
      (h.isClosed_of_isCompact _ (hs.image hf.continuous)).preimage hf.continuous
  exact ⟨fun h ↦ ⟨aux c.left.isEmbedding h,aux c.right.isEmbedding h⟩,
    fun ⟨h,k⟩ ↦ ⟨fun _ hs ↦ c.isClosed
      (h.isClosed_of_isCompact _ (c.left.isCompact_preimage hs))
      (k.isClosed_of_isCompact _ (c.right.isCompact_preimage hs))⟩⟩

theorem omega_iff :
    (∀ S : Set Z, S.Countable → IsCompact (closure S)) ↔
    (∀ S : Set X, S.Countable → IsCompact (closure S)) ∧
    (∀ S : Set Y, S.Countable → IsCompact (closure S)) := by
  have aux {A : Type u} [TopologicalSpace A] {f : A → Z} (hf : IsClosedEmbedding f)
      (h : ∀ S : Set Z, S.Countable → IsCompact (closure S)) (S : Set A) (hs : S.Countable) :
      IsCompact (closure S) := by
    rw [hf.isInducing.isCompact_iff,← hf.closure_image_eq]
    exact h _ (hs.image _)
  refine ⟨fun h ↦ ⟨aux c.left h,aux c.right h⟩,fun ⟨h,k⟩ S hs ↦ ?_⟩
  rw [c.split S,closure_union,c.left.closure_image_eq,c.right.closure_image_eq]
  exact ((h _ (hs.preimage c.left.injective)).image c.left.continuous).union
    ((k _ (hs.preimage c.right.injective)).image c.right.continuous)

theorem countable_iff : Countable Z ↔ Countable X ∧ Countable Y := by
  refine ⟨fun _ ↦ ⟨c.left.injective.countable,c.right.injective.countable⟩,fun ⟨_,_⟩ ↦ ?_⟩
  exact countable_univ_iff.mp (c.cover ▸ (Set.countable_range c.f).union (Set.countable_range c.g))

theorem hereditaryLindelof_iff :
    HereditarilyLindelofSpace Z ↔ HereditarilyLindelofSpace X ∧ HereditarilyLindelofSpace Y := by
  refine ⟨fun _ ↦ ⟨hereditarilyLindelof c.left.isEmbedding,
    hereditarilyLindelof c.right.isEmbedding⟩,fun ⟨_,_⟩ ↦ ⟨?_⟩⟩
  intro S _
  rw [c.split S]
  exact ((HereditarilyLindelofSpace.isLindelof _).image c.left.continuous).union
    ((HereditarilyLindelofSpace.isLindelof _).image c.right.continuous)

theorem noetherian_iff :
    NoetherianSpace Z ↔ NoetherianSpace X ∧ NoetherianSpace Y := by
  refine ⟨fun _ ↦ ⟨c.left.isInducing.noetherianSpace,c.right.isInducing.noetherianSpace⟩,
    fun ⟨_,_⟩ ↦ noetherianSpace_iff_isCompact.mpr ?_⟩
  intro S
  rw [c.split S]
  exact ((NoetherianSpace.isCompact _).image c.left.continuous).union
    ((NoetherianSpace.isCompact _).image c.right.continuous)

theorem pSpace_iff : PSpace Z ↔ PSpace X ∧ PSpace Y :=
  ⟨fun _ ↦ ⟨PSpace.of_isInducing c.left.isInducing,PSpace.of_isInducing c.right.isInducing⟩,
    fun ⟨_,_⟩ ↦ ⟨fun _ hs ↦ c.isOpen (isOpen_of_isGδ (hs.preimage c.left.continuous))
      (isOpen_of_isGδ (hs.preimage c.right.continuous))⟩⟩

theorem alexandrov_iff :
    AlexandrovDiscrete Z ↔ AlexandrovDiscrete X ∧ AlexandrovDiscrete Y := by
  refine ⟨fun _ ↦ ⟨c.left.isInducing.alexandrovDiscrete,c.right.isInducing.alexandrovDiscrete⟩,
    fun ⟨_,_⟩ ↦ ⟨fun S h ↦ c.isOpen ?_ ?_⟩⟩
  · rw [preimage_sInter]
    exact isOpen_iInter₂ fun U hu ↦ (h U hu).preimage c.left.continuous
  rw [preimage_sInter]
  exact isOpen_iInter₂ fun U hu ↦ (h U hu).preimage c.right.continuous

theorem td_iff : TDSpace Z ↔ TDSpace X ∧ TDSpace Y := by
  have aux {A : Type u} [TopologicalSpace A] {f : A → Z} (hf : IsEmbedding f)
      (h : TDSpace Z) : TDSpace A := by
    constructor
    intro x
    simpa only [Set.preimage_singleton,hf.injective.eq_iff,ofPred_eq_eq_singleton] using
      (h.isLocallyClosed_singleton (f x)).preimage hf.continuous
  refine ⟨fun h ↦ ⟨aux c.left.isEmbedding h,aux c.right.isEmbedding h⟩,fun ⟨h,k⟩ ↦ ⟨?_⟩⟩
  intro z
  rcases c.cover.symm.subset (mem_univ z) with ⟨x,rfl⟩|⟨y,rfl⟩
  · simpa only [image_singleton] using (h.isLocallyClosed_singleton x).image
      c.left.isInducing c.left.isClosed_range.isLocallyClosed
  simpa only [image_singleton] using (k.isLocallyClosed_singleton y).image
    c.right.isInducing c.right.isClosed_range.isLocallyClosed

theorem unique_iff :
    UniqueSequentialLimitsSpace Z ↔
      UniqueSequentialLimitsSpace X ∧ UniqueSequentialLimitsSpace Y := by
  refine ⟨fun _ ↦ ⟨uniqueLimits c.left.isEmbedding,uniqueLimits c.right.isEmbedding⟩,
    fun ⟨h,k⟩ ↦ ⟨?_⟩⟩
  intro u a b ha hb
  have aux {A : Type u} [TopologicalSpace A] {f : A → Z} (hf : IsClosedEmbedding f)
      (h : UniqueSequentialLimitsSpace A) (hr : ∃ᶠ n in atTop, u n ∈ range f) : a = b := by
    obtain ⟨φ,hφ,hp⟩ := extraction_of_frequently_atTop hr
    choose v hv using hp
    obtain ⟨x,rfl⟩ := hf.isClosed_range.mem_of_tendsto (ha.comp hφ.tendsto_atTop)
      (Eventually.of_forall fun i ↦ ⟨v i,hv i⟩)
    obtain ⟨y,rfl⟩ := hf.isClosed_range.mem_of_tendsto (hb.comp hφ.tendsto_atTop)
      (Eventually.of_forall fun i ↦ ⟨v i,hv i⟩)
    apply congrArg f
    apply h.eq_of_tendsto (u := v) <;> rw [hf.isInducing.tendsto_nhds_iff]
    · simpa only [comp_def,hv] using ha.comp hφ.tendsto_atTop
    simpa only [comp_def,hv] using hb.comp hφ.tendsto_atTop
  by_cases hr : ∃ᶠ n in atTop, u n ∈ range c.f
  · exact aux c.left h hr
  exact aux c.right k ((not_frequently.mp hr).mono fun _ hn ↦
    (c.cover.symm.subset (mem_univ _)).resolve_left hn).frequently


theorem limitPoint_iff :
    (∀ S : Set Z, S.Infinite → ∃ z, AccPt z (𝓟 S)) ↔
    (∀ S : Set X, S.Infinite → ∃ x, AccPt x (𝓟 S)) ∧
    (∀ S : Set Y, S.Infinite → ∃ y, AccPt y (𝓟 S)) := by
  refine ⟨fun h ↦ ⟨fun S hs ↦ PointExtension.acc c.left (h _ (hs.image c.left.injective.injOn)),
    fun S hs ↦ PointExtension.acc c.right (h _ (hs.image c.right.injective.injOn))⟩,?_⟩
  rintro ⟨h,k⟩ S hs
  have aux {A : Type u} [TopologicalSpace A] {f : A → Z} (hf : IsEmbedding f)
      (ha : ∃ a, AccPt a (𝓟 (f ⁻¹' S))) : ∃ z, AccPt z (𝓟 S) := by
    obtain ⟨a,ha⟩ := ha
    refine ⟨f a,accPt_iff_nhds.mpr fun V hv ↦ ?_⟩
    obtain ⟨b,⟨hb,hb'⟩,hne⟩ := accPt_iff_nhds.mp ha _
      (hf.continuous.continuousAt.preimage_mem_nhds hv)
    exact ⟨f b,⟨hb,hb'⟩,fun he ↦ hne (hf.injective he)⟩
  rcases (c.f ⁻¹' S).finite_or_infinite with hS|hS
  · refine aux c.right.isEmbedding (k _ fun ht ↦ hs ?_)
    rw [c.split S]
    exact (hS.image _).union (ht.image _)
  exact aux c.left.isEmbedding (h _ hS)

theorem extent (h : ∀ S : Set Z, ¬ S.Countable → ∃ z, AccPt z (𝓟 S)) :
    (∀ S : Set X, ¬ S.Countable → ∃ x, AccPt x (𝓟 S)) ∧
    (∀ S : Set Y, ¬ S.Countable → ∃ y, AccPt y (𝓟 S)) := by
  have aux {A : Type u} [TopologicalSpace A] {f : A → Z} (hf : IsClosedEmbedding f)
      (S : Set A) (hs : ¬ S.Countable) : ∃ x, AccPt x (𝓟 S) := by
    apply PointExtension.acc hf
    exact h _ fun hc ↦ hs (by
      simpa only [hf.injective.preimage_image] using hc.preimage hf.injective)
  exact ⟨aux c.left,aux c.right⟩

private theorem nhds {z : Z} {S : Set Z}
    (h : ∀ x, c.f x = z → c.f ⁻¹' S ∈ 𝓝 x)
    (k : ∀ y, c.g y = z → c.g ⁻¹' S ∈ 𝓝 y) : S ∈ 𝓝 z := by
  rw [← mem_interior_iff_mem_nhds,interior_eq_compl_closure_compl,c.split Sᶜ,
    closure_union,c.left.closure_image_eq,c.right.closure_image_eq,preimage_compl,
    preimage_compl,closure_compl,closure_compl]
  rintro (⟨x,hx,he⟩|⟨y,hy,he⟩)
  · exact hx (mem_interior_iff_mem_nhds.mpr (h x he))
  exact hy (mem_interior_iff_mem_nhds.mpr (k y he))

private theorem local_union (P : Set Z → Prop) (he : P ∅)
    (hu : ∀ S T, P S → P T → P (S ∪ T)) (z : Z)
    (h : ∀ x, c.f x = z → ∃ U ∈ 𝓝 x, P (c.f '' U))
    (k : ∀ y, c.g y = z → ∃ V ∈ 𝓝 y, P (c.g '' V)) : ∃ S ∈ 𝓝 z, P S := by
  have aux {A : Type u} [TopologicalSpace A] {f : A → Z} (hf : Injective f)
      (h : ∀ a, f a = z → ∃ U ∈ 𝓝 a, P (f '' U)) :
      ∃ S, P S ∧ ∀ a, f a = z → f ⁻¹' S ∈ 𝓝 a := by
    by_cases hz : z ∈ range f
    · obtain ⟨a,ha⟩ := hz
      obtain ⟨U,hU,hp⟩ := h a ha
      exact ⟨_,hp,fun b hb ↦ (hf (ha.trans hb.symm)) ▸
        mem_of_superset hU (subset_preimage_image f U)⟩
    exact ⟨∅,he,fun a ha ↦ (hz ⟨a,ha⟩).elim⟩
  obtain ⟨S,hs,hm⟩ := aux c.left.injective h
  obtain ⟨T,ht,hn⟩ := aux c.right.injective k
  exact ⟨_,c.nhds (fun x hx ↦ mem_of_superset (hm _ hx) (preimage_mono subset_union_left))
    (fun y hy ↦ mem_of_superset (hn _ hy) (preimage_mono subset_union_right)),hu S T hs ht⟩

theorem locallyCompact_iff :
    LocallyCompactSpace Z ↔ LocallyCompactSpace X ∧ LocallyCompactSpace Y := by
  refine ⟨fun _ ↦ ⟨c.left.locallyCompactSpace,c.right.locallyCompactSpace⟩,
    fun ⟨_,_⟩ ↦ ⟨fun z W hw ↦ ?_⟩⟩
  have aux {A : Type u} [TopologicalSpace A] [LocallyCompactSpace A] {f : A → Z}
      (hf : Continuous f) (a : A) (ha : f a = z) :
      ∃ S ∈ 𝓝 a, f '' S ⊆ W ∧ IsCompact (f '' S) := by
    obtain ⟨S,hs,he,hc⟩ := LocallyCompactSpace.local_compact_nhds a (f ⁻¹' W)
      (hf.continuousAt.preimage_mem_nhds (ha.symm ▸ hw))
    exact ⟨S,hs,image_subset_iff.mpr he,hc.image hf⟩
  exact c.local_union (fun S ↦ S ⊆ W ∧ IsCompact S) ⟨empty_subset _,isCompact_empty⟩
    (fun _ _ s t ↦ ⟨union_subset s.1 t.1,s.2.union t.2⟩) z
    (aux c.left.continuous) (aux c.right.continuous)

theorem locallyRelativelyCompact_iff :
    LocallyRelativelyCompactSpace Z ↔
      LocallyRelativelyCompactSpace X ∧ LocallyRelativelyCompactSpace Y := by
  simp only [locallyRelativelyCompactSpace_iff_closed]
  constructor
  · intro h
    have aux {A : Type u} [TopologicalSpace A] {f : A → Z} (hf : IsClosedEmbedding f)
        (a : A) : ∃ S ∈ 𝓝 a, IsClosed S ∧ IsCompact S := by
      obtain ⟨S,hs,hc,hk⟩ := h (f a)
      exact ⟨_,hf.continuous.continuousAt.preimage_mem_nhds hs,
        hc.preimage hf.continuous,hf.isCompact_preimage hk⟩
    exact ⟨aux c.left,aux c.right⟩
  rintro ⟨h,k⟩ z
  refine c.local_union (fun S ↦ IsClosed S ∧ IsCompact S) ⟨isClosed_empty,isCompact_empty⟩
    (fun _ _ s t ↦ ⟨s.1.union t.1,s.2.union t.2⟩) z ?_ ?_
  · intro x _
    obtain ⟨S,hs,hc,hk⟩ := h x
    exact ⟨S,hs,c.left.isClosedMap _ hc,hk.image c.left.continuous⟩
  intro y _
  obtain ⟨S,hs,hc,hk⟩ := k y
  exact ⟨S,hs,c.right.isClosedMap _ hc,hk.image c.right.continuous⟩


private theorem rank_step (n : ℕ) :
    cbDerivedSetIter n univ ⊆ c.f '' cbDerivedSetIter n univ ∪ c.g '' cbDerivedSetIter n univ := by
  have aux {A : Type u} [TopologicalSpace A] {f : A → Z} (hf : IsClosedEmbedding f)
      (S : Set A) (z : Z) (hz : z ∈ closure ((f '' S) \ {z}))
      (hc : IsClosed S) : z ∈ f '' cbDerivedSet S := by
    obtain ⟨x,hx,rfl⟩ := (hf.isClosedMap _ hc).closure_subset (closure_mono sdiff_subset hz)
    refine ⟨x,⟨hx,?_⟩,rfl⟩
    rw [hf.isInducing.closure_eq_preimage_closure_image,image_sdiff hf.injective,image_singleton]
    exact hz
  have hclosed {A : Type u} [TopologicalSpace A] (m : ℕ) :
      IsClosed (cbDerivedSetIter m (univ : Set A)) := by
    induction m with
    | zero => exact isClosed_univ
    | succ m hm =>
      rw [← closure_subset_iff_isClosed]
      intro a ha
      have hsub : cbDerivedSetIter (m+1) (univ : Set A) ⊆ cbDerivedSetIter m univ :=
        fun _ h ↦ h.1
      refine ⟨hm.closure_subset (closure_mono hsub ha),?_⟩
      by_contra hn
      apply hn
      refine closure_mono ?_ ha
      exact fun x hx ↦ ⟨hx.1,fun he ↦ hn ((show x = a from he) ▸ hx.2)⟩
  induction n with
  | zero => simp only [cbDerivedSetIter,image_univ,c.cover,Subset.rfl]
  | succ n ih =>
    rintro z ⟨_,hz⟩
    have hm := closure_mono (sdiff_subset_sdiff ih (Subset.rfl : ({z} : Set Z) ⊆ {z})) hz
    rw [union_sdiff_distrib,closure_union] at hm
    exact hm.imp (fun h ↦ aux c.left _ z h (hclosed n)) (fun h ↦ aux c.right _ z h (hclosed n))

theorem rank_iff : FiniteCantorBendixsonRankSpace Z ↔
    FiniteCantorBendixsonRankSpace X ∧ FiniteCantorBendixsonRankSpace Y := by
  refine ⟨fun _ ↦ ⟨PointExtension.rank_reflect c.left.isEmbedding,
    PointExtension.rank_reflect c.right.isEmbedding⟩,fun ⟨h,k⟩ ↦ ?_⟩
  obtain ⟨m,hm⟩ := h.exists_cbDerivedSetIter_eq_empty
  obtain ⟨n,hn⟩ := k.exists_cbDerivedSetIter_eq_empty
  have aux {A : Type u} [TopologicalSpace A] {j : ℕ} (hj : cbDerivedSetIter j (univ : Set A) = ∅)
      (l : ℕ) : cbDerivedSetIter (j+l) (univ : Set A) = ∅ := by
    induction l with
    | zero => exact hj
    | succ l ih =>
      rw [Nat.add_succ,cbDerivedSetIter,ih]
      exact eq_empty_iff_forall_notMem.mpr fun _ h ↦ h.1
  refine ⟨m+n,subset_empty_iff.mp ((c.rank_step _).trans ?_)⟩
  rw [aux hm n,Nat.add_comm,aux hn m,image_empty,image_empty,union_empty]

end ClosedCover

theorem sum_submetric_iff : SubmetrizableSpace (X ⊕ Y) ↔
    SubmetrizableSpace X ∧ SubmetrizableSpace Y := by
  refine ⟨fun _ ↦ ⟨submetrizable (ClosedCover.sum (Y := Y)).left.isEmbedding,
    submetrizable (ClosedCover.sum (X := X)).right.isEmbedding⟩,
    fun ⟨hx,hy⟩ ↦ ?_⟩
  have hs := hx.exists_metrizable_le.choose_spec.2
  have ht := hy.exists_metrizable_le.choose_spec.2
  refine ⟨@instTopologicalSpaceSum X Y
    hx.exists_metrizable_le.choose hy.exists_metrizable_le.choose,
    sup_le_sup (coinduced_mono hx.exists_metrizable_le.choose_spec.1)
      (coinduced_mono hy.exists_metrizable_le.choose_spec.1),?_⟩
  let := hx.exists_metrizable_le.choose
  let := hy.exists_metrizable_le.choose
  infer_instance

theorem wedge_fallback (h : ¬(HasClosedPoint X ∧ HasClosedPoint Y)) :
    Subsingleton (ClosedPointWedge X Y) := by
  constructor
  rintro (⟨hx,_⟩|_) (⟨hy,_⟩|_)
  · exact (h hx).elim
  · exact (h hx).elim
  · exact (h hy).elim
  rfl

end TopologyByExample.Factors
