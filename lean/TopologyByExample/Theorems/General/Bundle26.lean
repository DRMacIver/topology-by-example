/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart05
import all TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.Compactness.Bundle09
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import all TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.General.Bundle26`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ExtensionTransfers
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.FactorTransfers
section _Consolidated_002

/-!
# Recovering properties of factors

Use the constant sequences as a copy of a space in its countable power.
This copy need not be closed. Evaluation is a retraction, so it maps the
closure of the copy of each set onto that set's closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Factors

variable {X Y : Type*} [tX : TopologicalSpace X] [tY : TopologicalSpace Y]

theorem hereditarilySeparable {f : X → Y} (hf : IsEmbedding f)
    [h : HereditarilySeparableSpace Y] : HereditarilySeparableSpace X := by
  constructor
  intro S
  have he := hf.comp (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ S))
  exact (Homeomorph.separableSpace_iff he.toHomeomorph).mpr (h.out _)

theorem hereditarilyLindelof {f : X → Y} (hf : IsEmbedding f)
    [HereditarilyLindelofSpace Y] : HereditarilyLindelofSpace X :=
  ⟨fun _ _ ↦ hf.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩

theorem dispersion {f : X → Y} (hf : IsEmbedding f)
    [h : HasCountableDispersionSet Y] : HasCountableDispersionSet X := by
  obtain ⟨D,hc,hd⟩ := h.exists_set
  refine ⟨f ⁻¹' D,hc.preimage hf.injective,hf.isTotallyDisconnected ?_⟩
  exact fun t ht ↦ hd t (ht.trans (image_subset_iff.mpr Subset.rfl))

theorem anticompact {f : X → Y} (hf : IsEmbedding f)
    [h : AnticompactSpace Y] : AnticompactSpace X :=
  ⟨fun _ hs ↦ (h.finite_of_isCompact _ (hs.image hf.continuous)).of_finite_image
    hf.injective.injOn⟩

theorem uniqueLimits {f : X → Y} (hf : IsEmbedding f)
    [h : UniqueSequentialLimitsSpace Y] : UniqueSequentialLimitsSpace X :=
  ⟨fun {_ _ _} ha hb ↦ hf.injective (h.eq_of_tendsto ((hf.continuous.tendsto _).comp ha)
    ((hf.continuous.tendsto _).comp hb))⟩

theorem submetrizable {f : X → Y} (hf : IsEmbedding f)
    [h : SubmetrizableSpace Y] : SubmetrizableSpace X := by
  have ht := h.exists_metrizable_le.choose_spec.1
  have hm := h.exists_metrizable_le.choose_spec.2
  refine ⟨h.exists_metrizable_le.choose.induced f,
    hf.isInducing.eq_induced.le.trans (induced_mono ht),?_⟩
  exact @IsEmbedding.metrizableSpace X Y (h.exists_metrizable_le.choose.induced f)
    h.exists_metrizable_le.choose hm f
    (@IsEmbedding.mk X Y (h.exists_metrizable_le.choose.induced f)
      h.exists_metrizable_le.choose f
      (@IsInducing.induced X Y h.exists_metrizable_le.choose f) hf.injective)

theorem omega {e : X → Y} {r : Y → X} (he : Continuous e) (hr : Continuous r)
    (h : LeftInverse r e) (hb : ∀ S : Set Y, S.Countable → IsCompact (closure S)) :
    ∀ S : Set X, S.Countable → IsCompact (closure S) := by
  intro S hS
  have heq : r '' closure (e '' S) = closure S := by
    apply Subset.antisymm
    · refine (image_closure_subset_closure_image hr).trans ?_
      rw [image_image,show (fun x ↦ r (e x)) = id from funext h,image_id]
    intro x hx
    exact ⟨e x,image_closure_subset_closure_image he ⟨x,hx,rfl⟩,h x⟩
  exact heq ▸ (hb _ (hS.image _)).image hr

theorem seqCompact {e : X → Y} {r : Y → X} (hr : Continuous r)
    (h : LeftInverse r e) [SeqCompactSpace Y] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨y,φ,hφ,ht⟩ := SeqCompactSpace.tendsto_subseq (e ∘ u)
  refine ⟨r y,trivial,φ,hφ,?_⟩
  exact ((hr.tendsto y).comp ht).congr fun n ↦ h _

namespace Power

theorem tightness [CountablyTightSpace (ℕ → X)] : CountablyTightSpace X :=
  PointExtension.tightness isEmbedding_const_pi_nat

theorem radial [RadialSpace (ℕ → X)] : RadialSpace X :=
  PointExtension.radial isEmbedding_const_pi_nat

theorem weight [WeightAtMostContinuum (ℕ → X)] : WeightAtMostContinuum X :=
  PointExtension.weight isEmbedding_const_pi_nat

theorem frechet [FrechetUrysohnSpace (ℕ → X)] : FrechetUrysohnSpace X :=
  isEmbedding_const_pi_nat.isInducing.frechetUrysohnSpace

theorem hereditarySeparable [HereditarilySeparableSpace (ℕ → X)] :
    HereditarilySeparableSpace X :=
  hereditarilySeparable isEmbedding_const_pi_nat

theorem hereditaryLindelof [HereditarilyLindelofSpace (ℕ → X)] :
    HereditarilyLindelofSpace X :=
  hereditarilyLindelof isEmbedding_const_pi_nat

theorem hereditaryParacompact [HereditarilyParacompactSpace (ℕ → X)] :
    HereditarilyParacompactSpace X :=
  PointExtension.paracompact isEmbedding_const_pi_nat

theorem sigmaBasis [SigmaLocallyFiniteBase (ℕ → X)] : SigmaLocallyFiniteBase X :=
  sigmaLocallyFiniteBase_of_isInducing isEmbedding_const_pi_nat.isInducing

theorem kc [h : KCSpace (ℕ → X)] : KCSpace X := by
  constructor
  intro S hs
  have e := isEmbedding_const_pi_nat (X := X)
  simpa only [e.injective.preimage_image] using
    (h.isClosed_of_isCompact _ (hs.image e.continuous)).preimage e.continuous

theorem punctiform [h : PunctiformSpace (ℕ → X)] : PunctiformSpace X := by
  constructor
  intro S hs hc x hx y hy
  have e := isEmbedding_const_pi_nat (X := X)
  exact e.injective (h.out _ (hs.image e.continuous) (hc.image _ e.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem omegaBounded (h : ∀ S : Set (ℕ → X), S.Countable → IsCompact (closure S)) :
    ∀ S : Set X, S.Countable → IsCompact (closure S) :=
  omega isEmbedding_const_pi_nat.continuous (continuous_apply 0) (fun _ ↦ rfl) h

theorem sequential [SequentialSpace (ℕ → X)] : SequentialSpace X := by
  constructor
  intro S hs
  have hc : IsClosed ((eval 0) ⁻¹' S : Set (ℕ → X)) :=
    (hs.preimage (continuous_apply 0).seqContinuous).isClosed
  exact hc.preimage (isEmbedding_const_pi_nat (X := X)).continuous

theorem baire [BaireSpace (ℕ → X)] : BaireSpace X :=
  IsOpenQuotientMap.baireSpace (f := fun u : ℕ → X ↦ u 0)
    ⟨fun x ↦ ⟨fun _ ↦ x,rfl⟩,continuous_apply 0,isOpenMap_eval 0⟩

theorem closedPoint [h : HasClosedPoint (ℕ → X)] : HasClosedPoint X := by
  obtain ⟨u,hu⟩ := h.exists_isClosed
  let f : X → ℕ → X := fun x ↦ Function.update u 0 x
  have hc : Continuous f := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i = 0
    · subst i
      simp only [f,Function.update_self]
      exact continuous_id
    simp only [f,Function.update_of_ne hi]
    exact continuous_const
  have he : f ⁻¹' {u} = {u 0} := by
    ext x
    change f x = u ↔ x = u 0
    exact ⟨fun h ↦ by simpa [f] using congrFun h 0,fun h ↦ by simp [f,h]⟩
  exact ⟨u 0,he ▸ hu.preimage hc⟩

theorem submetrizable_iff : SubmetrizableSpace (ℕ → X) ↔ SubmetrizableSpace X := by
  refine ⟨fun _ ↦ submetrizable isEmbedding_const_pi_nat,fun h ↦ ?_⟩
  have ht := h.exists_metrizable_le.choose_spec.1
  have hm := h.exists_metrizable_le.choose_spec.2
  refine ⟨@Pi.topologicalSpace ℕ (fun _ ↦ X) (fun _ ↦ h.exists_metrizable_le.choose),?_,?_⟩
  · exact iInf_mono fun _ ↦ induced_mono ht
  let := h.exists_metrizable_le.choose
  infer_instance

end Power


namespace Product

theorem unique [hx : UniqueSequentialLimitsSpace X] [hy : UniqueSequentialLimitsSpace Y] :
    UniqueSequentialLimitsSpace (X × Y) :=
  ⟨fun {_ _ _} ha hb ↦ Prod.ext (hx.eq_of_tendsto ha.fst_nhds hb.fst_nhds)
    (hy.eq_of_tendsto ha.snd_nhds hb.snd_nhds)⟩

theorem anti [hx : AnticompactSpace X] [hy : AnticompactSpace Y] :
    AnticompactSpace (X × Y) := by
  constructor
  intro K hk
  exact ((hx.finite_of_isCompact _ (hk.image continuous_fst)).prod
    (hy.finite_of_isCompact _ (hk.image continuous_snd))).subset
      fun p hp ↦ ⟨mem_image_of_mem _ hp,mem_image_of_mem _ hp⟩

theorem submetric [hx : SubmetrizableSpace X] [hy : SubmetrizableSpace Y] :
    SubmetrizableSpace (X × Y) := by
  have hs := hx.exists_metrizable_le.choose_spec.2
  have ht := hy.exists_metrizable_le.choose_spec.2
  refine ⟨@instTopologicalSpaceProd X Y
    hx.exists_metrizable_le.choose hy.exists_metrizable_le.choose,
    TopologicalSpace.prod_mono
    hx.exists_metrizable_le.choose_spec.1 hy.exists_metrizable_le.choose_spec.1,?_⟩
  let := hx.exists_metrizable_le.choose
  let := hy.exists_metrizable_le.choose
  infer_instance

theorem omegaBounded (hx : ∀ S : Set X, S.Countable → IsCompact (closure S))
    (hy : ∀ S : Set Y, S.Countable → IsCompact (closure S)) :
    ∀ S : Set (X × Y), S.Countable → IsCompact (closure S) := by
  intro S hs
  refine ((hx _ (hs.image Prod.fst)).prod (hy _ (hs.image Prod.snd))).of_isClosed_subset
    isClosed_closure ?_
  exact fun p hp ↦ ⟨image_closure_subset_closure_image continuous_fst ⟨p,hp,rfl⟩,
    image_closure_subset_closure_image continuous_snd ⟨p,hp,rfl⟩⟩

theorem closedPoint [h : HasClosedPoint (X × Y)] : HasClosedPoint X ∧ HasClosedPoint Y := by
  obtain ⟨⟨x,y⟩,hp⟩ := h.exists_isClosed
  refine ⟨⟨x,?_⟩,⟨y,?_⟩⟩
  · simpa [Set.preimage_singleton] using hp.preimage (continuous_id.prodMk
      (continuous_const (y := y)))
  simpa [Set.preimage_singleton] using hp.preimage
    ((continuous_const (y := x)).prodMk continuous_id)

variable [Nonempty X] [Nonempty Y]

theorem anti_iff : AnticompactSpace (X × Y) ↔ AnticompactSpace X ∧ AnticompactSpace Y :=
  ⟨fun _ ↦ ⟨anticompact (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    anticompact (isEmbedding_prodMkRight (Classical.arbitrary X))⟩,fun ⟨_,_⟩ ↦ anti⟩

theorem unique_iff :
    UniqueSequentialLimitsSpace (X × Y) ↔ UniqueSequentialLimitsSpace X ∧
      UniqueSequentialLimitsSpace Y :=
  ⟨fun _ ↦ ⟨uniqueLimits (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    uniqueLimits (isEmbedding_prodMkRight (Classical.arbitrary X))⟩,fun ⟨_,_⟩ ↦ unique⟩

theorem submetric_iff :
    SubmetrizableSpace (X × Y) ↔ SubmetrizableSpace X ∧ SubmetrizableSpace Y :=
  ⟨fun _ ↦ ⟨submetrizable (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    submetrizable (isEmbedding_prodMkRight (Classical.arbitrary X))⟩,fun ⟨_,_⟩ ↦ submetric⟩

theorem omega_iff :
    (∀ S : Set (X × Y), S.Countable → IsCompact (closure S)) ↔
    (∀ S : Set X, S.Countable → IsCompact (closure S)) ∧
    (∀ S : Set Y, S.Countable → IsCompact (closure S)) :=
  ⟨fun h ↦ ⟨omega (continuous_id.prodMk (continuous_const (y := Classical.arbitrary Y)))
    continuous_fst (fun _ ↦ rfl) h,
    omega ((continuous_const (y := Classical.arbitrary X)).prodMk continuous_id)
      continuous_snd (fun _ ↦ rfl) h⟩,fun ⟨hx,hy⟩ ↦ omegaBounded hx hy⟩

theorem seq [SeqCompactSpace (X × Y)] : SeqCompactSpace X ∧ SeqCompactSpace Y :=
  ⟨seqCompact (e := fun x ↦ (x,Classical.arbitrary Y)) continuous_fst (fun _ ↦ rfl),
    seqCompact (e := Prod.mk (Classical.arbitrary X)) continuous_snd (fun _ ↦ rfl)⟩

theorem pSpace [PSpace (X × Y)] : PSpace X ∧ PSpace Y :=
  ⟨PSpace.of_isInducing (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing,
    PSpace.of_isInducing (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing⟩

theorem lindelof [HereditarilyLindelofSpace (X × Y)] :
    HereditarilyLindelofSpace X ∧ HereditarilyLindelofSpace Y :=
  ⟨hereditarilyLindelof (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    hereditarilyLindelof (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

theorem dispersionSet [HasCountableDispersionSet (X × Y)] :
    HasCountableDispersionSet X ∧ HasCountableDispersionSet Y :=
  ⟨dispersion (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    dispersion (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

end Product


theorem Power.contractible [ContractibleSpace (ℕ → X)] : ContractibleSpace X := by
  rw [contractible_iff_id_nullhomotopic]
  let i : C(X, ℕ → X) := ⟨_,isEmbedding_const_pi_nat.continuous⟩
  let r : C(ℕ → X, X) := ⟨_,continuous_apply 0⟩
  exact ((id_nullhomotopic (ℕ → X)).comp_left i).comp_right r

theorem Product.semiregular_left [Nonempty Y] [h : SemiregularSpace (X × Y)] :
    SemiregularSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  intro x S hx hs
  let y := Classical.arbitrary Y
  obtain ⟨R,hR,hr,hsub⟩ := h.isTopologicalBasis.isOpen_iff.mp (hs.preimage continuous_fst)
    (x,y) hx
  obtain ⟨U,V,hu,hv,hxU,hyV,hUV⟩ := isOpen_prod_iff.mp (IsRegularOpen.isOpen hR) _ _ hr
  refine ⟨_,isRegularOpen_interior_closure U,interior_maximal subset_closure hu hxU,?_⟩
  have hinner := interior_mono (closure_mono hUV)
  rw [closure_prod_eq,interior_prod_eq,show interior (closure R) = R from hR] at hinner
  exact fun z hz ↦ hsub (hinner (show (z,y) ∈ interior (closure U) ×ˢ interior (closure V)
    from ⟨hz,interior_maximal subset_closure hv hyV⟩))

theorem Product.semiregular [Nonempty X] [Nonempty Y] [h : SemiregularSpace (X × Y)] :
    SemiregularSpace X ∧ SemiregularSpace Y := by
  have ht := (Homeomorph.semiregularSpace_iff (Homeomorph.prodComm X Y)).mp h
  exact ⟨semiregular_left (Y := Y),semiregular_left (Y := X)⟩

theorem Power.semiregular [h : SemiregularSpace (ℕ → X)] : SemiregularSpace X := by
  rcases isEmpty_or_nonempty X with hx|hx
  · exact ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h)
      fun x ↦ isEmptyElim x⟩
  have ht := (Homeomorph.semiregularSpace_iff (Homeomorph.funSplitAt X (0 : ℕ))).mp h
  exact Product.semiregular_left (Y := ({j : ℕ // j ≠ 0} → X))

omit [TopologicalSpace X] in
theorem Power.cardC (h : #(ℕ → X) ≤ 𝔠) : #X ≤ 𝔠 :=
  (mk_le_of_injective (f := fun x : X ↦ fun _ : ℕ ↦ x) (fun _ _ he ↦ congrFun he 0)).trans h

omit [TopologicalSpace X] in
theorem Power.cardTwoC (h : #(ℕ → X) ≤ 2 ^ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  (mk_le_of_injective (f := fun x : X ↦ fun _ : ℕ ↦ x) (fun _ _ he ↦ congrFun he 0)).trans h

universe u

theorem Product.cardTwoC {A B : Type u} [Nonempty A] [Nonempty B]
    (h : #(A × B) ≤ 2 ^ 𝔠) : #A ≤ 2 ^ 𝔠 ∧ #B ≤ 2 ^ 𝔠 :=
  ⟨(mk_le_of_injective (f := fun x ↦ (x,Classical.arbitrary B))
      (fun _ _ he ↦ congrArg Prod.fst he)).trans h,
    (mk_le_of_injective (f := Prod.mk (Classical.arbitrary A))
      (fun _ _ he ↦ congrArg Prod.snd he)).trans h⟩

theorem sum_cardTwoC {A B : Type u} (h : #(A ⊕ B) ≤ 2 ^ 𝔠) :
    #A ≤ 2 ^ 𝔠 ∧ #B ≤ 2 ^ 𝔠 :=
  ⟨(mk_le_of_injective Sum.inl_injective).trans h,
    (mk_le_of_injective Sum.inr_injective).trans h⟩

end TopologyByExample.Factors

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ClosedCoverTransfers
section _Consolidated_003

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

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.FiniteZeroCover
section _Consolidated_004

/-!
# Finite covers by zero-dimensional subspaces

Each subspace contributes at most one member of a shrinking at any given point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.PolishSpaces

/-- A separable metric space covered by finitely many zero-dimensional subspaces
has finite covering dimension. -/
theorem finiteDimensional_of_finite_zero_cover {X : Type} [MetricSpace X]
    [SecondCountableTopology X] {ι : Type} [Finite ι] (U : ι → Set X)
    (hcov : (⋃ i, U i) = univ) (hz : ∀ i, ZeroDimensionalSpace (U i)) :
    FiniteDimensionalSpace X := by
  classical
  refine ⟨Nat.card ι, fun m V hVo hVcov ↦ ?_⟩
  choose G hGo hGd hGV hUG using fun i ↦
    @metric_open_disjoint_cover_of_zd_subset X _ _ m (U i) (hz i) V hVo
      (by rw [hVcov]; exact subset_univ _)
  refine ⟨fun j ↦ ⋃ i, G i j, fun j ↦ isOpen_iUnion fun i ↦ hGo i j,
    fun j ↦ iUnion_subset fun i ↦ hGV i j, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hcov]; trivial)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hUG i hi)
    exact mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨i, hj⟩⟩
  · intro x
    let S : Set (Fin m) := {j | x ∈ ⋃ i, G i j}
    choose f hf using fun j : S ↦ mem_iUnion.mp j.property
    have hinj : Function.Injective f := by
      intro j k heq
      apply Subtype.ext
      by_contra hne
      exact disjoint_left.mp (hGd (f k) hne) (heq ▸ hf j) (hf k)
    exact (Nat.card_le_card_of_injective f hinj).trans (Nat.le_succ _)

end TopologyByExample.PolishSpaces

end

end _Consolidated_004
