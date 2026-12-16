/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DeletedTychonoffCountablyMetacompact
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin044

/-!
# `TopologyByExample.Theorems.CoverMorePara`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableExtentCover
section _Consolidated_001

/-!
# Countable covers by countably compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A countable union of countably compact sets has countable extent. -/
theorem countableExtent_of_countable_countablyCompact_cover {X ι : Type*}
    [TopologicalSpace X] [Countable ι] (K : ι → Set X)
    (hK : ∀ i, IsCountablyCompact (K i)) (hcover : ⋃ i, K i = univ) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.2
  intro s hs hd
  have hn := isClosed_and_isDiscrete_iff_forall_not_accPt.1 ⟨hs, hd⟩
  have hf (i : ι) : (s ∩ K i).Finite := by
    by_contra h
    obtain ⟨x, _, hx⟩ := (hK i).exists_accPt_of_infinite inter_subset_right h
    exact hn x (hx.mono (principal_mono.mpr inter_subset_left))
  have he : s = ⋃ i, s ∩ K i := by rw [← inter_iUnion, hcover, inter_univ]
  rw [he]
  exact countable_iUnion fun i ↦ (hf i).countable

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableExtentRemainders
section _Consolidated_002

/-!
# Countable extent from a countably compact part and Lindelöf remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A countably compact subset with Lindelöf complement gives countable extent. -/
theorem countableExtent_of_countablyCompact_of_lindelof_compl {X : Type*}
    [TopologicalSpace X] {K : Set X} (hK : IsCountablyCompact K)
    (hL : IsLindelof Kᶜ) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.2
  intro s hs hd
  have hf : (s ∩ K).Finite := by
    by_contra h
    obtain ⟨x, _, hx⟩ := hK.exists_accPt_of_infinite inter_subset_right h
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.1 ⟨hs, hd⟩ x
      (hx.mono (principal_mono.mpr inter_subset_left))
  have hc : (Kᶜ ∩ s).Countable :=
    (hL.inter_right hs).countable_of_isDiscrete (hd.mono inter_subset_right)
  have he : s = (s ∩ K) ∪ (Kᶜ ∩ s) := by
    ext x
    simp only [mem_union, mem_inter_iff, mem_compl_iff]
    tauto
  rw [he]
  exact hf.countable.union hc

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.AlexandroffMetacompact
section _Consolidated_003

/-!
# Failure of metacompactness in the Alexandroff plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology OnePoint
namespace TopologyByExample.AlexandroffPlank

/-- The bottom edge is a closed embedded copy of the countable ordinals. -/
theorem isClosedEmbedding_bottom :
    IsClosedEmbedding (fun x : OmegaOne ↦ col x zero) := by
  refine ⟨IsEmbedding.of_comp
    (continuous_col_uncurry.comp (continuous_id.prodMk continuous_const))
    (continuous_fst.comp continuous_toP) isOpenEmbedding_coe.isEmbedding, ?_⟩
  have he : range (fun x : OmegaOne ↦ col x zero) = bottom := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      exact ⟨rfl, coe_ne_infty x⟩
    · rintro ⟨hy, hx⟩
      obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hx
      refine ⟨x, ?_⟩
      change ofP ((x : OnePoint OmegaOne), zero) = z
      rw [← ofP_toP z]
      congr 1
      exact Prod.ext hx hy.symm
  rw [he]
  exact not_separated.1

/-- The Alexandroff plank is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace AlexandroffPlank := by
  intro h
  let := h
  let : MetacompactSpace OmegaOne := isClosedEmbedding_bottom.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

end TopologyByExample.AlexandroffPlank

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.AlexandroffCountablyMetacompact
section _Consolidated_004

/-!
# Countable metacompactness of the Alexandroff plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology OnePoint
namespace TopologyByExample.AlexandroffPlank

/-- The complement of the bottom edge is sigma-compact. -/
theorem isSigmaCompact_compl_bottom : IsSigmaCompact bottomᶜ := by
  let K (n : ℕ) : Set Base := {z | 1 / ((n : ℝ) + 1) ≤ |(z.2 : ℝ)|}
  have hKc (n : ℕ) : IsCompact (K n) :=
    (isClosed_le continuous_const ((continuous_subtypeVal.comp continuous_snd).abs)).isCompact
  have havoid (n : ℕ) (z : K n) : (z : Base) ≠ corner := by
    intro hz
    have hp := z.property
    change 1 / ((n : ℝ) + 1) ≤ |((z : Base).2 : ℝ)| at hp
    rw [hz] at hp
    norm_num [corner, zero] at hp
    linarith [show (0 : ℝ) < (n : ℝ) + 1 by positivity]
  have hcont (n : ℕ) : ContinuousOn ofP (K n) := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact continuous_ofP_comp continuous_subtypeVal (havoid n)
  have hI (n : ℕ) : IsCompact (ofP '' K n) := (hKc n).image_of_continuousOn (hcont n)
  have he : bottomᶜ = {ofP corner} ∪ ⋃ n, ofP '' K n := by
    ext x
    constructor
    · intro hx
      by_cases hy : (toP x).2 = zero
      · left
        have hx1 : (toP x).1 = ∞ := by
          by_contra h
          exact hx ⟨hy, h⟩
        exact congrArg ofP (Prod.ext hx1 hy)
      · right
        have hy' : (0 : ℝ) < |((toP x).2 : ℝ)| := abs_pos.mpr (by
          intro h
          apply hy
          exact Subtype.ext h)
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hy'
        exact mem_iUnion.mpr ⟨n, toP x, hn.le, ofP_toP x⟩
    · rintro (hx | hx)
      · rw [mem_singleton_iff] at hx
        rw [hx]
        exact not_separated.2.1
      · obtain ⟨n, z, hz, rfl⟩ := mem_iUnion.mp hx
        intro hb
        have hzy : z.2 = zero := hb.1
        have h0 : |(z.2 : ℝ)| = 0 := by rw [hzy]; norm_num [zero]
        change 1 / ((n : ℝ) + 1) ≤ |(z.2 : ℝ)| at hz
        rw [h0] at hz
        exact (not_le.mpr (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1))) hz
  rw [he]
  exact ⟨fun n ↦ {ofP corner} ∪ ofP '' K n,
    fun n ↦ isCompact_singleton.union (hI n), by rw [iUnion_union_distrib, iUnion_const]⟩

/-- The Alexandroff plank is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace AlexandroffPlank := by
  let : SigmaCompactSpace ↥(bottomᶜ : Set AlexandroffPlank) :=
    isSigmaCompact_iff_sigmaCompactSpace.mp isSigmaCompact_compl_bottom
  let : MetacompactSpace ↥(bottomᶜ : Set AlexandroffPlank) :=
    metacompactSpace_of_sigmaCompactSpace_of_t2Space
  apply countablyMetacompactSpace_of_open_of_countablyCompact_compl
    not_separated.1.isOpen_compl
  rw [compl_compl]
  have he : bottom = (fun x : OmegaOne ↦ col x zero) '' univ := by
    ext z
    constructor
    · rintro ⟨hy, hx⟩
      obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hx
      refine ⟨x, mem_univ _, ?_⟩
      rw [← ofP_toP z]
      exact congrArg ofP (Prod.ext hx hy.symm)
    · rintro ⟨x, _, rfl⟩
      exact ⟨rfl, coe_ne_infty x⟩
  rw [he]
  exact CountablyCompactSpace.isCountablyCompact_univ.image
    isClosedEmbedding_bottom.continuous

end TopologyByExample.AlexandroffPlank

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.PositiveExtentExamples
section _Consolidated_005

/-!
# Countable extent of four spaces with countably compact parts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology OnePoint
namespace TopologyByExample

/-- The open long ray is a countable union of countably compact closed tails. -/
theorem OpenLongRay.countableExtent :
    ∀ s : Set OpenLongRay, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_of_countable_countablyCompact_cover (fun n ↦ Ici (r n))
    (fun n ↦ isCountablyCompact_Ici (r n))
  apply eq_univ_of_forall
  intro x
  obtain ⟨n, hn⟩ := exists_r_lt x
  exact mem_iUnion.mpr ⟨n, hn.le⟩

/-- The initial Franklin–Rajagopalan space has countable extent in ZFC. -/
theorem FranklinRajagopalanInitial.countableExtent :
    ∀ s : Set FranklinRajagopalanInitial, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_of_countablyCompact_of_lindelof_compl (K := range indexPoint)
  · rw [← image_univ]
    exact (isCountablyCompact_univ_iff.2 inferInstance).image
      isClosedEmbedding_indexPoint.continuous
  · apply Set.Countable.isLindelof
    apply (countable_range natPoint).mono
    intro x hx
    rcases natPoint_or_indexPoint x with ⟨n, rfl⟩ | ⟨a, rfl⟩
    · exact mem_range_self n
    · exact (hx (mem_range_self a)).elim

/-- The Alexandroff plank has a countably compact bottom edge and sigma-compact complement. -/
theorem AlexandroffPlank.countableExtent :
    ∀ s : Set AlexandroffPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_of_countablyCompact_of_lindelof_compl
    (K := bottom) _ isSigmaCompact_compl_bottom.isLindelof
  have he : bottom = (fun x : OmegaOne ↦ col x zero) '' univ := by
    ext z
    constructor
    · rintro ⟨hy, hx⟩
      obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hx
      refine ⟨x, mem_univ _, ?_⟩
      rw [← ofP_toP z]
      exact congrArg ofP (Prod.ext hx hy.symm)
    · rintro ⟨x, _, rfl⟩
      exact ⟨rfl, coe_ne_infty x⟩
  rw [he]
  exact CountablyCompactSpace.isCountablyCompact_univ.image
    isClosedEmbedding_bottom.continuous

/-- The deleted Tychonoff plank has a countably compact top edge and Lindelöf complement. -/
theorem DeletedTychonoffPlank.countableExtent :
    ∀ s : Set DeletedTychonoffPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  let O := range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2)
  apply countableExtent_of_countablyCompact_of_lindelof_compl (K := Oᶜ)
  · rw [show Oᶜ = range (fun x : OmegaOne ↦ mkCoe x ∞) from compl_range_rows,
      ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image (continuous_mkCoe_left ∞)
  · rw [compl_compl]
    change IsLindelof (range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2))
    rw [← image_univ]
    exact isLindelof_univ.image isOpenEmbedding_rows.continuous

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.CoverMorePara
section _Consolidated_006

/-!
# Hereditary paracompactness and countable extent

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Cardinal Topology Function

namespace TopologyByExample.CoverMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]


open TychonoffCorkscrew in
/-- Pull a closed discrete set back to each of the countably many planks. -/
theorem corkscrew : ∀ s : Set Space, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.mpr
  intro s hc hd
  have h (n : ℤ) : (gluing.chart n ⁻¹' s).Countable := by
    have he := closedEmbedding_chart n
    exact countableExtent_iff.mp DeletedTychonoffPlank.countableExtent _
      (hc.preimage he.continuous) (hd.preimage he.continuous.continuousOn he.injective)
  refine ((toFinite ({.neg,.pos} : Set Space)).countable.union
    (countable_iUnion fun n ↦ (h n).image (gluing.chart n))).mono ?_
  intro x hx
  obtain ⟨(_ | _ | ⟨n, y⟩), rfl⟩ := gluing.surjective_quotient x
  · exact .inl (.inl rfl)
  · exact .inl (.inr rfl)
  exact .inr (mem_iUnion.mpr ⟨n,y,hx,rfl⟩)

private theorem subpara [h : HereditarilyParacompactSpace X] {f : Y → X}
    (he : IsEmbedding f) : ParacompactSpace Y :=
  he.toHomeomorph.paracompactSpace_iff.mpr (h.out _)

open OmegaOnePlusOneDoubledEndpoint in
/-- Deleting both endpoints leaves the nonparacompact ordinal space. -/
theorem endpoint : ¬HereditarilyParacompactSpace OmegaOnePlusOneDoubledEndpoint := by
  intro h
  have := subpara isOpenEmbedding_embed.isEmbedding
  exact OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- A space in which all points outside a finite set are isolated is hereditarily paracompact. -/
theorem almostDiscrete (E : Set X) (he : E.Finite)
    (ho : ∀ x ∉ E, IsOpen ({x} : Set X)) : HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ⟨fun α U hU hcov ↦ ?_⟩⟩
  let F : Set S := Subtype.val ⁻¹' E
  have hf : F.Finite := he.preimage Subtype.val_injective.injOn
  have : Finite F := hf
  choose i hi using iUnion_eq_univ_iff.mp hcov
  let V := ⋃ x : F, U (i x)
  have hv : IsOpen V := isOpen_iUnion fun x ↦ hU _
  have hF : F ⊆ V := fun x hx ↦ mem_iUnion.mpr ⟨⟨x,hx⟩,hi x⟩
  have hsing (y : ↥Vᶜ) : IsOpen ({y.val} : Set S) := by
    rw [← Subtype.val_injective.preimage_image ({y.val} : Set S), image_singleton]
    exact (ho y.val.val (fun h ↦ y.property (hF h))).preimage
      (continuous_subtypeVal (p := fun x ↦ x ∈ S))
  let W : F ⊕ ↥Vᶜ → Set S := Sum.elim (fun x ↦ U (i x.val)) (fun y ↦ {y.val})
  refine ⟨_, W, ?_, iUnion_eq_univ_iff.mpr ?_, ?_, ?_⟩
  · rintro (x|y)
    · exact hU _
    exact hsing y
  · intro x
    by_cases hx : x ∈ V
    · obtain ⟨y, hy⟩ := mem_iUnion.mp hx
      exact ⟨.inl y,hy⟩
    exact ⟨.inr ⟨x,hx⟩,rfl⟩
  · intro x
    by_cases hx : x ∈ V
    · refine ⟨V,hv.mem_nhds hx,(finite_range Sum.inl).subset ?_⟩
      rintro (y|y) hy
      · exact mem_range_self _
      obtain ⟨z,hz,hz'⟩ := hy
      exact (y.property ((show z = y.val from hz) ▸ hz')).elim
    refine ⟨{x},(hsing ⟨x,hx⟩).mem_nhds rfl,(finite_singleton (.inr ⟨x,hx⟩)).subset ?_⟩
    rintro (y|y) ⟨z,hz,rfl⟩
    · exact (hx (mem_iUnion.mpr ⟨y,hz⟩)).elim
    exact congrArg Sum.inr (Subtype.ext (show z = y.val from hz).symm)
  rintro (x|y)
  · exact ⟨_,subset_rfl⟩
  exact ⟨i y.val,singleton_subset_iff.mpr (hi y.val)⟩

open ModifiedFort in
/-- Only the two added points need not be isolated. -/
theorem fort : HereditarilyParacompactSpace (ModifiedFort ℝ) := by
  apply almostDiscrete (range infty) (finite_range _)
  intro x hx
  cases x using ModifiedFort.rec with
  | coe y => exact isOpen_singleton_some y
  | infty b => exact (hx (mem_range_self b)).elim

open _root_.OnePoint ArensFort in
/-- Only the base point and infinity need not be isolated. -/
theorem arens : HereditarilyParacompactSpace (OnePoint ArensFort) := by
  apply almostDiscrete {OnePoint.infty,↑basePoint} (toFinite _)
  intro x hx
  cases x using OnePoint.rec with
  | infty => exact (hx (.inl rfl)).elim
  | coe y =>
    have hy : y ≠ basePoint := fun h ↦ hx (.inr (by rw [h]; rfl))
    simpa using isOpenEmbedding_coe.isOpenMap _ (isOpen_singleton_of_ne hy)

/-- Refinement inside the finite open fibres of the first projection. -/
theorem sierpinski : HereditarilyParacompactSpace (ℕ × Prop) := by
  classical
  refine ⟨fun S ↦ ⟨fun α U hU hcov ↦ ?_⟩⟩
  choose i hi using iUnion_eq_univ_iff.mp hcov
  let p (x : S) := x.val.1
  have ho (x : S) : IsOpen (p ⁻¹' {p x}) :=
    (isOpen_discrete _).preimage (continuous_fst.comp continuous_subtypeVal)
  refine ⟨S,fun x ↦ U (i x) ∩ p ⁻¹' {p x},fun x ↦ (hU _).inter (ho x),
    iUnion_eq_univ_iff.mpr (fun x ↦ ⟨x,hi x,rfl⟩),?_, fun x ↦ ⟨_,inter_subset_left⟩⟩
  intro x
  refine ⟨_,(ho x).mem_nhds rfl, Finite.of_injOn (f := fun y : S ↦ y.val.2)
    (mapsTo_univ _ _) ?_ (toFinite univ)⟩
  rintro y ⟨a,⟨_,hay⟩,hax⟩ z ⟨b,⟨_,hbz⟩,hbx⟩ hyz
  exact Subtype.ext (Prod.ext ((show p a = p y from hay).symm.trans
    ((show p a = p x from hax).trans ((show p b = p x from hbx).symm.trans hbz))) hyz)

open WithOrigins in
private theorem finiteSheets {A : Type*} [Finite A] [MetrizableSpace X] {p : X} :
    HereditarilyParacompactSpace (WithOrigins X p A) := by
  classical
  refine ⟨fun S ↦ ⟨fun α U hU hcov ↦ ?_⟩⟩
  let T := proj '' S
  let f (x : S) : T := ⟨proj x.val, mem_image_of_mem _ x.property⟩
  have hf : Continuous f := (continuous_proj.comp continuous_subtypeVal).subtype_mk _
  let J := {i : A | ∀ t : T, chart i t.val ∈ S}
  let g (i : J) (t : T) : S := ⟨chart i.val t.val,i.property t⟩
  have hg (i : J) : Continuous (g i) :=
    ((continuous_chart i.val).comp continuous_subtypeVal).subtype_mk _
  have hex (x : S) : ∃ i : J, g i (f x) = x := by
    obtain ⟨x,hx⟩ := x
    obtain ⟨q,k,rfl⟩ := exists_mk x
    by_cases hp : p ∈ T
    · obtain ⟨y, hy, he⟩ := hp
      obtain ⟨b,j,rfl⟩ := exists_mk y
      rw [proj_mk] at he
      subst b
      have hv (i : A) (hi : mk p i ∈ S) : i ∈ J := by
        rintro ⟨_,z,hz,rfl⟩
        obtain ⟨w,l,rfl⟩ := exists_mk z
        change mk w i ∈ S
        by_cases hw : w = p
        · rwa [hw]
        rwa [mk_eq_mk_of_ne hw i l]
      by_cases hq : q = p
      · subst q
        exact ⟨⟨k,hv k hx⟩,rfl⟩
      exact ⟨⟨j,hv j hy⟩,Subtype.ext (mk_eq_mk_of_ne hq j k)⟩
    have hk : k ∈ J := by
      rintro ⟨_,z,hz,rfl⟩
      obtain ⟨w,l,rfl⟩ := exists_mk z
      have hw : w ≠ p := fun h ↦ hp ⟨_,hz,h⟩
      change mk w k ∈ S
      rwa [mk_eq_mk_of_ne hw k l]
    exact ⟨⟨k,hk⟩,rfl⟩
  have hgo (i : J) : IsOpenMap (g i) := by
    intro V hv
    have he : g i '' V = f ⁻¹' V ∩ Subtype.val ⁻¹' range (chart i.val) := by
      ext x
      constructor
      · rintro ⟨t,ht,rfl⟩
        exact ⟨ht,mem_range_self _⟩
      rintro ⟨ht,b,hb⟩
      refine ⟨f x,ht,Subtype.ext ?_⟩
      change chart i.val (proj x.val) = x.val
      rw [← hb]
      rfl
    rw [he]
    exact (hv.preimage hf).inter ((isOpen_range_chart _).preimage continuous_subtypeVal)
  have : ParacompactSpace T := paracompactSpace_of_pseudoMetrizableSpace
  choose V ho hc hl hs using fun i ↦ precise_refinement (fun a ↦ g i ⁻¹' U a)
    (fun a ↦ (hU a).preimage (hg i)) (by rw [← preimage_iUnion,hcov,preimage_univ])
  refine ⟨J × α,fun b ↦ g b.1 '' V b.1 b.2,fun b ↦ hgo _ _ (ho _ _),
    iUnion_eq_univ_iff.mpr ?_,?_,fun b ↦ ⟨b.2,image_subset_iff.mpr (hs _ _)⟩⟩
  · intro x
    obtain ⟨i,hi⟩ := hex x
    obtain ⟨a,ha⟩ := iUnion_eq_univ_iff.mp (hc i) (f x)
    exact ⟨(i,a),_,ha,hi⟩
  intro x
  choose W hw hfin using fun i ↦ hl i (f x)
  refine ⟨f ⁻¹' ⋂ i, W i, hf.continuousAt.preimage_mem_nhds (iInter_mem.mpr hw),
    (finite_iUnion fun i ↦ (finite_singleton i).prod (hfin i)).subset ?_⟩
  rintro ⟨i,a⟩ ⟨_,⟨y,hy,rfl⟩,hz⟩
  exact mem_iUnion.mpr ⟨i,rfl,y,hy,mem_iInter.mp (show f (g i y) ∈ ⋂ i, W i from hz) i⟩

/-- All subspaces of a line with finitely many origins are paracompact. -/
theorem lines {I : Type*} [Finite I] : HereditarilyParacompactSpace (LineWithOrigins I) :=
  finiteSheets

/-- The same argument applies to two copies of the circle. -/
theorem circle : HereditarilyParacompactSpace CircleTwoOrigins := finiteSheets

open LexicographicIntegerOmegaOne in
/-- The shortest prefix construction works on every subspace. -/
theorem lex : HereditarilyParacompactSpace LexicographicIntegerOmegaOne := by
  classical
  refine ⟨fun S ↦ ⟨fun α U hU hcov ↦ ?_⟩⟩
  let V (x : S) (a : OmegaOne) : Set S := Subtype.val ⁻¹' cylinder x.val a
  have ho (x : S) a : IsOpen (V x a) :=
    (isOpen_cylinder x.val a).preimage continuous_subtypeVal
  let P (x : S) (a : OmegaOne) := ∃ i, V x a ⊆ U i
  have he (x : S) : ∃ a, Minimal (P x) a := by
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hcov x
    have h := (nhds_basis x.val).comap (Subtype.val : S → _)
    rw [← nhds_subtype] at h
    obtain ⟨a,_,ha⟩ := h.mem_iff.mp ((hU _).mem_nhds hi)
    exact WellFoundedLT.exists_minimal inferInstance {a | P x a} ⟨a,i,ha⟩
  choose a ha using he
  let W (x : S) := V x (a x)
  have heq (x y : S) (h : (W x ∩ W y).Nonempty) : W x = W y := by
    obtain ⟨z,hx,hy⟩ := h
    have hle (x y : S) (hx : z ∈ W x) (hy : z ∈ W y)
        (hxy : a x ≤ a y) : W x = W y := by
      have hyP : P y (a x) := by
        obtain ⟨i,hi⟩ := (ha x).1
        refine ⟨i,subset_trans ?_ hi⟩
        intro w hw
        exact cylinder_subset_of_common (show z.val ∈ cylinder x.val (a x) from hx)
          (show z.val ∈ cylinder y.val (a x) from fun j hj ↦ hy j (hj.trans_le hxy)) le_rfl hw
      have hge := (ha y).2 hyP hxy
      exact Subset.antisymm (fun _ hw ↦ cylinder_subset_of_common (z := z.val) hy hx hge hw)
        (fun _ hw ↦ cylinder_subset_of_common (z := z.val) hx hy hxy hw)
    rcases le_total (a x) (a y) with hxy | hyx
    · exact hle x y hx hy hxy
    · exact (hle y x hy hx hyx).symm
  refine ⟨range W,Subtype.val,?_,iUnion_eq_univ_iff.mpr ?_,?_,?_⟩
  · rintro ⟨_,x,rfl⟩
    exact ho x _
  · intro x
    exact ⟨⟨W x,mem_range_self x⟩,mem_cylinder x.val _⟩
  · intro x
    refine ⟨W x,(ho x _).mem_nhds (mem_cylinder x.val _),
      (finite_singleton (⟨W x,mem_range_self x⟩ : range W)).subset ?_⟩
    rintro ⟨_,y,rfl⟩ h
    exact mem_singleton_iff.mpr (Subtype.ext (heq y x h))
  rintro ⟨_,x,rfl⟩
  exact (ha x).1

private theorem compactAtDense [ParacompactSpace X] (x : X)
    (h : ∀ V ∈ 𝓝 x, Dense V) : CompactSpace X := by
  refine ⟨isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hcov, hl, hsub⟩ := precise_refinement U ho (eq_univ_of_univ_subset hc)
  obtain ⟨W, hw, hf⟩ := hl x
  refine ⟨hf.toFinset, fun y _ ↦ ?_⟩
  obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hcov y
  exact mem_biUnion (hf.mem_toFinset.mpr
    (dense_iff_inter_open.mp (h W hw) (V i) (hv i) ⟨y,hi⟩)) (hsub i hi)

open _root_.OnePoint in
/-- Removing zero destroys compactness while infinity still has dense neighbourhoods. -/
theorem opc : ¬HereditarilyParacompactSpace (OnePoint ℚ) := by
  intro h
  let S : Set (OnePoint ℚ) := {(↑(0 : ℚ) : OnePoint ℚ)}ᶜ
  have ho : IsOpen S := isClosed_singleton.isOpen_compl
  let x : S := ⟨∞,by simp [S]⟩
  have : ParacompactSpace S := h.out S
  have hk : IsCompact S := isCompact_iff_compactSpace.mpr (compactAtDense x (by
    intro V hv
    have hx : Subtype.val '' V ∈ 𝓝 (∞ : OnePoint ℚ) := by
      change _ ∈ 𝓝 x.val
      rw [← ho.isOpenEmbedding_subtypeVal.map_nhds_eq]
      exact image_mem_map hv
    simpa only [Subtype.val_injective.preimage_image] using
      (OpcRationals.dense_of_mem_nhds_infty hx).preimage ho.isOpenEmbedding_subtypeVal.isOpenMap))
  obtain ⟨u,_,hu,ht⟩ := exists_seq_strictMono_tendsto (0 : ℚ)
  have hc := OnePoint.isClosed_image_coe.mpr
    ⟨ht.isCompact_insert_range.isClosed,ht.isCompact_insert_range⟩
  have he : ((↑) : ℚ → OnePoint ℚ) '' range u =
      S ∩ ((↑) : ℚ → OnePoint ℚ) '' insert 0 (range u) := by
    refine subset_antisymm ?_ ?_
    · rintro _ ⟨_, ⟨n,rfl⟩,rfl⟩
      exact ⟨fun h ↦ (hu _).ne (coe_injective h),_,.inr (mem_range_self n),rfl⟩
    rintro _ ⟨hx,y,hy,rfl⟩
    exact ⟨y,hy.resolve_left (fun hy ↦ hx (congrArg _ hy)),rfl⟩
  have hu' : IsCompact (range u) :=
    isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr (he.symm ▸ hk.inter_right hc)
  obtain ⟨n,hn⟩ := hu'.isClosed.mem_of_tendsto ht (Eventually.of_forall mem_range_self)
  exact (hu n).ne hn

/-- The first factor embeds at any point of the second. -/
theorem square : ¬HereditarilyParacompactSpace (OnePoint ℚ × OnePoint ℚ) := by
  intro h
  apply opc
  refine ⟨fun S ↦ subpara (f := fun x : S ↦ (x.val,(OnePoint.infty : OnePoint ℚ))) ?_⟩
  exact IsEmbedding.of_comp (continuous_subtypeVal.prodMk continuous_const)
    continuous_fst IsEmbedding.subtypeVal

end TopologyByExample.CoverMore

end
end _Consolidated_006
