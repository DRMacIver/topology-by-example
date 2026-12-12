/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Theorems.CoreCompactTransfers
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# The cofinite refinement

Refine a topology by making each singleton closed. The basic opens are the original
opens with finitely many points removed. Compact sets are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The underlying set of a space endowed with its cofinite refinement. -/
@[ext] structure CofiniteRefinement (X : Type*) where
  /-- The original point. -/
  val : X

namespace CofiniteRefinement

variable {X Y : Type*}

/-- Forgetting the refinement is a bijection. -/
def equiv : CofiniteRefinement X ≃ X where
  toFun := val
  invFun := mk
  left_inv _ := rfl
  right_inv _ := rfl

theorem val_injective : Function.Injective (val : CofiniteRefinement X → X) := equiv.injective

theorem val_surjective : Function.Surjective (val : CofiniteRefinement X → X) := equiv.surjective

instance [Nonempty X] : Nonempty (CofiniteRefinement X) := Nonempty.map mk ‹_›

theorem finite_iff : Finite (CofiniteRefinement X) ↔ Finite X := equiv.finite_iff

theorem countable_iff : Countable (CofiniteRefinement X) ↔ Countable X := equiv.countable_iff

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (CofiniteRefinement X) where
  IsOpen W := ∀ x ∈ W, ∃ U F : Set X,
    IsOpen U ∧ F.Finite ∧ x.val ∈ U \ F ∧ val ⁻¹' (U \ F) ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ,∅,isOpen_univ,finite_empty,by simp,subset_univ _⟩
  isOpen_inter := by
    intro A B ha hb x hx
    obtain ⟨U,F,hu,hf,hx',hA⟩ := ha x hx.1
    obtain ⟨V,G,hv,hg,hx'',hB⟩ := hb x hx.2
    refine ⟨U ∩ V,F ∪ G,hu.inter hv,hf.union hg,⟨⟨hx'.1,hx''.1⟩,?_⟩,fun y hy ↦ ?_⟩
    · exact fun h ↦ h.elim hx'.2 hx''.2
    exact ⟨hA ⟨hy.1.1,fun h ↦ hy.2 (Or.inl h)⟩,hB ⟨hy.1.2,fun h ↦ hy.2 (Or.inr h)⟩⟩
  isOpen_sUnion := by
    rintro A h x ⟨W,hw,hx⟩
    obtain ⟨U,F,hu,hf,hx',hs⟩ := h W hw x hx
    exact ⟨U,F,hu,hf,hx',hs.trans (subset_sUnion_of_mem hw)⟩

theorem isOpen_iff {W : Set (CofiniteRefinement X)} : IsOpen W ↔
    ∀ x ∈ W, ∃ U F : Set X, IsOpen U ∧ F.Finite ∧ x.val ∈ U \ F ∧ val ⁻¹' (U \ F) ⊆ W :=
  Iff.rfl

theorem isOpen_basic {U F : Set X} (hu : IsOpen U) (hf : F.Finite) :
    IsOpen (val ⁻¹' (U \ F)) := fun _ hx ↦ ⟨U,F,hu,hf,hx,subset_rfl⟩

theorem mem_nhds_iff {W : Set (CofiniteRefinement X)} {x} :
    W ∈ 𝓝 x ↔ ∃ U F : Set X, IsOpen U ∧ F.Finite ∧ x.val ∈ U \ F ∧ val ⁻¹' (U \ F) ⊆ W := by
  constructor
  · intro hw
    obtain ⟨V,hv,ho,hx⟩ := _root_.mem_nhds_iff.mp hw
    obtain ⟨U,F,hu,hf,hx',h⟩ := ho x hx
    exact ⟨U,F,hu,hf,hx',h.trans hv⟩
  rintro ⟨U,F,hu,hf,hx,h⟩
  exact mem_of_superset ((isOpen_basic hu hf).mem_nhds hx) h

instance : T1Space (CofiniteRefinement X) where
  t1 x := by
    rw [← isOpen_compl_iff]
    intro y hy
    exact ⟨univ,{x.val},isOpen_univ,finite_singleton _,⟨trivial,
      fun h ↦ hy (val_injective h)⟩,fun z hz he ↦ hz.2 (congrArg val (show z = x from he))⟩

theorem continuous_val : Continuous (val : CofiniteRefinement X → X) :=
  continuous_def.mpr fun _ hu ↦ by simpa using isOpen_basic hu finite_empty

theorem continuous_lift (e : X ≃ₜ Y) :
    Continuous (fun x : CofiniteRefinement X ↦ mk (e x.val)) := by
  apply continuous_def.mpr
  intro W hw x hx
  obtain ⟨U,F,hu,hf,hx',h⟩ := hw _ hx
  exact ⟨_,_,hu.preimage e.continuous,hf.preimage e.injective.injOn,hx',
    fun y hy ↦ h (show mk (e y.val) ∈ val ⁻¹' (U \ F) from hy)⟩

/-- Lift a homeomorphism to the refinements. -/
def homeomorph (e : X ≃ₜ Y) : CofiniteRefinement X ≃ₜ CofiniteRefinement Y where
  toEquiv := (equiv.trans e.toEquiv).trans equiv.symm
  continuous_toFun := continuous_lift e
  continuous_invFun := continuous_lift e.symm

/-- A T₁ topology already contains the cofinite topology. -/
def homeomorphSelf [T1Space X] : CofiniteRefinement X ≃ₜ X where
  toEquiv := equiv
  continuous_toFun := continuous_val
  continuous_invFun := by
    apply continuous_def.mpr
    intro W hw
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨U,F,hu,hf,hx',h⟩ := hw _ hx
    exact mem_of_superset ((hu.sdiff hf.isClosed).mem_nhds (show x ∈ U \ F from hx'))
      fun y hy ↦ h (show mk y ∈ val ⁻¹' (U \ F) from hy)


private theorem lift_cluster {K : Set (CofiniteRefinement X)}
    {f : Filter (CofiniteRefinement X)} (hk : f ≤ 𝓟 K)
    (h : ∃ x ∈ val '' K, ClusterPt x (map val f)) : ∃ x ∈ K, ClusterPt x f := by
  obtain ⟨_,⟨x,hx,rfl⟩,hcl⟩ := h
  by_cases hs : ∃ y, ∃ᶠ z in f, z = y
  · obtain ⟨y,hy⟩ := hs
    obtain ⟨_,rfl,hk'⟩ := (hy.and_eventually (show ∀ᶠ z in f, z ∈ K from
      le_principal_iff.mp hk)).exists
    exact ⟨_,hk',clusterPt_iff_frequently.mpr fun _ hu ↦
      hy.mono fun z hz ↦ hz.symm ▸ mem_of_mem_nhds hu⟩
  refine ⟨x,hx,clusterPt_iff_frequently.mpr fun W hw ↦ ?_⟩
  obtain ⟨U,F,hu,hf,hx',h⟩ := mem_nhds_iff.mp hw
  have he : ∀ᶠ z in f, z.val ∉ F := by
    have he' : ∀ᶠ z in f, ∀ y ∈ F, z ≠ mk y := by
      refine (eventually_all_finite hf).mpr fun y _ ↦ ?_
      exact not_frequently.mp (fun h ↦ hs ⟨_,h⟩)
    exact he'.mono fun z hz hy ↦ hz _ hy rfl
  have hfreq := mapClusterPt_iff_frequently.mp (show MapClusterPt x.val f val from hcl)
    U (hu.mem_nhds hx'.1)
  exact (hfreq.and_eventually he).mono fun z hz ↦ h hz

omit [TopologicalSpace X] in
private theorem map_principal_le {K : Set (CofiniteRefinement X)}
    {f : Filter (CofiniteRefinement X)} (hk : f ≤ 𝓟 K) : map val f ≤ 𝓟 (val '' K) :=
  le_principal_iff.mpr (mem_map.mpr (mem_of_superset (le_principal_iff.mp hk)
    (subset_preimage_image _ _)))

/-- The compact subsets are unchanged. -/
theorem isCompact_iff {K : Set (CofiniteRefinement X)} :
    IsCompact K ↔ IsCompact (val '' K) :=
  ⟨fun h ↦ h.image continuous_val,fun h _ _ hk ↦ lift_cluster hk (h (map_principal_le hk))⟩

theorem isLindelof_iff {K : Set (CofiniteRefinement X)} :
    IsLindelof K ↔ IsLindelof (val '' K) :=
  ⟨fun h ↦ h.image continuous_val,fun h _ _ _ hk ↦ lift_cluster hk (h (map_principal_le hk))⟩

theorem isCountablyCompact_iff {K : Set (CofiniteRefinement X)} :
    IsCountablyCompact K ↔ IsCountablyCompact (val '' K) :=
  ⟨fun h ↦ h.image continuous_val,fun h _ _ _ hk ↦ lift_cluster hk (h (map_principal_le hk))⟩

theorem compactSpace_iff : CompactSpace (CofiniteRefinement X) ↔ CompactSpace X := by
  rw [← isCompact_univ_iff, isCompact_iff, image_univ, val_surjective.range_eq,
    isCompact_univ_iff]

theorem lindelofSpace_iff : LindelofSpace (CofiniteRefinement X) ↔ LindelofSpace X := by
  rw [← isLindelof_univ_iff, isLindelof_iff, image_univ, val_surjective.range_eq,
    isLindelof_univ_iff]

theorem countablyCompactSpace_iff :
    CountablyCompactSpace (CofiniteRefinement X) ↔ CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff, image_univ, val_surjective.range_eq,
    isCountablyCompact_univ_iff]

theorem hereditarilyLindelofSpace_iff :
    HereditarilyLindelofSpace (CofiniteRefinement X) ↔ HereditarilyLindelofSpace X := by
  constructor
  · intro h
    refine ⟨fun T _ ↦ ?_⟩
    have he := isLindelof_iff.mp (h.isHereditarilyLindelof_univ (val ⁻¹' T) (subset_univ _))
    rwa [image_preimage_eq _ val_surjective] at he
  exact fun h ↦ ⟨fun _ _ ↦ isLindelof_iff.mpr
    (h.isHereditarilyLindelof_univ _ (subset_univ _))⟩


theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (CofiniteRefinement X) ↔ SigmaCompactSpace X := by
  rw [SigmaCompactSpace_iff_exists_compact_covering,
    SigmaCompactSpace_iff_exists_compact_covering]
  constructor
  · rintro ⟨K,hK,hc⟩
    exact ⟨fun n ↦ val '' K n,fun n ↦ isCompact_iff.mp (hK n),
      by rw [← image_iUnion,hc,image_univ,val_surjective.range_eq]⟩
  rintro ⟨K,hK,hc⟩
  refine ⟨fun n ↦ val ⁻¹' K n,fun n ↦ isCompact_iff.mpr ?_,by rw [← preimage_iUnion,hc,
    preimage_univ]⟩
  rw [image_preimage_eq _ val_surjective]
  exact hK n

theorem noetherianSpace_iff :
    NoetherianSpace (CofiniteRefinement X) ↔ NoetherianSpace X := by
  rw [noetherianSpace_iff_isCompact,noetherianSpace_iff_isCompact]
  refine ⟨fun h S ↦ ?_,fun h S ↦ isCompact_iff.mpr (h _)⟩
  simpa only [image_preimage_eq _ val_surjective] using isCompact_iff.mp (h (val ⁻¹' S))

/-- The finite points lost by an original neighbourhood are easily restored. -/
theorem extend_nhds {K : Set (CofiniteRefinement X)} {x : CofiniteRefinement X}
    (hk : K ∈ 𝓝 x) {U : Set X} (hu : U ∈ 𝓝 x.val) :
    ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ val '' K ∪ F ∈ 𝓝 x.val := by
  obtain ⟨V,F,hv,hf,hx,hs⟩ := mem_nhds_iff.mp hk
  refine ⟨F ∩ U,hf.inter_of_left _,inter_subset_right,
    mem_of_superset (inter_mem (hv.mem_nhds hx.1) hu) ?_⟩
  intro y hy
  by_cases h : y ∈ F
  · exact Or.inr ⟨h,hy.2⟩
  exact Or.inl ⟨mk y,hs ⟨hy.1,h⟩,rfl⟩

theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (CofiniteRefinement X) ↔ WeaklyLocallyCompactSpace X := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨K,hk,hn⟩ := exists_compact_mem_nhds (mk x)
    obtain ⟨F,hf,_,hw⟩ := extend_nhds hn univ_mem
    exact ⟨_,(isCompact_iff.mp hk).union hf.isCompact,hw⟩
  intro h
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨K,hk,hn⟩ := exists_compact_mem_nhds x.val
  refine ⟨val ⁻¹' K,isCompact_iff.mpr ?_,continuous_val.continuousAt.preimage_mem_nhds hn⟩
  rwa [image_preimage_eq _ val_surjective]

/-- First avoid those exceptions which can already be excluded by original opens. -/
theorem avoid {x : X} {U F : Set X} (hu : IsOpen U) (hf : F.Finite) (hx : x ∈ U) :
    ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧
      ∀ W : Set X, IsOpen W → x ∈ W → V ∩ F ⊆ W := by
  let G := {y ∈ F | ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ y ∉ W}
  have hg : G.Finite := hf.subset fun _ h ↦ h.1
  choose! W ho hx' hn using fun y (hy : y ∈ G) ↦ hy.2
  refine ⟨U ∩ ⋂ y ∈ G, W y,inter_subset_left,hu.inter (hg.isOpen_biInter ho),
    ⟨hx,mem_iInter₂.mpr hx'⟩,?_⟩
  intro Z hz hxz y hy
  by_contra h
  have hgy : y ∈ G := ⟨hy.2,Z,hz,hxz,h⟩
  exact hn y hgy (mem_iInter₂.mp hy.1.2 y hgy)

private theorem compact_remove {K F : Set X} {x : X} (hk : IsCompact K)
    (hx : x ∈ K \ F) (ha : ∀ W : Set X, IsOpen W → x ∈ W → K ∩ F ⊆ W) :
    IsCompact (val ⁻¹' (K \ F)) := by
  rw [isCompact_iff,image_preimage_eq _ val_surjective]
  refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hc ↦ ?_
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hc hx)
  have hcov : K ⊆ ⋃ i, U i := by
    intro y hy
    by_cases h : y ∈ F
    · exact mem_iUnion.mpr ⟨i,ha _ (ho i) hi ⟨hy,h⟩⟩
    exact hc ⟨hy,h⟩
  obtain ⟨s,hs⟩ := hk.elim_finite_subcover U ho hcov
  exact ⟨s,sdiff_subset.trans hs⟩

theorem locallyCompactSpace_iff :
    LocallyCompactSpace (CofiniteRefinement X) ↔ LocallyCompactSpace X := by
  constructor
  · intro h
    refine ⟨fun x U hu ↦ ?_⟩
    obtain ⟨K,hn,hs,hk⟩ := h.local_compact_nhds (mk x) (val ⁻¹' U)
      (continuous_val.continuousAt.preimage_mem_nhds hu)
    obtain ⟨F,hf,hf',hw⟩ := extend_nhds hn hu
    exact ⟨_,hw,union_subset (image_subset_iff.mpr hs) hf',(isCompact_iff.mp hk).union hf.isCompact⟩
  intro h
  refine ⟨fun x W hw ↦ ?_⟩
  obtain ⟨U,F,hu,hf,hx,hs⟩ := mem_nhds_iff.mp hw
  obtain ⟨V,hv,ho,hxv,ha⟩ := avoid hu hf hx.1
  obtain ⟨K,hn,hk,hc⟩ := local_compact_nhds (ho.mem_nhds hxv)
  refine ⟨val ⁻¹' (K \ F),?_,(preimage_mono (sdiff_subset_sdiff (hk.trans hv) subset_rfl)).trans hs,
    compact_remove hc ⟨mem_of_mem_nhds hn,hx.2⟩ fun Z hz hxz ↦
      (inter_subset_inter_left _ hk).trans (ha Z hz hxz)⟩
  exact inter_mem (continuous_val.continuousAt.preimage_mem_nhds hn)
    ((hf.preimage val_injective.injOn).isClosed.isOpen_compl.mem_nhds hx.2)


/-- Compact sets open in the refinement can be thickened inside a given open set
by adding only finitely many points. -/
theorem enlarge_open {K : Set (CofiniteRefinement X)} (ho : IsOpen K) (hk : IsCompact K)
    {U : Set X} (hu : IsOpen U) (hs : K ⊆ val ⁻¹' U) :
    ∃ V : Set X, IsOpen V ∧ val '' K ⊆ V ∧ V ⊆ U ∧ (V \ val '' K).Finite := by
  choose! A F ha hf hx he using isOpen_iff.mp ho
  have hc : K ⊆ ⋃ x ∈ K, val ⁻¹' A x :=
    fun x h ↦ mem_iUnion₂.mpr ⟨x,h,(hx x h).1⟩
  obtain ⟨I,hi,hfin,hcov⟩ := hk.elim_finite_subcover_image
    (fun x h ↦ (ha x h).preimage continuous_val) hc
  refine ⟨(⋃ x ∈ I, A x) ∩ U,(isOpen_biUnion fun x h ↦ ha x (hi h)).inter hu,?_,
    inter_subset_right,(hfin.biUnion (fun x h ↦ hf x (hi h))).subset ?_⟩
  · rintro _ ⟨x,hx',rfl⟩
    obtain ⟨y,hy,hh⟩ := mem_iUnion₂.mp (hcov hx')
    exact ⟨mem_iUnion₂.mpr ⟨y,hy,hh⟩,hs hx'⟩
  intro z hz
  obtain ⟨y,hy,hh⟩ := mem_iUnion₂.mp hz.1.1
  refine mem_iUnion₂.mpr ⟨y,hy,?_⟩
  by_contra h
  exact hz.2 ⟨mk z,he y (hi hy) ⟨hh,h⟩,rfl⟩

theorem prespectralSpace_iff :
    PrespectralSpace (CofiniteRefinement X) ↔ PrespectralSpace X := by
  constructor
  · intro h
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
    intro x U hx hu
    obtain ⟨K,⟨ho,hk⟩,hxk,hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
      (show mk x ∈ val ⁻¹' U from hx) (hu.preimage continuous_val)
    obtain ⟨V,hv,he,hv',hf⟩ := enlarge_open ho hk hu hs
    refine ⟨V,⟨hv,?_⟩,he ⟨mk x,hxk,rfl⟩,hv'⟩
    have hh : val '' K ∪ (V \ val '' K) = V := by grind
    exact hh ▸ (isCompact_iff.mp hk).union hf.isCompact
  intro h
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro x W hxw hw
  obtain ⟨U,F,hu,hf,hx,hs⟩ := hw x hxw
  obtain ⟨V,hv,ho,hxv,ha⟩ := avoid hu hf hx.1
  obtain ⟨K,⟨hko,hkc⟩,hxk,hkv⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxv ho
  refine ⟨val ⁻¹' (K \ F),⟨isOpen_basic hko hf,compact_remove hkc ⟨hxk,hx.2⟩ ?_⟩,⟨hxk,hx.2⟩,
    (preimage_mono (sdiff_subset_sdiff (hkv.trans hv) subset_rfl)).trans hs⟩
  exact fun Z hz hxz ↦ (inter_subset_inter_left _ hkv).trans (ha Z hz hxz)

/-- Coherence of the refinement implies compactness of all binary intersections
of compact sets, even before imposing saturation. -/
theorem coherentSpace_iff : CoherentSpace (CofiniteRefinement X) ↔
    ∀ A B : Set X, IsCompact A → IsCompact B → IsCompact (A ∩ B) := by
  constructor
  · intro h A B ha hb
    have hs (K : Set (CofiniteRefinement X)) : IsSaturated K := by
      refine isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦ ?_
      change x ∈ closure {y} at hy
      rw [isClosed_singleton.closure_eq] at hy
      exact (show x = y from hy) ▸ hx
    have he (K : Set X) : IsCompact (val ⁻¹' K) ↔ IsCompact K := by
      rw [isCompact_iff,image_preimage_eq _ val_surjective]
    exact (he _).mp (h.isCompact_inter _ _ ((he _).mpr ha) (hs _) ((he _).mpr hb) (hs _))
  intro h
  refine ⟨fun A B ha _ hb _ ↦ isCompact_iff.mpr ?_⟩
  rw [image_inter val_injective]
  exact h _ _ (isCompact_iff.mp ha) (isCompact_iff.mp hb)

theorem coherentSpace_of_refinement (h : CoherentSpace (CofiniteRefinement X)) :
    CoherentSpace X :=
  ⟨fun _ _ ha _ hb _ ↦ coherentSpace_iff.mp h _ _ ha hb⟩


/-- The finite subcover relation itself is preserved and reflected on all subsets. -/
theorem wayBelowOpen_iff {V U : Set (CofiniteRefinement X)} :
    WayBelowOpen V U ↔ WayBelowOpen (val '' V) (val '' U) := by
  refine ⟨fun h ↦ h.image continuous_val, fun h ↦ ?_⟩
  have hs : V ⊆ U := fun x hx ↦ val_injective.mem_set_image.mp
    (h.1 (mem_image_of_mem val hx))
  refine ⟨hs,fun 𝒰 ho hc ↦ ?_⟩
  let A := {Z : Set X | IsOpen Z ∧ ∃ W ∈ 𝒰, ∃ F : Set X, F.Finite ∧ val ⁻¹' (Z \ F) ⊆ W}
  have hA : val '' U ⊆ ⋃₀ A := by
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨W,hw,hxw⟩ := hc hx
    obtain ⟨Z,F,hz,hf,hx',he⟩ := ho W hw x hxw
    exact ⟨Z,⟨hz,W,hw,F,hf,he⟩,hx'.1⟩
  obtain ⟨I,hi,hfin,hcov⟩ := h.2 A (fun _ h ↦ h.1) hA
  have hex : ∀ Z ∈ I, ∃ W ∈ 𝒰, ∃ F : Set X, F.Finite ∧ val ⁻¹' (Z \ F) ⊆ W :=
    fun _ hz ↦ (hi hz).2
  choose! W hw F hf he using hex
  let E := V ∩ val ⁻¹' (⋃ Z ∈ I, F Z)
  have hE : E.Finite := ((hfin.biUnion hf).preimage val_injective.injOn).inter_of_right _
  have hc' : E ⊆ ⋃ W ∈ 𝒰, W := by
    rw [← sUnion_eq_biUnion]
    exact inter_subset_left.trans (hs.trans hc)
  obtain ⟨J,hj,hjf,hjc⟩ := hE.isCompact.elim_finite_subcover_image ho hc'
  refine ⟨W '' I ∪ J,union_subset (image_subset_iff.mpr hw) hj,(hfin.image W).union hjf,?_⟩
  rw [← sUnion_eq_biUnion] at hjc
  rw [sUnion_union]
  intro x hx
  obtain ⟨Z,hz,hxz⟩ := hcov (mem_image_of_mem val hx)
  by_cases he' : x.val ∈ F Z
  · exact Or.inr (hjc ⟨hx,mem_iUnion₂.mpr ⟨Z,hz,he'⟩⟩)
  exact Or.inl ⟨W Z,mem_image_of_mem _ hz,he Z hz ⟨hxz,he'⟩⟩

theorem coreCompactSpace_iff :
    CoreCompactSpace (CofiniteRefinement X) ↔ CoreCompactSpace X := by
  constructor
  · intro h
    refine ⟨fun U ho x hx ↦ ?_⟩
    obtain ⟨V,hv,hxv,hw⟩ := h.exists_wayBelowOpen _ (ho.preimage continuous_val) (mk x) hx
    obtain ⟨F,hf,hs,hn⟩ := extend_nhds (hv.mem_nhds hxv) (ho.mem_nhds hx)
    obtain ⟨Z,hz,hzo,hx'⟩ := _root_.mem_nhds_iff.mp hn
    have he := wayBelowOpen_iff.mp hw
    rw [image_preimage_eq _ val_surjective] at he
    refine ⟨Z,hzo,hx',hz.trans (union_subset he.1 hs),fun 𝒰 hop hc ↦ ?_⟩
    obtain ⟨I,hi,hfin,hi'⟩ := he.2 _ hop hc
    obtain ⟨J,hj,hjf,hjc⟩ := hf.isCompact.elim_finite_subcover_image hop
      (by rw [← sUnion_eq_biUnion]; exact hs.trans hc)
    rw [← sUnion_eq_biUnion] at hjc
    exact ⟨I ∪ J,union_subset hi hj,hfin.union hjf,by
      rw [sUnion_union]; exact hz.trans (union_subset_union hi' hjc)⟩
  intro h
  refine ⟨fun W ho x hx ↦ ?_⟩
  obtain ⟨U,F,hu,hf,hx',hs⟩ := ho x hx
  obtain ⟨V,hv,hvo,hxv,ha⟩ := avoid hu hf hx'.1
  obtain ⟨Z,hzo,hxz,hw⟩ := h.exists_wayBelowOpen _ hvo _ hxv
  refine ⟨_,isOpen_basic hzo hf,⟨hxz,hx'.2⟩,
    WayBelowOpen.mono subset_rfl (wayBelowOpen_iff.mpr ?_) hs⟩
  rw [image_preimage_eq _ val_surjective,image_preimage_eq _ val_surjective]
  refine ⟨sdiff_subset_sdiff (hw.1.trans hv) subset_rfl,fun 𝒰 hop hc ↦ ?_⟩
  have he : V ⊆ ⋃₀ 𝒰 := by
    obtain ⟨A,ha',hxa⟩ := hc ⟨hx'.1,hx'.2⟩
    intro y hy
    by_cases h : y ∈ F
    · exact ⟨A,ha',ha A (hop A ha') hxa ⟨hy,h⟩⟩
    exact hc ⟨hv hy,h⟩
  obtain ⟨I,hi,hfin,hcov⟩ := hw.2 _ hop he
  exact ⟨I,hi,hfin,sdiff_subset.trans hcov⟩


/-- Lifting homeomorphisms is faithful. -/
theorem homeomorph_injective :
    Function.Injective (homeomorph (X := X) (Y := Y)) := by
  intro f g h
  exact Homeomorph.ext fun x ↦ congrArg (fun e : CofiniteRefinement X ≃ₜ CofiniteRefinement Y ↦
    (e (mk x)).val) h

theorem homogeneousSpace [HomogeneousSpace X] : HomogeneousSpace (CofiniteRefinement X) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e,h⟩ := HomogeneousSpace.out x.val y.val
  exact ⟨homeomorph e,val_injective h⟩

theorem bihomogeneousSpace [BihomogeneousSpace X] : BihomogeneousSpace (CofiniteRefinement X) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e,h,g⟩ := BihomogeneousSpace.out x.val y.val
  exact ⟨homeomorph e,val_injective h,val_injective g⟩

theorem stronglyTwoHomogeneousSpace [StronglyTwoHomogeneousSpace X] :
    StronglyTwoHomogeneousSpace (CofiniteRefinement X) := by
  refine ⟨fun x y z w hx hy ↦ ?_⟩
  obtain ⟨e,h,g⟩ := StronglyTwoHomogeneousSpace.out _ _ _ _
    (val_injective.ne hx) (val_injective.ne hy)
  exact ⟨homeomorph e,val_injective h,val_injective g⟩

theorem finitelyManyOrbitsSpace [FinitelyManyOrbitsSpace X] :
    FinitelyManyOrbitsSpace (CofiniteRefinement X) := by
  obtain ⟨S,hs,h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    ‹FinitelyManyOrbitsSpace X›
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨mk '' S,hs.image _,fun x ↦ ?_⟩
  obtain ⟨y,hy,e,he⟩ := h x.val
  exact ⟨_,mem_image_of_mem mk hy,homeomorph e,val_injective he⟩

theorem openOrbitsSpace [OpenOrbitsSpace X] : OpenOrbitsSpace (CofiniteRefinement X) := by
  refine ⟨fun x ↦ isOpen_iff_mem_nhds.mpr ?_⟩
  rintro y ⟨e,rfl⟩
  have h := (OpenOrbitsSpace.out (e x).val).preimage continuous_val
  refine mem_of_superset (h.mem_nhds (show e x ∈ _ from ⟨Homeomorph.refl X,rfl⟩)) ?_
  rintro z ⟨g,hg⟩
  exact ⟨e.trans (homeomorph g),val_injective hg⟩

theorem reflectRigidSpace (h : RigidSpace (CofiniteRefinement X)) : RigidSpace X :=
  ⟨fun e ↦ homeomorph_injective (h.out (homeomorph e))⟩

theorem reflectFiniteHomeomorphismGroup (h : FiniteHomeomorphismGroup (CofiniteRefinement X)) :
    FiniteHomeomorphismGroup X :=
  have := h.out
  ⟨Finite.of_injective _ homeomorph_injective⟩

theorem reflectCountableHomeomorphismGroup
    (h : CountableHomeomorphismGroup (CofiniteRefinement X)) : CountableHomeomorphismGroup X :=
  have := h.out
  ⟨homeomorph_injective.countable⟩

theorem reflectAbelianHomeomorphismGroup (h : AbelianHomeomorphismGroup (CofiniteRefinement X)) :
    AbelianHomeomorphismGroup X :=
  ⟨fun e g ↦ homeomorph_injective (h.out (homeomorph e) (homeomorph g))⟩

theorem reflectHomeomorphismFixedPointProperty
    (h : HomeomorphismFixedPointProperty (CofiniteRefinement X)) :
    HomeomorphismFixedPointProperty X :=
  ⟨fun e ↦ by
    obtain ⟨x,hx⟩ := h.out (homeomorph e)
    exact ⟨x.val,congrArg val hx⟩⟩

theorem reflectTorsionHomeomorphismGroup (h : TorsionHomeomorphismGroup (CofiniteRefinement X)) :
    TorsionHomeomorphismGroup X := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨n,hn,he⟩ := h.out (homeomorph e)
  have hc : Function.Semiconj val (homeomorph e) e := fun _ ↦ rfl
  refine ⟨n,hn,funext fun x ↦ ?_⟩
  exact ((hc.iterate_right n) (mk x)).symm.trans (congrArg val (congrFun he (mk x)))


/-- A sequence with a frequently repeated value has a constant subsequence. Otherwise
it eventually avoids all finite sets, so convergence survives refinement. -/
theorem isSeqCompact_iff {K : Set (CofiniteRefinement X)} :
    IsSeqCompact K ↔ IsSeqCompact (val '' K) := by
  refine ⟨fun h ↦ h.image continuous_val.seqContinuous,fun h s hs ↦ ?_⟩
  by_cases he : ∃ y, ∃ᶠ n in atTop, s n = y
  · obtain ⟨y,hy⟩ := he
    obtain ⟨φ,hφ,hc⟩ := extraction_of_frequently_atTop hy
    refine ⟨y,hc 0 ▸ hs (φ 0),φ,hφ,?_⟩
    rw [show s ∘ φ = fun _ ↦ y from funext hc]
    exact tendsto_const_nhds
  obtain ⟨_,⟨x,hx,rfl⟩,φ,hφ,ht⟩ := h (fun n ↦ mem_image_of_mem val (hs n))
  refine ⟨x,hx,φ,hφ,tendsto_def.mpr fun W hw ↦ ?_⟩
  obtain ⟨U,F,hu,hf,hx',hsub⟩ := mem_nhds_iff.mp hw
  have hev : ∀ᶠ n in atTop, ∀ y ∈ F, s n ≠ mk y :=
    (eventually_all_finite hf).mpr fun y _ ↦ not_frequently.mp (fun h ↦ he ⟨_,h⟩)
  exact ((ht.eventually (hu.eventually_mem hx'.1)).and (hφ.tendsto_atTop.eventually hev)).mono
    fun n hn ↦ hsub ⟨hn.1,fun hh ↦ hn.2 _ hh rfl⟩

theorem seqCompactSpace_iff : SeqCompactSpace (CofiniteRefinement X) ↔ SeqCompactSpace X := by
  rw [_root_.seqCompactSpace_iff,isSeqCompact_iff,image_univ,val_surjective.range_eq,
    _root_.seqCompactSpace_iff]


theorem anticompactSpace_iff :
    AnticompactSpace (CofiniteRefinement X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    refine ⟨fun K hk ↦ ?_⟩
    have he : IsCompact (val ⁻¹' K) := isCompact_iff.mpr (by
      rwa [image_preimage_eq _ val_surjective])
    simpa only [image_preimage_eq _ val_surjective] using
      (h.finite_of_isCompact _ he).image val
  intro h
  exact ⟨fun K hk ↦ (finite_image_iff val_injective.injOn).mp
    (h.finite_of_isCompact _ (isCompact_iff.mp hk))⟩

theorem reflectWellFilteredSpace (h : WellFilteredSpace (CofiniteRefinement X)) :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hn hd hk U hu hs ↦ ?_⟩
  let 𝒟 := preimage (val : CofiniteRefinement X → X) '' 𝒦
  have hd' : DirectedOn (· ⊇ ·) 𝒟 := by
    rintro _ ⟨A,ha,rfl⟩ _ ⟨B,hb,rfl⟩
    obtain ⟨K,hk',ha',hb'⟩ := hd A ha B hb
    exact ⟨_,mem_image_of_mem _ hk',preimage_mono ha',preimage_mono hb'⟩
  have hk' : ∀ K ∈ 𝒟, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨K,hk',rfl⟩
    rw [isCompact_iff,image_preimage_eq _ val_surjective]
    refine ⟨(hk _ hk').1,isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦ ?_⟩
    change x ∈ closure {y} at hy
    rw [isClosed_singleton.closure_eq] at hy
    exact (show x = y from hy) ▸ hx
  have hc : ⋂₀ 𝒟 ⊆ val ⁻¹' U :=
    fun _ hx ↦ hs (mem_sInter.mpr fun K hK ↦ mem_sInter.mp hx _ (mem_image_of_mem _ hK))
  obtain ⟨_,⟨K,hK,rfl⟩,he⟩ := h.exists_subset_of_sInter_subset 𝒟 (hn.image _)
    hd' hk' _ (hu.preimage continuous_val) hc
  exact ⟨K,hK,fun y hy ↦ he (show mk y ∈ val ⁻¹' K from hy)⟩

theorem reflectFirstCountableTopology (h : FirstCountableTopology (CofiniteRefinement X)) :
    FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨W,hw⟩ := (𝓝 (mk x)).exists_antitone_basis
  choose U F ho hf hx hs using fun n ↦ mem_nhds_iff.mp (hw.mem n)
  choose V hv hvo hxv ha using fun n ↦ avoid (ho n) (hf n) (hx n).1
  refine HasBasis.isCountablyGenerated (s := V) (p := fun _ ↦ True) ⟨fun A ↦ ?_⟩
  constructor
  · intro hA
    obtain ⟨B,hb,hbo,hxb⟩ := _root_.mem_nhds_iff.mp hA
    obtain ⟨n,_,hn⟩ := hw.toHasBasis.mem_iff.mp ((hbo.preimage continuous_val).mem_nhds
      (show mk x ∈ val ⁻¹' B from hxb))
    refine ⟨n,trivial,fun y hy ↦ hb ?_⟩
    by_cases he : y ∈ F n
    · exact ha n _ hbo hxb ⟨hy,he⟩
    exact hn (hs n (show mk y ∈ val ⁻¹' (U n \ F n) from ⟨hv n hy,he⟩))
  rintro ⟨n,_,hn⟩
  exact mem_of_superset ((hvo n).mem_nhds (hxv n)) hn

theorem firstCountableTopology_of_countable (hc : Countable X) (h : FirstCountableTopology X) :
    FirstCountableTopology (CofiniteRefinement X) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨V,hv⟩ := (𝓝 x.val).exists_antitone_basis
  let B := fun i : ℕ × Finset X ↦ val ⁻¹' (V i.1 \ (i.2 : Set X))
  refine HasBasis.isCountablyGenerated (s := B) (p := fun i ↦ x.val ∉ i.2) ⟨fun A ↦ ?_⟩
  constructor
  · intro hA
    obtain ⟨U,F,hu,hf,hx,hs⟩ := mem_nhds_iff.mp hA
    obtain ⟨n,_,hn⟩ := hv.toHasBasis.mem_iff.mp (hu.mem_nhds hx.1)
    exact ⟨(n,hf.toFinset),fun he ↦ hx.2 (hf.mem_toFinset.mp he),
      fun _ he ↦ hs ⟨hn he.1,fun h ↦ he.2 (hf.mem_toFinset.mpr h)⟩⟩
  rintro ⟨⟨n,F⟩,he,hs⟩
  apply mem_of_superset _ hs
  exact inter_mem (continuous_val.continuousAt.preimage_mem_nhds (hv.mem n))
    ((F.finite_toSet.preimage val_injective.injOn).isClosed.isOpen_compl.mem_nhds he)


/-- The family of all basic sets is a topological basis. -/
theorem isTopologicalBasis :
    IsTopologicalBasis {W : Set (CofiniteRefinement X) |
      ∃ U F : Set X, IsOpen U ∧ F.Finite ∧ W = val ⁻¹' (U \ F)} := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro W ⟨U,F,hu,hf,rfl⟩
    exact isOpen_basic hu hf
  intro x W hx hw
  obtain ⟨U,F,hu,hf,hx',hs⟩ := hw x hx
  exact ⟨_,⟨U,F,hu,hf,rfl⟩,hx',hs⟩

theorem reflectSecondCountableTopology (h : SecondCountableTopology (CofiniteRefinement X)) :
    SecondCountableTopology X := by
  obtain ⟨B,hb,hc,hbase⟩ := (isTopologicalBasis (X := X)).exists_countable
  choose! U F ho hf he using fun W (hw : W ∈ B) ↦ hb hw
  let A : Set (Set X) := ⋃ W ∈ B, (fun G ↦ interior (U W \ G)) '' 𝒫 (F W)
  have hA : A.Countable :=
    hc.biUnion fun W hw ↦ ((hf W hw).powerset.image _).countable
  refine IsTopologicalBasis.secondCountableTopology (b := A) ?_ hA
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro Z hz
    obtain ⟨_,_,G,_,rfl⟩ := mem_iUnion₂.mp hz
    exact isOpen_interior
  intro x Z hx hz
  obtain ⟨W,hw,hxw,hs⟩ := hbase.exists_subset_of_mem_open
    (show mk x ∈ val ⁻¹' Z from hx) (hz.preimage continuous_val)
  rw [he W hw] at hxw hs
  refine ⟨_,mem_iUnion₂.mpr ⟨W,hw,F W \ Z,sdiff_subset,rfl⟩,?_,?_⟩
  · exact mem_interior_iff_mem_nhds.mpr
      (mem_of_superset (((ho W hw).inter hz).mem_nhds ⟨hxw.1,hx⟩)
        fun y hy ↦ ⟨hy.1,fun h ↦ h.2 hy.2⟩)
  intro y hy
  have hv := interior_subset hy
  by_contra hn
  exact hn (hs (show mk y ∈ val ⁻¹' (U W \ F W) from ⟨hv.1,fun h ↦ hv.2 ⟨h,hn⟩⟩))

end CofiniteRefinement

end TopologyByExample
