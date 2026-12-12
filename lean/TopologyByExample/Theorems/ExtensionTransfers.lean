/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Operators.DuplicateTransfers
import all TopologyByExample.Operators.DuplicateTransfers
import all TopologyByExample.Theorems.DuplicateCovering

/-!
# Convergence and hereditary properties of one-point extensions

Isolate the roles of the inclusion and the new point. In particular, the
Cantor–Bendixson rank changes by at most one when the old space is open
or when all points outside it are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Function Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace PointExtension

variable {f : X → Y}

theorem tightness (hf : IsEmbedding f) [h : CountablyTightSpace Y] : CountablyTightSpace X := by
  constructor
  intro A x hx
  rw [hf.closure_eq_preimage_closure_image] at hx
  obtain ⟨C,hC,hc,hx⟩ := h.out _ _ hx
  refine ⟨f ⁻¹' C,(preimage_mono hC).trans (hf.injective.preimage_image A).subset,
    hc.preimage hf.injective,?_⟩
  rw [hf.closure_eq_preimage_closure_image,image_preimage_eq_of_subset
    (hC.trans (image_subset_range _ _))]
  exact hx

theorem radial (hf : IsEmbedding f) [h : RadialSpace Y] : RadialSpace X := by
  constructor
  intro A x hx
  rw [hf.closure_eq_preimage_closure_image] at hx
  obtain ⟨S,hne,ho,hw,hS,ht⟩ := h.out _ _ hx
  have hm (z : S) : ∃ x ∈ A, f x = z.val := hS z.property
  choose u hu he using hm
  refine exists_wellOrdered_subset_of_net hu ?_
  rw [hf.isInducing.tendsto_nhds_iff]
  simpa only [comp_def,he] using ht

theorem radial_of_open (hf : IsOpenEmbedding f)
    (hp : ∀ y ∉ range f, ∀ A, y ∈ closure A → y ∈ seqClosure A)
    [h : RadialSpace X] : RadialSpace Y := by
  constructor
  intro A y hy
  by_cases hr : y ∈ range f
  · obtain ⟨x,rfl⟩ := hr
    obtain ⟨S,hne,ho,hw,hS,ht⟩ := h.out (f ⁻¹' A) x
      (hf.isOpenMap.preimage_closure_subset_closure_preimage hy)
    exact exists_wellOrdered_subset_of_net (f := f ∘ Subtype.val) (fun x : S ↦ hS x.property)
      ((hf.continuous.tendsto _).comp ht)
  obtain ⟨u,hu,ht⟩ := hp _ hr _ hy
  exact exists_wellOrdered_subset_of_net hu ht

theorem sequential_closed (hf : IsClosedEmbedding f) [SequentialSpace Y] : SequentialSpace X := by
  constructor
  intro A ha
  have hc : IsSeqClosed (f '' A) := by
    intro u y hu hy
    choose v hv he using hu
    obtain ⟨x,rfl⟩ := hf.isClosed_range.mem_of_tendsto hy
      (Eventually.of_forall fun i ↦ ⟨v i,he i⟩)
    refine ⟨x,ha hv ?_,rfl⟩
    rw [hf.isInducing.tendsto_nhds_iff]
    simpa only [comp_def,he] using hy
  simpa only [hf.injective.preimage_image] using hc.isClosed.preimage hf.continuous

theorem sequential_open (hf : IsOpenEmbedding f) [SequentialSpace Y] : SequentialSpace X := by
  constructor
  intro A ha
  have hc : IsSeqClosed (f '' A ∪ (range f)ᶜ) := by
    intro u y hu hy
    by_cases hr : y ∈ range f
    · obtain ⟨x,rfl⟩ := hr
      obtain ⟨N,hN⟩ := eventually_atTop.mp
        (hy.eventually (hf.isOpen_range.eventually_mem (mem_range_self x)))
      have step (i : ℕ) : ∃ a ∈ A, f a = u (i+N) :=
        (hu _).resolve_right (fun h ↦ h (hN _ (Nat.le_add_left ..)))
      choose v hv he using step
      refine Or.inl ⟨x,ha hv ?_,rfl⟩
      rw [hf.isEmbedding.isInducing.tendsto_nhds_iff]
      simpa only [comp_def,he] using hy.comp (tendsto_add_atTop_nat N)
    exact Or.inr hr
  simpa [preimage_union,hf.injective.preimage_image] using hc.isClosed.preimage hf.continuous

end PointExtension

namespace OpenExtension

theorem radial_iff : RadialSpace (OpenExtension X) ↔ RadialSpace X := by
  refine ⟨fun _ ↦ PointExtension.radial isEmbedding_some, fun _ ↦
    PointExtension.radial_of_open isOpenEmbedding_some ?_⟩
  intro y hy A h
  rw [range_some,mem_compl_iff,not_not,mem_singleton_iff] at hy
  subst y
  obtain ⟨a,ha⟩ := closure_nonempty_iff.mp ⟨_,h⟩
  exact ⟨fun _ ↦ a,fun _ ↦ ha,tendsto_nhds_point _ _⟩

theorem tightness_iff : CountablyTightSpace (OpenExtension X) ↔ CountablyTightSpace X := by
  refine ⟨fun _ ↦ PointExtension.tightness isEmbedding_some,fun h ↦ ⟨?_⟩⟩
  intro A y hy
  cases y with
  | point =>
    obtain ⟨a,ha⟩ := closure_nonempty_iff.mp ⟨_,hy⟩
    exact ⟨{a},singleton_subset_iff.mpr ha,countable_singleton _,
      point_mem_of_isClosed isClosed_closure ⟨a,subset_closure rfl⟩⟩
  | coe x =>
    obtain ⟨C,hC,hc,hx⟩ := h.out (some ⁻¹' A) x
      (isOpenMap_some.preimage_closure_subset_closure_preimage hy)
    exact ⟨some '' C,image_subset_iff.mpr hC,hc.image _,
      image_closure_subset_closure_image continuous_some ⟨x,hx,rfl⟩⟩

theorem sequential_iff : SequentialSpace (OpenExtension X) ↔ SequentialSpace X := by
  refine ⟨fun _ ↦ PointExtension.sequential_open isOpenEmbedding_some,fun _ ↦ ⟨?_⟩⟩
  intro A ha
  rw [← closure_subset_iff_isClosed]
  intro y hy
  cases y with
  | point =>
    obtain ⟨a,ha'⟩ := closure_nonempty_iff.mp ⟨_,hy⟩
    exact ha (fun _ ↦ ha') (tendsto_nhds_point _ _)
  | coe x =>
    exact (ha.preimage continuous_some.seqContinuous).isClosed.closure_subset
      (isOpenMap_some.preimage_closure_subset_closure_preimage hy)

theorem frechet [FrechetUrysohnSpace X] : FrechetUrysohnSpace (OpenExtension X) := by
  constructor
  intro A y hy
  cases y with
  | point =>
    obtain ⟨a,ha⟩ := closure_nonempty_iff.mp ⟨_,hy⟩
    exact ⟨fun _ ↦ a,fun _ ↦ ha,tendsto_nhds_point _ _⟩
  | coe x =>
    obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp
      (show x ∈ closure (some ⁻¹' A) from
        isOpenMap_some.preimage_closure_subset_closure_preimage hy)
    exact ⟨some ∘ u,hu,(continuous_some.tendsto x).comp ht⟩

end OpenExtension

namespace ClosedExtension

theorem radial_reflect [RadialSpace (ClosedExtension X)] : RadialSpace X :=
  PointExtension.radial isEmbedding_some

theorem tightness_reflect [CountablyTightSpace (ClosedExtension X)] : CountablyTightSpace X :=
  PointExtension.tightness isEmbedding_some

theorem sequential_reflect [SequentialSpace (ClosedExtension X)] : SequentialSpace X :=
  PointExtension.sequential_closed isClosedEmbedding_some

theorem frechet_reflect [FrechetUrysohnSpace (ClosedExtension X)] : FrechetUrysohnSpace X :=
  isEmbedding_some.isInducing.frechetUrysohnSpace

end ClosedExtension


namespace CofinitePoint

omit [TopologicalSpace X] in
private theorem small : (range (base : X → CofinitePoint X))ᶜ.Subsingleton := by
  rintro (_ | a) ha (_ | b) hb <;> simp_all

theorem radial_iff : RadialSpace (CofinitePoint X) ↔ RadialSpace X := by
  refine ⟨fun _ ↦ PointExtension.radial openEmbedding.isEmbedding,fun _ ↦
    PointExtension.radial_of_open openEmbedding ?_⟩
  rintro (_ | y) hy A h
  · rcases A.finite_or_infinite with hf|hi
    · have he : A = ⋃ a ∈ A, ({a} : Set (CofinitePoint X)) := by ext; simp
      rw [he,hf.closure_biUnion] at h
      obtain ⟨x,hx⟩ := mem_iUnion.mp h
      obtain ⟨ha,hx⟩ := mem_iUnion.mp hx
      exact ⟨fun _ ↦ x,fun _ ↦ ha,tendsto_const_nhds.mono_right
        (specializes_iff_mem_closure.mpr hx)⟩
    let e := hi.natEmbedding A
    refine ⟨fun n ↦ (e n).val,fun n ↦ (e n).property,?_⟩
    rw [← Nat.cofinite_eq_atTop]
    exact (Subtype.val_injective.comp e.injective).tendsto_cofinite.mono_right cofinite_le
  exact (hy (mem_range_self _)).elim

end CofinitePoint

namespace PointExtension

variable {f : X → Y}

theorem dispersion (hf : IsEmbedding f) (hp : (range f)ᶜ.Subsingleton) :
    HasCountableDispersionSet Y ↔ HasCountableDispersionSet X := by
  constructor
  · intro h
    obtain ⟨D,hc,hd⟩ := h.exists_set
    refine ⟨f ⁻¹' D,hc.preimage hf.injective,hf.isTotallyDisconnected ?_⟩
    exact fun t ht ↦ hd t (ht.trans (image_subset_iff.mpr Subset.rfl))
  intro h
  obtain ⟨D,hc,hd⟩ := h.exists_set
  refine ⟨f '' D ∪ (range f)ᶜ,(hc.image _).union hp.countable,?_⟩
  have he : (f '' D ∪ (range f)ᶜ)ᶜ = f '' Dᶜ := by
    rw [image_compl_eq_range_sdiff_image hf.injective,compl_union,compl_compl,inter_comm]
    rfl
  rw [he]
  exact hf.isTotallyDisconnected_image.mpr hd

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem split (f : X → Y) (S : Set Y) :
    S = f '' (f ⁻¹' S) ∪ (S ∩ (range f)ᶜ) := by
  rw [image_preimage_eq_inter_range,← inter_union_distrib_left,union_compl_self,inter_univ]

theorem noetherian (hf : IsEmbedding f) (hp : (range f)ᶜ.Subsingleton) :
    NoetherianSpace Y ↔ NoetherianSpace X := by
  refine ⟨fun _ ↦ hf.isInducing.noetherianSpace,fun _ ↦ noetherianSpace_iff_isCompact.mpr ?_⟩
  intro S
  rw [split f S]
  exact ((NoetherianSpace.isCompact _).image hf.continuous).union
    (hp.finite.subset inter_subset_right).isCompact

theorem lindelof (hf : IsEmbedding f) (hp : (range f)ᶜ.Subsingleton) :
    HereditarilyLindelofSpace Y ↔ HereditarilyLindelofSpace X := by
  refine ⟨fun _ ↦ ⟨fun _ _ ↦ hf.isLindelof_iff.mpr
    (HereditarilyLindelofSpace.isLindelof _)⟩,fun _ ↦ ⟨?_⟩⟩
  intro S _
  rw [split f S]
  exact ((HereditarilyLindelofSpace.isLindelof _).image hf.continuous).union
    (hp.finite.subset inter_subset_right).isCompact.isLindelof

theorem separable (hf : IsEmbedding f) (hp : (range f)ᶜ.Subsingleton) :
    HereditarilySeparableSpace Y ↔ HereditarilySeparableSpace X := by
  constructor
  · intro h
    refine ⟨fun S ↦ ?_⟩
    have he := hf.comp (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ S))
    exact (Homeomorph.separableSpace_iff he.toHomeomorph).mpr (h.out _)
  intro h
  refine ⟨fun S ↦ ?_⟩
  let g : (f ⁻¹' S) → S := fun x ↦ ⟨f x.val,x.property⟩
  have hg : Continuous g := (hf.continuous.comp continuous_subtypeVal).subtype_mk _
  have he (y : S) (hy : y ∈ (range g)ᶜ) : y.val ∈ (range f)ᶜ := by
    rintro ⟨x,hx⟩
    exact hy ⟨⟨x,show f x ∈ S from hx.symm ▸ y.property⟩,Subtype.ext hx⟩
  have hs : (range g)ᶜ.Subsingleton := fun x hx y hy ↦ Subtype.ext (hp (he x hx) (he y hy))
  have := h.out (f ⁻¹' S)
  apply isSeparable_univ_iff.mp
  rw [← union_compl_self (range g)]
  exact (isSeparable_range hg).union hs.countable.isSeparable

private theorem deriv_lower (hf : IsEmbedding f) (n : ℕ) :
    f '' cbDerivedSetIter n univ ⊆ cbDerivedSetIter n univ := by
  induction n with
  | zero => exact subset_univ _
  | succ n ih =>
    rintro _ ⟨x,⟨hx,hy⟩,rfl⟩
    refine ⟨ih ⟨x,hx,rfl⟩,closure_mono ?_ (image_closure_subset_closure_image
      hf.continuous ⟨x,hy,rfl⟩)⟩
    rintro _ ⟨u,⟨hu,hn⟩,rfl⟩
    exact ⟨ih ⟨u,hu,rfl⟩,fun he ↦ hn (hf.injective he)⟩

theorem rank_reflect (hf : IsEmbedding f) [h : FiniteCantorBendixsonRankSpace Y] :
    FiniteCantorBendixsonRankSpace X := by
  obtain ⟨n,hn⟩ := h.exists_cbDerivedSetIter_eq_empty
  exact ⟨n,image_eq_empty.mp (subset_empty_iff.mp ((deriv_lower hf n).trans hn.subset))⟩

theorem rank_open (hf : IsOpenEmbedding f) (hp : (range f)ᶜ.Subsingleton) :
    FiniteCantorBendixsonRankSpace Y ↔ FiniteCantorBendixsonRankSpace X := by
  refine ⟨fun _ ↦ rank_reflect hf.isEmbedding,fun h ↦ ?_⟩
  have hle (n : ℕ) : f ⁻¹' cbDerivedSetIter n univ ⊆ cbDerivedSetIter n univ := by
    induction n with
    | zero => exact subset_univ _
    | succ n ih =>
      rintro x ⟨hx,hy⟩
      refine ⟨ih hx,closure_mono ?_ (hf.isOpenMap.preimage_closure_subset_closure_preimage hy)⟩
      exact fun y h ↦ ⟨ih h.1,fun he ↦ h.2 (congrArg f (show y = x from he))⟩
  obtain ⟨n,hn⟩ := h.exists_cbDerivedSetIter_eq_empty
  have hsub : cbDerivedSetIter n univ ⊆ (range f)ᶜ := by
    rintro _ hy ⟨x,rfl⟩
    exact hn.subset (hle n hy)
  refine ⟨n+1,eq_empty_iff_forall_notMem.mpr ?_⟩
  rintro y ⟨hy,hc⟩
  obtain ⟨x,hx,hne⟩ := closure_nonempty_iff.mp ⟨_,hc⟩
  exact hne (hp (hsub hx) (hsub hy))

theorem rank_closed (hf : IsEmbedding f) (hp : ∀ y ∉ range f, IsOpen {y}) :
    FiniteCantorBendixsonRankSpace Y ↔ FiniteCantorBendixsonRankSpace X := by
  refine ⟨fun _ ↦ rank_reflect hf,fun h ↦ ?_⟩
  have hle (n : ℕ) : cbDerivedSetIter (n+1) univ ⊆ f '' cbDerivedSetIter n univ := by
    induction n with
    | zero =>
      rintro y ⟨_,hy⟩
      rw [cbDerivedSetIter,image_univ]
      by_contra hn
      obtain ⟨z,hz,_,hz'⟩ := mem_closure_iff.mp hy _ (hp y hn) rfl
      exact hz' hz
    | succ n ih =>
      rintro y ⟨hy,hc⟩
      obtain ⟨x,hx,rfl⟩ := ih hy
      refine ⟨x,⟨hx,?_⟩,rfl⟩
      rw [hf.closure_eq_preimage_closure_image]
      refine closure_mono ?_ hc
      rintro z ⟨hz,hne⟩
      obtain ⟨u,hu,rfl⟩ := ih hz
      exact ⟨u,⟨hu,fun he ↦ hne (congrArg f (show u = x from he))⟩,rfl⟩
  obtain ⟨n,hn⟩ := h.exists_cbDerivedSetIter_eq_empty
  exact ⟨n+1,subset_empty_iff.mp (by simpa [hn] using hle n)⟩

end PointExtension


namespace PointExtension

universe u
variable {A B : Type u} [TopologicalSpace A] [TopologicalSpace B] {f : A → B}

theorem weight (hf : IsEmbedding f) [h : WeightAtMostContinuum B] :
    WeightAtMostContinuum A := by
  obtain ⟨C,hC,hc⟩ := h.out
  refine ⟨(fun V ↦ f ⁻¹' V) '' C,isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,mk_image_le.trans hc⟩
  · rintro _ ⟨V,hV,rfl⟩
    exact (hC.isOpen hV).preimage hf.continuous
  intro x U hx hU
  obtain ⟨V,hV,rfl⟩ := hf.isInducing.isOpen_iff.mp hU
  obtain ⟨W,hW,hw,hsub⟩ := hC.isOpen_iff.mp hV _ hx
  exact ⟨_,⟨W,hW,rfl⟩,hw,preimage_mono hsub⟩

omit [TopologicalSpace A] [TopologicalSpace B] in
private theorem size (F : Set A → Set B) (S : Set B) {C : Set (Set A)} (hc : #C ≤ 𝔠) :
    #(insert S (F '' C) : Set (Set B)) ≤ 𝔠 :=
  mk_insert_le.trans ((add_le_add (mk_image_le.trans hc)
    (one_le_aleph0.trans aleph0_lt_continuum.le)).trans (Cardinal.add_eq_self
      aleph0_lt_continuum.le).le)

theorem acc (hf : IsClosedEmbedding f) {S : Set A} (ha : ∃ y, AccPt y (𝓟 (f '' S))) :
    ∃ x, AccPt x (𝓟 S) := by
  obtain ⟨y,hy⟩ := ha
  rw [accPt_principal_iff_nhdsWithin,← mem_closure_iff_nhdsWithin_neBot] at hy
  obtain ⟨x,rfl⟩ := hf.isClosed_range.closure_subset
    (closure_mono (sdiff_subset.trans (image_subset_range _ _)) hy)
  refine ⟨x,?_⟩
  rw [accPt_principal_iff_nhdsWithin,← mem_closure_iff_nhdsWithin_neBot,
    hf.isEmbedding.closure_eq_preimage_closure_image]
  refine closure_mono ?_ hy
  rintro _ ⟨⟨z,hz,rfl⟩,hn⟩
  exact ⟨z,⟨hz,fun he ↦ hn (congrArg f (show z = x from he))⟩,rfl⟩

end PointExtension

namespace OpenExtension

omit [TopologicalSpace X] in
private theorem small : (range (some : X → OpenExtension X))ᶜ.Subsingleton := by
  rw [range_some,compl_compl]
  exact subsingleton_singleton

theorem weight_iff : WeightAtMostContinuum (OpenExtension X) ↔ WeightAtMostContinuum X := by
  refine ⟨fun _ ↦ PointExtension.weight isEmbedding_some,fun h ↦ ?_⟩
  obtain ⟨C,hC,hc⟩ := h.out
  refine ⟨insert Set.univ ((fun S ↦ some '' S) '' C),isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    PointExtension.size _ _ hc⟩
  · rintro _ (rfl|⟨V,hV,rfl⟩)
    · exact isOpen_univ
    exact isOpen_image_some (hC.isOpen hV)
  intro x U hx hU
  cases x with
  | point =>
    exact ⟨Set.univ,mem_insert _ _,mem_univ _,(eq_univ_of_isOpen_of_point_mem hU hx).symm.subset⟩
  | coe x =>
    obtain ⟨V,hV,hv,hsub⟩ := hC.isOpen_iff.mp (isOpen_iff.mp hU).1 x hx
    exact ⟨_,Or.inr ⟨V,hV,rfl⟩,mem_image_of_mem _ hv,image_subset_iff.mpr hsub⟩

theorem pSpace_iff : PSpace (OpenExtension X) ↔ PSpace X := by
  refine ⟨fun _ ↦ PSpace.of_isInducing isEmbedding_some.isInducing,fun _ ↦ ⟨?_⟩⟩
  intro S hs
  refine isOpen_iff.mpr ⟨isOpen_of_isGδ (hs.preimage continuous_some),?_⟩
  intro hp
  obtain ⟨D,hD,hc,rfl⟩ := hs
  exact eq_univ_of_forall fun x ↦ mem_sInter.mpr fun V hV ↦
    (eq_univ_of_isOpen_of_point_mem (hD _ hV) (mem_sInter.mp hp _ hV)).symm ▸ mem_univ x

theorem isolated_iff [Nonempty X] : HasIsolatedPoint (OpenExtension X) ↔ HasIsolatedPoint X := by
  constructor
  · intro h
    obtain ⟨x,hx⟩ := h.exists_isOpen_singleton
    cases x with
    | point =>
      obtain ⟨a⟩ := ‹Nonempty X›
      exact (some_ne_point a ((eq_univ_of_isOpen_of_point_mem hx rfl).symm.subset
        (mem_univ _))).elim
    | coe x =>
      exact ⟨x,by simpa [Set.preimage_singleton] using hx.preimage continuous_some⟩
  intro h
  obtain ⟨x,hx⟩ := h.exists_isOpen_singleton
  exact ⟨some x,by simpa using isOpen_image_some hx⟩

end OpenExtension

namespace ClosedExtension

omit [TopologicalSpace X] in
private theorem small : (range (some : X → ClosedExtension X))ᶜ.Subsingleton := by
  rw [range_some,compl_compl]
  exact subsingleton_singleton

theorem weight_iff : WeightAtMostContinuum (ClosedExtension X) ↔ WeightAtMostContinuum X := by
  refine ⟨fun _ ↦ PointExtension.weight isEmbedding_some,fun h ↦ ?_⟩
  obtain ⟨C,hC,hc⟩ := h.out
  refine ⟨insert {point} ((fun S ↦ insert point (some '' S)) '' C),
    isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,PointExtension.size _ _ hc⟩
  · rintro _ (rfl|⟨V,hV,rfl⟩)
    · exact isOpen_singleton_point
    exact isOpen_insert_point_image (hC.isOpen hV)
  intro x U hx hU
  cases x with
  | point => exact ⟨_,mem_insert _ _,rfl,singleton_subset_iff.mpr hx⟩
  | coe x =>
    obtain ⟨V,hV,hv,hsub⟩ := hC.isOpen_iff.mp hU.1 x hx
    exact ⟨_,Or.inr ⟨V,hV,rfl⟩,Or.inr (mem_image_of_mem _ hv),
      insert_subset (hU.2 ⟨_,hx⟩) (image_subset_iff.mpr hsub)⟩

theorem pSpace_iff : PSpace (ClosedExtension X) ↔ PSpace X := by
  refine ⟨fun _ ↦ PSpace.of_isInducing isEmbedding_some.isInducing,fun _ ↦ ⟨?_⟩⟩
  intro S hs
  refine ⟨isOpen_of_isGδ (hs.preimage continuous_some),?_⟩
  obtain ⟨D,hD,hc,rfl⟩ := hs
  rintro ⟨x,hx⟩
  exact mem_sInter.mpr fun V hV ↦ point_mem_of_isOpen (hD _ hV) ⟨x,mem_sInter.mp hx _ hV⟩

theorem limitPoint_reflect
    (h : ∀ s : Set (ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  fun _ hs ↦ PointExtension.acc isClosedEmbedding_some (h _ (hs.image some_injective.injOn))

theorem extent_reflect
    (h : ∀ s : Set (ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  fun _ hs ↦ PointExtension.acc isClosedEmbedding_some (h _ fun hc ↦
    hs (by simpa only [some_injective.preimage_image] using hc.preimage some_injective))

theorem anticompact_iff : AnticompactSpace (ClosedExtension X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    exact ⟨fun S hs ↦ (h.finite_of_isCompact _ (hs.image continuous_some)).of_finite_image
      some_injective.injOn⟩
  intro h
  refine ⟨fun S hs ↦ ?_⟩
  have ht := h.finite_of_isCompact _ (isClosedEmbedding_some.isCompact_preimage hs)
  refine ((ht.image some).insert point).subset ?_
  rintro (_ | x) hx
  · exact mem_insert _ _
  exact Or.inr ⟨x,hx,rfl⟩

end ClosedExtension


namespace OnePointTransfers

omit [TopologicalSpace X] in
private theorem small : (range (OnePoint.some : X → OnePoint X))ᶜ.Subsingleton := by
  rw [OnePoint.compl_range_coe]
  exact subsingleton_singleton

end OnePointTransfers

namespace OpenExtension

theorem dispersion_transfer :
    HasCountableDispersionSet (OpenExtension X) ↔ HasCountableDispersionSet X :=
  PointExtension.dispersion isEmbedding_some small

theorem lindelof_transfer :
    HereditarilyLindelofSpace (OpenExtension X) ↔ HereditarilyLindelofSpace X :=
  PointExtension.lindelof isEmbedding_some small

theorem separable_transfer :
    HereditarilySeparableSpace (OpenExtension X) ↔ HereditarilySeparableSpace X :=
  PointExtension.separable isEmbedding_some small

theorem rank_transfer :
    FiniteCantorBendixsonRankSpace (OpenExtension X) ↔ FiniteCantorBendixsonRankSpace X :=
  PointExtension.rank_open isOpenEmbedding_some small

end OpenExtension

namespace ClosedExtension

theorem dispersion_transfer :
    HasCountableDispersionSet (ClosedExtension X) → HasCountableDispersionSet X :=
  (PointExtension.dispersion (isEmbedding_some (X := X)) small).mp

theorem lindelof_transfer :
    HereditarilyLindelofSpace (ClosedExtension X) ↔ HereditarilyLindelofSpace X :=
  PointExtension.lindelof isEmbedding_some small

theorem separable_transfer :
    HereditarilySeparableSpace (ClosedExtension X) ↔ HereditarilySeparableSpace X :=
  PointExtension.separable isEmbedding_some small

theorem rank_transfer :
    FiniteCantorBendixsonRankSpace (ClosedExtension X) ↔ FiniteCantorBendixsonRankSpace X :=
  PointExtension.rank_closed isEmbedding_some (by
    rw [range_some]
    intro y hy
    simp only [mem_compl_iff,mem_singleton_iff,not_not] at hy
    subst y
    exact isOpen_singleton_point)

end ClosedExtension

namespace OnePointTransfers

theorem dispersion_transfer :
    HasCountableDispersionSet (OnePoint X) → HasCountableDispersionSet X :=
  (PointExtension.dispersion (OnePoint.isOpenEmbedding_coe (X := X)).isEmbedding small).mp

theorem lindelof_transfer :
    HereditarilyLindelofSpace X → HereditarilyLindelofSpace (OnePoint X) :=
  (PointExtension.lindelof (OnePoint.isOpenEmbedding_coe.isEmbedding (X := X)) small).mpr

theorem noetherian_transfer :
    NoetherianSpace X → NoetherianSpace (OnePoint X) :=
  (PointExtension.noetherian (OnePoint.isOpenEmbedding_coe.isEmbedding (X := X)) small).mpr

end OnePointTransfers

namespace CofinitePoint

theorem dispersion_transfer :
    HasCountableDispersionSet (CofinitePoint X) ↔ HasCountableDispersionSet X :=
  PointExtension.dispersion openEmbedding.isEmbedding small

theorem noetherian_transfer :
    NoetherianSpace (CofinitePoint X) ↔ NoetherianSpace X :=
  PointExtension.noetherian openEmbedding.isEmbedding small

theorem rank_transfer :
    FiniteCantorBendixsonRankSpace (CofinitePoint X) ↔ FiniteCantorBendixsonRankSpace X :=
  PointExtension.rank_open openEmbedding small

end CofinitePoint


theorem PointExtension.paracompact {f : X → Y} (hf : IsEmbedding f)
    [h : HereditarilyParacompactSpace Y] :
    HereditarilyParacompactSpace X := by
  constructor
  intro S
  have he := hf.comp (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ S))
  exact (Homeomorph.paracompactSpace_iff he.toHomeomorph).mpr (h.out _)

theorem OpenExtension.paracompact_reflect [HereditarilyParacompactSpace (OpenExtension X)] :
    HereditarilyParacompactSpace X :=
  PointExtension.paracompact isEmbedding_some

theorem ClosedExtension.sequence_reflect [h : HasNontrivialConvergentSequence (ClosedExtension X)] :
    HasNontrivialConvergentSequence X := by
  obtain ⟨u,p,hi,ht⟩ := h.out
  have he : ∀ᶠ n in atTop, u n ∈ range ClosedExtension.some := by
    rw [ClosedExtension.range_some,← Nat.cofinite_eq_atTop]
    exact hi.tendsto_cofinite (by simp)
  obtain ⟨x,rfl⟩ := ClosedExtension.isClosed_range_some.mem_of_tendsto ht he
  obtain ⟨N,hN⟩ := eventually_atTop.mp he
  choose v hv using fun n : ℕ ↦ hN (n + N) (Nat.le_add_left ..)
  refine ⟨v,x,fun i j hij ↦ Nat.add_right_cancel
    (hi ((hv i).symm.trans ((congrArg ClosedExtension.some hij).trans (hv j)))),?_⟩
  rw [ClosedExtension.isEmbedding_some.isInducing.tendsto_nhds_iff]
  simpa only [comp_def,hv] using ht.comp (tendsto_add_atTop_nat N)

namespace AlexandroffDuplicate

private theorem lift_limit {S : Set (AlexandroffDuplicate X)} {x : X} {I : Type*}
    {l : Filter I} {u : I → AlexandroffDuplicate X}
    (hu : ∀ i, u i ∈ S \ outer '' exceptions S x) (ht : Tendsto (fst ∘ u) l (𝓝 x)) :
    Tendsto u l (𝓝 (inner x)) := by
  refine tendsto_nhds.mpr fun W ho hw ↦ ?_
  obtain ⟨U,F,hU,hx,hF,hsub⟩ := exists_block ho hw
  have hn : ∀ᶠ i in l, ∀ y ∈ F, u i ≠ outer y := by
    refine hF.eventually_all.mpr fun y _ ↦ not_frequently.mp fun hy ↦ ?_
    have hsp : y ⤳ x := by
      refine specializes_iff_forall_open.mpr fun V hv hx ↦ ?_
      obtain ⟨i,he,hm⟩ := (hy.and_eventually (ht.eventually (hv.eventually_mem hx))).exists
      simpa [he] using hm
    obtain ⟨i,hi⟩ := hy.exists
    exact (hu i).2 ⟨y,⟨hi ▸ (hu i).1,hsp⟩,hi.symm⟩
  exact ((ht.eventually (hU.eventually_mem hx)).and hn).mono fun i h ↦
    hsub ⟨h.1,fun ⟨y,hy,he⟩ ↦ h.2 _ hy he.symm⟩

theorem radial_iff : RadialSpace (AlexandroffDuplicate X) ↔ RadialSpace X := by
  refine ⟨fun _ ↦ PointExtension.radial innerEmbedding,fun h ↦ ⟨?_⟩⟩
  intro S p hp
  by_cases hs : p ∈ seqClosure S
  · obtain ⟨u,hu,ht⟩ := hs
    exact exists_wellOrdered_subset_of_net hu ht
  induction p using induction with
  | outer y =>
    obtain ⟨_,(rfl : _ = outer y),hy⟩ := mem_closure_iff.mp hp _ (isOpen_singleton_outer y) rfl
    exact (hs (subset_seqClosure hy)).elim
  | inner x =>
    have hf : (exceptions S x).Finite := by
      by_contra hn
      exact hs (infinite_exceptions hn)
    obtain ⟨T,hne,ho,hw,hT,ht⟩ := h.out _ _ (closure_projection hp hf)
    choose u hu he using fun t : T ↦ hT t.property
    refine exists_wellOrdered_subset_of_net (f := u) (fun i ↦ (hu i).1) (lift_limit hu ?_)
    simpa only [comp_def,he] using ht

theorem tightness_iff :
    CountablyTightSpace (AlexandroffDuplicate X) ↔ CountablyTightSpace X := by
  refine ⟨fun _ ↦ PointExtension.tightness innerEmbedding,fun h ↦ ⟨?_⟩⟩
  intro S p hp
  by_cases hs : p ∈ seqClosure S
  · obtain ⟨u,hu,ht⟩ := hs
    exact ⟨range u,range_subset_iff.mpr hu,Set.countable_range _,
      mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  induction p using induction with
  | outer y =>
    obtain ⟨_,(rfl : _ = outer y),hy⟩ := mem_closure_iff.mp hp _ (isOpen_singleton_outer y) rfl
    exact (hs (subset_seqClosure hy)).elim
  | inner x =>
    have hf : (exceptions S x).Finite := by
      by_contra hn
      exact hs (infinite_exceptions hn)
    obtain ⟨T,hT,hc,ht⟩ := h.out _ _ (closure_projection hp hf)
    choose u hu he using fun t : T ↦ hT t.property
    have := hc.to_subtype
    let l := Filter.comap (Subtype.val : T → X) (𝓝 x)
    have : l.NeBot := by rwa [← mem_closure_iff_comap_neBot]
    refine ⟨range u,range_subset_iff.mpr (fun t ↦ (hu t).1),Set.countable_range _,
      mem_closure_of_tendsto (lift_limit (l := l) hu ?_) (Eventually.of_forall
        fun n ↦ mem_range_self n)⟩
    simpa only [comp_def,he] using
      (tendsto_comap : Tendsto (Subtype.val : T → X) l (𝓝 x))


theorem dispersion_iff :
    HasCountableDispersionSet (AlexandroffDuplicate X) ↔ HasCountableDispersionSet X := by
  constructor
  · intro h
    obtain ⟨D,hc,hd⟩ := h.exists_set
    refine ⟨inner ⁻¹' D,hc.preimage innerEmbedding.injective,
      innerEmbedding.isTotallyDisconnected ?_⟩
    exact fun t ht ↦ hd t (ht.trans (image_subset_iff.mpr Subset.rfl))
  intro h
  obtain ⟨D,hc,hd⟩ := h.exists_set
  refine ⟨inner '' D,hc.image _,fun S hS hs ↦ ?_⟩
  by_cases ho : ∃ y, outer y ∈ S
  · obtain ⟨y,hy⟩ := ho
    have hc := isClopen_singleton_outer y
    have hsub := hs.subset_or_subset hc.2 hc.1.isOpen_compl disjoint_compl_right
      (by rw [union_compl_self]; exact subset_univ _)
    have he := hsub.resolve_right (fun ht ↦ ht hy rfl)
    exact fun _ hx _ hz ↦ subsingleton_singleton (he hx) (he hz)
  apply innerEmbedding.isTotallyDisconnected_image.mpr hd S _ hs
  intro p hp
  induction p using induction with
  | inner x => exact ⟨x,fun hx ↦ hS hp (mem_image_of_mem inner hx),rfl⟩
  | outer y => exact (ho ⟨y,hp⟩).elim

end AlexandroffDuplicate


private theorem fixed_of_comparable {e : X → Y} (he : IsEmbedding e)
    (h : FixedPointProperty X ∨ T1Space X) {f : Y → Y} (hf : Continuous f)
    {a : X} (hm : ∀ y, f y ∈ range e ∧ (f y ⤳ e a ∨ e a ⤳ f y)) : ∃ y, f y = y := by
  choose g hg using fun x ↦ (hm (e x)).1
  rcases h with h|h
  · have hc : Continuous g := by
      rw [he.isInducing.continuous_iff]
      simpa only [comp_def,hg] using hf.comp he.continuous
    obtain ⟨x,hx⟩ := h.out _ hc
    exact ⟨e x,(hg x).symm.trans (congrArg e hx)⟩
  have hc := (hm (e a)).2
  rw [← hg,he.isInducing.specializes_iff,he.isInducing.specializes_iff] at hc
  exact ⟨e a,(hg a).symm.trans (congrArg e (hc.elim Specializes.eq fun h ↦ h.eq.symm))⟩

theorem OpenExtension.fixed_of_fpp [h : FixedPointProperty X] :
    FixedPointProperty (OpenExtension X) := by
  constructor
  intro f hf
  generalize he : f point = p
  cases p with
  | point => exact ⟨point,he⟩
  | coe x =>
    refine fixed_of_comparable isEmbedding_some (Or.inl h) hf (a := x) fun y ↦ ?_
    have hs := (specializes_point y).map hf
    rw [he] at hs
    refine ⟨?_,Or.inl hs⟩
    rw [range_some]
    intro hy
    rw [show f y = point from hy] at hs
    exact some_ne_point x (point_specializes_iff.mp hs)

theorem ClosedExtension.fixed_of_fpp_or_t1 (h : FixedPointProperty X ∨ T1Space X) :
    FixedPointProperty (ClosedExtension X) := by
  constructor
  intro f hf
  generalize he : f point = p
  cases p with
  | point => exact ⟨point,he⟩
  | coe x =>
    refine fixed_of_comparable isEmbedding_some h hf (a := x) fun y ↦ ?_
    have hs := (point_specializes y).map hf
    rw [he] at hs
    refine ⟨?_,Or.inr hs⟩
    rw [range_some]
    exact fun hy ↦ some_ne_point x (hs.mem_open isOpen_singleton_point hy)

namespace OpenExtension

theorem almost_iff [Nonempty X] : AlmostDiscreteSpace (OpenExtension X) ↔ DiscreteTopology X := by
  have hn : ¬ IsOpen ({point} : Set (OpenExtension X)) := by
    intro h
    obtain ⟨a⟩ := ‹Nonempty X›
    exact some_ne_point a ((eq_univ_of_isOpen_of_point_mem h rfl).symm.subset (mem_univ _))
  constructor
  · rintro ⟨p,_,hp⟩
    have he : point = p := Classical.byContradiction fun h ↦ hn (hp _ h)
    subst p
    exact discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
      simpa [Set.preimage_singleton] using (hp _ (some_ne_point x)).preimage continuous_some
  intro h
  refine ⟨point,hn,?_⟩
  rintro (_ | x) hx
  · exact (hx rfl).elim
  change IsOpen ({some x} : Set (OpenExtension X))
  simpa using isOpen_image_some (isOpen_discrete ({x} : Set X))

end OpenExtension

namespace ClosedExtension

theorem almost_iff [Nonempty X] : AlmostDiscreteSpace (ClosedExtension X) ↔ Subsingleton X := by
  have hn (x : X) : ¬ IsOpen ({some x} : Set (ClosedExtension X)) :=
    fun h ↦ point_ne_some x (point_mem_of_isOpen h (singleton_nonempty _))
  constructor
  · rintro ⟨p,_,hp⟩
    have he (x : X) : some x = p := Classical.byContradiction fun h ↦ hn x (hp _ h)
    exact ⟨fun x y ↦ some_injective ((he x).trans (he y).symm)⟩
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨some x,hn x,?_⟩
  rintro (_ | y) hy
  · exact isOpen_singleton_point
  exact (hy (congrArg some (Subsingleton.elim _ _))).elim

end ClosedExtension

theorem CofinitePoint.sequentiallyCompact : SeqCompactSpace (CofinitePoint X) := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hr : ∃ y, ∃ᶠ n in atTop, u n = y
  · obtain ⟨y,hy⟩ := hr
    obtain ⟨φ,hφ,he⟩ := extraction_of_frequently_atTop hy
    exact ⟨y,trivial,φ,hφ,tendsto_const_nhds.congr fun i ↦ (he i).symm⟩
  refine ⟨point,trivial,id,strictMono_id,?_⟩
  apply Tendsto.mono_right _ cofinite_le
  intro S hs
  have hF : Sᶜ.Finite := hs
  have he : ∀ᶠ i in atTop, ∀ y ∈ Sᶜ, u i ≠ y :=
    hF.eventually_all.mpr fun y _ ↦ not_frequently.mp fun h ↦ hr ⟨y,h⟩
  exact he.mono fun i hi ↦ Classical.byContradiction fun hn ↦ hi _ hn rfl


theorem CofinitePoint.weight_reflect [WeightAtMostContinuum (CofinitePoint X)] :
    WeightAtMostContinuum X :=
  PointExtension.weight openEmbedding.isEmbedding

theorem CofinitePoint.pSpace_reflect [PSpace (CofinitePoint X)] :
    PSpace X :=
  PSpace.of_isInducing openEmbedding.isEmbedding.isInducing

theorem CofinitePoint.paracompact_reflect [HereditarilyParacompactSpace (CofinitePoint X)] :
    HereditarilyParacompactSpace X :=
  PointExtension.paracompact openEmbedding.isEmbedding

theorem OnePointTransfers.weight_reflect [WeightAtMostContinuum (OnePoint X)] :
    WeightAtMostContinuum X :=
  PointExtension.weight OnePoint.isOpenEmbedding_coe.isEmbedding

theorem OnePointTransfers.pSpace_reflect [PSpace (OnePoint X)] :
    PSpace X :=
  PSpace.of_isInducing OnePoint.isOpenEmbedding_coe.isEmbedding.isInducing

theorem AlexandroffDuplicate.weight_reflect [WeightAtMostContinuum (AlexandroffDuplicate X)] :
    WeightAtMostContinuum X :=
  PointExtension.weight innerEmbedding

theorem AlexandroffDuplicate.pSpace_reflect [PSpace (AlexandroffDuplicate X)] :
    PSpace X :=
  PSpace.of_isInducing innerEmbedding.isInducing

theorem AlexandroffDuplicate.paracompact_reflect
    [HereditarilyParacompactSpace (AlexandroffDuplicate X)] :
    HereditarilyParacompactSpace X :=
  PointExtension.paracompact innerEmbedding

end TopologyByExample
