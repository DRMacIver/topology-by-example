/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PortProduct
public import TopologyByExample.Operators.SeparableProduct
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers

/-!
# Products over thin bridge trees

A label at each ordinary point leaves the countably many apexes shared.
Their intersection property is inherited from the ambient tree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function TopologicalSpace Cardinal Filter
open TopologyByExample.BiconnectedBridgeTree TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.ThinProduct

variable {B : Type} [TopologicalSpace B] (C : Set (BiconnectedBridgeTree B))

/-- The apexes retained by the subspace. -/
def ports : Set C := Subtype.val ⁻¹' range apex

omit [TopologicalSpace B] in
theorem count : (ports C).Countable :=
  (countable_range _).preimage Subtype.val_injective

theorem closed : ∀ s ⊆ ports C, IsClosed s := by
  intro s hs
  let D := apex ⁻¹' (Subtype.val '' s)
  have he : s = Subtype.val ⁻¹' (apex '' D) := by
    ext z
    constructor
    · intro hz
      obtain ⟨n,hn⟩ := hs hz
      exact ⟨n,show apex n ∈ Subtype.val '' s from ⟨z,hz,hn.symm⟩,hn⟩
    · rintro ⟨n,⟨w,hw,he⟩,hn⟩
      exact Subtype.ext (he.trans hn) ▸ hw
  rw [he]
  exact (isClosed_apex_image D).preimage continuous_subtypeVal

variable [TotallyDisconnectedSpace B]

theorem large {s : Set C} (hc : IsPreconnected s) (hn : ¬s.Subsingleton) :
    {n | apex n ∈ Subtype.val '' s} ∈ freeU := by
  by_contra h
  have hd := isTotallyDisconnected_compl_apex (B := B)
    ((Ultrafilter.mem_or_compl_mem freeU _).resolve_left h)
  have hs : Subtype.val '' s ⊆ (apex '' {n | apex n ∈ Subtype.val '' s}ᶜ)ᶜ := by
    rintro _ hz ⟨n,hn,rfl⟩
    exact hn hz
  apply hn
  intro x hx y hy
  exact Subtype.ext (hd _ hs (hc.image _ continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem meet (s t : Set C) (hs : IsPreconnected s) (ht : IsPreconnected t)
    (sn : ¬s.Subsingleton) (tn : ¬t.Subsingleton) : (s ∩ t ∩ ports C).Nonempty := by
  obtain ⟨n,⟨z,hz,he⟩,w,hw,hf⟩ :=
    freeU.nonempty_of_mem (freeU.inter_mem (large C hs sn) (large C ht tn))
  exact ⟨z,⟨hz,by rwa [show z = w from Subtype.ext (he.trans hf.symm)]⟩,n,he.symm⟩

variable (X : Type*) [TopologicalSpace X]

/-- The shared product based on the thin tree over a point. -/
abbrev Plain := PortProduct.Space (ports ThinBridgeTree.carrier) X

/-- The shared product based on the thin tree over the punctured fan. -/
abbrev Rim := PortProduct.Space (ports ThinRim.carrier) X

variable [Nonempty X] [T1Space C]

theorem disp [TotallyDisconnectedSpace X] :
    HasCountableDispersionSet (PortProduct.Space (ports C) X) := by
  apply PortProduct.cds _ X (closed C) (count C)
  intro s hs hc
  by_contra hn
  obtain ⟨z,⟨hz,_⟩,hp⟩ := meet C s s hc hc hn hn
  exact hs hz hp

theorem bic [TotallyDisconnectedSpace X] [PreconnectedSpace C] [Nontrivial C] :
    BiconnectedSpace (PortProduct.Space (ports C) X) := by
  refine PortProduct.bic _ X (closed C) ?_ (meet C)
  obtain ⟨z,_,hp⟩ := meet C _ _ isPreconnected_univ isPreconnected_univ
    nontrivial_univ.not_subsingleton nontrivial_univ.not_subsingleton
  exact ⟨z,hp⟩

omit [TotallyDisconnectedSpace B] [T1Space C] in
theorem tight [CountablyTightSpace C] [CompactSpace X] [T2Space X]
    [CountablyTightSpace X] : CountablyTightSpace (PortProduct.Space (ports C) X) := by
  let : CountablyTightSpace (X × C) := CompactHausdorff.product_countablyTight_of_compact_t2
  let : CountablyTightSpace (C × X) := by
    let e := Homeomorph.prodComm X C
    exact CompactHausdorff.countablyTightSpace_of_isClosedMap_surjective e.continuous
      e.isClosedMap e.surjective
  exact CompactHausdorff.countablyTightSpace_of_isClosedMap_surjective (PortProduct.cont _ X)
    (PortProduct.closed _ X (closed C)) (PortProduct.surj _ X)

omit [TotallyDisconnectedSpace B] [T1Space C] in
theorem lind [LindelofSpace C] [CompactSpace X] :
    LindelofSpace (PortProduct.Space (ports C) X) := by
  let : LindelofSpace (X × C) := lindelofSpace_prod_of_compactSpace_left
  have h := isLindelof_univ.image ((PortProduct.cont (ports C) X).comp
    (Homeomorph.prodComm X C).continuous)
  rw [image_univ, ((PortProduct.surj _ X).comp (Homeomorph.prodComm X C).surjective).range_eq] at h
  exact ⟨h⟩

omit [TotallyDisconnectedSpace B] [T1Space C] in
theorem normal [LindelofSpace C] [RegularSpace C] [CompactSpace X] [T2Space X] :
    NormalSpace (PortProduct.Space (ports C) X) := by
  let : LindelofSpace (X × C) := lindelofSpace_prod_of_compactSpace_left
  let : LindelofSpace (C × X) := by
    let e := Homeomorph.prodComm X C
    have h := isLindelof_univ.image e.continuous
    rw [image_univ,e.surjective.range_eq] at h
    exact ⟨h⟩
  let f := PortProduct.glue (ports C) X
  have hf := PortProduct.cont (ports C) X
  have hc := PortProduct.closed (ports C) X (closed C)
  constructor
  intro s t hs ht hd
  obtain ⟨U,V,hu,hv,hsu,htv,hdis⟩ :=
    normal_separation (hs.preimage hf) (ht.preimage hf) (hd.preimage f)
  refine ⟨(f '' Uᶜ)ᶜ,(f '' Vᶜ)ᶜ,(hc _ hu.isClosed_compl).isOpen_compl,
    (hc _ hv.isClosed_compl).isOpen_compl,?_,?_,?_⟩
  · rintro _ h ⟨z,hz,rfl⟩
    exact hz (hsu h)
  · rintro _ h ⟨z,hz,rfl⟩
    exact hz (htv h)
  · rw [disjoint_left]
    intro z hz hw
    obtain ⟨w,rfl⟩ := PortProduct.surj (ports C) X z
    exact disjoint_left.mp hdis (show w ∈ U by by_contra h; exact hz ⟨w,h,rfl⟩)
      (show w ∈ V by by_contra h; exact hw ⟨w,h,rfl⟩)

omit [TopologicalSpace B] [TotallyDisconnectedSpace B] [T1Space C] in
theorem outside (h : #C = 𝔠) : (ports C)ᶜ.Nonempty := by
  by_contra! hh
  have hc : Countable C := by
    have he : ports C = Set.univ := eq_univ_of_forall (fun x ↦ by
      by_contra hn
      exact Set.notMem_empty x (hh ▸ (show x ∈ (ports C)ᶜ from hn)))
    exact countable_univ_iff.mp (he ▸ count C)
  exact aleph0_lt_continuum.not_ge (h ▸ mk_le_aleph0_iff.mpr hc)

omit [TopologicalSpace B] [TotallyDisconnectedSpace B] [T1Space C] in
theorem nt (h : #C = 𝔠) : Nontrivial C := by
  by_contra! hn
  exact aleph0_lt_continuum.not_ge (h ▸ mk_le_aleph0_iff.mpr (inferInstance : Countable C))

omit [Nonempty X] [TotallyDisconnectedSpace B] in
theorem second [PreconnectedSpace C] [HasIsolatedPoint X] (h : #C = 𝔠)
    (hm : ¬IsMeagre (Set.univ : Set C)) :
    ¬IsMeagre (Set.univ : Set (PortProduct.Space (ports C) X)) := by
  apply PortProduct.second _ X (closed C _ Subset.rfl) _ HasIsolatedPoint.exists_isOpen_singleton
  have hn : IsNowhereDense (ports C) := by
    rw [(closed C _ Subset.rfl).isNowhereDense_iff]
    apply eq_empty_of_forall_notMem
    intro y hy
    have he : ({y} : Set C) = interior (ports C) \ (ports C \ {y}) := by
      ext z
      constructor
      · rintro rfl
        exact ⟨hy,fun a ↦ a.2 rfl⟩
      · exact fun a ↦ by_contra fun hh ↦ a.2 ⟨interior_subset a.1,hh⟩
    have ho : IsOpen ({y} : Set C) := he.symm ▸
      isOpen_interior.sdiff (closed C _ sdiff_subset)
    have hu := (isClopen_iff.mp ⟨isClosed_singleton,ho⟩).resolve_left
      (singleton_nonempty y).ne_empty
    let : Nontrivial C := nt C h
    exact nontrivial_univ.not_subset_singleton (subset_of_eq hu.symm)
  intro ha
  exact hm (by simpa using hn.isMeagre.union ha)

omit [TotallyDisconnectedSpace B] [T1Space C] [Nonempty X] in
theorem off : IsOpenEmbedding (PortProduct.glue (ports C) X ∘
    (Subtype.val : ↥((ports C)ᶜ ×ˢ (Set.univ : Set X)) → C × X)) := by
  refine .of_continuous_injective_isOpenMap
    ((PortProduct.cont _ X).comp continuous_subtypeVal)
    (fun a b e ↦ Subtype.ext (PortProduct.inj _ X (a := a.val) (b := b.val) a.property.1 e)) ?_
  intro s hs
  rw [image_comp]
  change IsOpen (PortProduct.glue (ports C) X ⁻¹' (PortProduct.glue (ports C) X ''
    (Subtype.val '' s)))
  rw [show PortProduct.glue (ports C) X ⁻¹' (PortProduct.glue (ports C) X ''
      (Subtype.val '' s)) = Subtype.val '' s from by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro z ⟨_,⟨w,hw,rfl⟩,he⟩
    exact ⟨w,hw,PortProduct.inj _ X w.property.1 he⟩]
  exact ((closed C _ Subset.rfl).isOpen_compl.prod isOpen_univ).isOpenMap_subtypeVal _ hs

/-- The countable chain condition for disjoint families of open sets. -/
abbrev CCC (Y : Type*) [TopologicalSpace Y] :=
  ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

omit [TotallyDisconnectedSpace B] [T1Space C] in
theorem ccc [SeparableSpace C] (h : #C = 𝔠) :
    CCC (PortProduct.Space (ports C) X) ↔ CCC X := by
  constructor
  · intro hc
    obtain ⟨z,hz⟩ := outside C h
    exact ccc_of_continuous_surjective (continuous_snd.comp continuous_subtypeVal)
      (fun x ↦ ⟨⟨(z,x),hz,trivial⟩,rfl⟩) (ccc_of_isOpenEmbedding (off C X) hc)
  · exact fun hc ↦ ccc_of_continuous_surjective (PortProduct.cont _ X)
      (PortProduct.surj _ X) (ccc_prod_of_separable_left hc)

omit [TotallyDisconnectedSpace B] [T1Space C] in
theorem sep [SeparableSpace C] (h : #C = 𝔠) :
    SeparableSpace (PortProduct.Space (ports C) X) ↔ SeparableSpace X := by
  constructor
  · intro hc
    obtain ⟨z,hz⟩ := outside C h
    have := (off C X).separableSpace
    let f : ↥((ports C)ᶜ ×ˢ (Set.univ : Set X)) → X := Prod.snd ∘ Subtype.val
    have hf : Surjective f := fun x ↦ ⟨⟨(z,x),hz,trivial⟩,rfl⟩
    exact hf.denseRange.separableSpace (continuous_snd.comp continuous_subtypeVal)
  · exact fun _ ↦ (PortProduct.surj (ports C) X).denseRange.separableSpace
      (PortProduct.cont _ X)

omit [TotallyDisconnectedSpace B] [Nonempty X] in
theorem reflect (h : #C = 𝔠) :
    (CompletelyNormalSpace (PortProduct.Space (ports C) X) → CompletelyNormalSpace X) ∧
    (CountablyTightSpace (PortProduct.Space (ports C) X) → CountablyTightSpace X) := by
  obtain ⟨z,hz⟩ := outside C h
  have he := PortProduct.label _ X (closed C) hz
  exact ⟨fun _ ↦ he.isInducing.completelyNormalSpace,
    fun _ ↦ PointExtension.tightness he.isEmbedding⟩

omit [TotallyDisconnectedSpace B] [T1Space C] in
theorem limits [T1Space X] (hs : ¬SequentialSpace C) (hd : ¬SequentiallyDiscreteSpace C) :
    ¬SequentialSpace (PortProduct.Space (ports C) X) ∧
    ¬SequentiallyDiscreteSpace (PortProduct.Space (ports C) X) := by
  have he := PortProduct.section_closed _ X (closed C) (Classical.arbitrary X)
  refine ⟨fun _ ↦ hs (PointExtension.sequential_closed he),fun h ↦ hd ?_⟩
  refine ⟨fun u x hu ↦ ?_⟩
  exact (h.eventually_eq_of_tendsto _ _ ((he.continuous.tendsto x).comp hu)).mono
    fun _ e ↦ he.injective e

end TopologyByExample.ThinProduct
