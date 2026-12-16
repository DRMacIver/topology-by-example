/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseGraph
public import TopologyByExample.Theorems.Consolidated.OkunevProduct
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Instances.Irrational

/-!
# The rational cross over a separable space

Take horizontal copies of the given space at rational heights, and vertical
lines at points of a chosen countable dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- A subspace consisting of horizontal copies and vertical lines. -/
abbrev RationalCross (X : Type*) [TopologicalSpace X] :=
  {p : X × ℝ // p.1 ∈ DenseGraph.selected X ∨ p.2 ∈ range ((↑) : ℚ → ℝ)}

namespace RationalCross

variable {X : Type*} [TopologicalSpace X]
local notation "D" => DenseGraph.selected X

/-- Horizontal copy at a rational height. -/
def horizontal (q : ℚ) (x : X) : RationalCross X := ⟨(x,q),Or.inr ⟨q,rfl⟩⟩

/-- A vertical line at a selected point. -/
def vertical (x : D) (r : ℝ) : RationalCross X := ⟨(x.val,r),Or.inl x.property⟩

/-- Projection to the original space. -/
def proj (z : RationalCross X) : X := z.val.1

/-- Projection onto the real axis. -/
def height (z : RationalCross X) : ℝ := z.val.2

@[fun_prop] theorem continuous_proj : Continuous (proj (X := X)) := by unfold proj; fun_prop
@[fun_prop] theorem continuous_height : Continuous (height (X := X)) := by unfold height; fun_prop

@[fun_prop] theorem continuous_horizontal (q : ℚ) :
    Continuous (horizontal (X := X) q) := by unfold horizontal; fun_prop

@[fun_prop] theorem continuous_vertical (x : D) : Continuous (vertical x) := by
  unfold vertical
  fun_prop

theorem projection_quotient : IsQuotientMap (proj (X := X)) := by
  have hs : Function.Surjective (proj (X := X)) := fun x ↦ ⟨horizontal 0 x,rfl⟩
  refine ⟨⟨?_⟩,hs⟩
  apply TopologicalSpace.ext
  funext W
  apply propext
  change IsOpen W ↔ IsOpen (proj ⁻¹' W)
  exact ⟨fun h ↦ h.preimage continuous_proj,fun h ↦ h.preimage (continuous_horizontal 0)⟩

theorem isClosedEmbedding_horizontal (q : ℚ) :
    IsClosedEmbedding (horizontal (X := X) q) := by
  have h : IsEmbedding (horizontal (X := X) q) :=
    IsEmbedding.of_comp (continuous_horizontal q) continuous_proj
      (show IsEmbedding (id : X → X) from IsEmbedding.id)
  have he : range (horizontal (X := X) q) = height ⁻¹' {(q : ℝ)} := by
    ext z
    exact ⟨fun ⟨x,e⟩ ↦ e ▸ (show height (horizontal q x) = (q : ℝ) from rfl),
      fun e ↦ ⟨proj z,Subtype.ext (Prod.ext rfl (show (q : ℝ) = z.val.2 from Eq.symm e))⟩⟩
  exact ⟨h,he ▸ isClosed_singleton.preimage continuous_height⟩

theorem univ_eq : (univ : Set (RationalCross X)) =
    (⋃ q : ℚ, range (horizontal q)) ∪ ⋃ x : D, range (vertical x) := by
  symm
  apply eq_univ_of_forall
  rintro ⟨⟨x,r⟩,hx | ⟨q,hq⟩⟩
  · exact Or.inr (mem_iUnion.mpr ⟨⟨x,hx⟩,r, rfl⟩)
  · change (q : ℝ) = r at hq
    subst r
    exact Or.inl (mem_iUnion.mpr ⟨q,x,rfl⟩)

theorem separable [SeparableSpace X] : SeparableSpace (RationalCross X) := by
  rw [← isSeparable_univ_iff,univ_eq]
  exact (isSeparable_iUnion.mpr fun q ↦ isSeparable_range (continuous_horizontal q)).union
    (isSeparable_iUnion.mpr fun x ↦ isSeparable_range (continuous_vertical x))

theorem sigmaCompact [SeparableSpace X] [SigmaCompactSpace X] :
    SigmaCompactSpace (RationalCross X) := by
  rw [← isSigmaCompact_univ_iff,univ_eq]
  let f : Bool → Set (RationalCross X)
    | false => ⋃ q : ℚ, range (horizontal q)
    | true => ⋃ x : D, range (vertical x)
  have h : IsSigmaCompact (⋃ b, f b) := by
    apply isSigmaCompact_iUnion
    intro b
    cases b with
    | false => exact isSigmaCompact_iUnion _ fun q ↦ isSigmaCompact_range (continuous_horizontal q)
    | true => exact isSigmaCompact_iUnion _ fun x ↦ isSigmaCompact_range (continuous_vertical x)
  have he : (⋃ b, f b) = f false ∪ f true := by
    ext z
    simp [Bool.exists_bool]
  rw [he] at h
  exact h

theorem hereditarilyLindelof [SeparableSpace X] [HereditarilyLindelofSpace X] :
    HereditarilyLindelofSpace (RationalCross X) := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro A _
  have he : A = (⋃ q : ℚ, horizontal q '' (horizontal q ⁻¹' A)) ∪
      ⋃ x : D, vertical x '' (vertical x ⁻¹' A) := by
    simp_rw [image_preimage_eq_inter_range,← inter_iUnion,← inter_union_distrib_left,
      ← univ_eq,inter_univ]
  rw [he]
  exact (isLindelof_iUnion fun q ↦
    (HereditarilyLindelofSpace.isLindelof _).image (continuous_horizontal q)).union
    (isLindelof_iUnion fun x ↦
      (HereditarilyLindelofSpace.isLindelof _).image (continuous_vertical x))

open OpenProblems.Solutions.OkunevProduct in
theorem tight [CountablyTightSpace X] : CountablyTightSpace (RationalCross X) := by
  have : CountablyTightSpace (X × ℝ) := countablyTightSpace_prod_of_firstCountable
  exact countablyTightSpace_subtype {p : X × ℝ | p.1 ∈ D ∨ p.2 ∈ range ((↑) : ℚ → ℝ)}

theorem tight_seed [CountablyTightSpace (RationalCross X)] : CountablyTightSpace X := by
  constructor
  intro A x hx
  have hi := (isClosedEmbedding_horizontal (X := X) 0).injective
  rw [(isClosedEmbedding_horizontal 0).isInducing.closure_eq_preimage_closure_image] at hx
  obtain ⟨C,hC,hCc,hxC⟩ := CountablyTightSpace.out _ _ hx
  refine ⟨horizontal 0 ⁻¹' C,fun _ h ↦ hi.mem_set_image.mp (hC h),hCc.preimage hi,?_⟩
  rw [(isClosedEmbedding_horizontal 0).isInducing.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hC.trans (image_subset_range _ _))]
  exact hxC


/-- Part of the cross lying over a rectangle. -/
def box (U : Set X) (V : Set ℝ) : Set (RationalCross X) :=
  Subtype.val ⁻¹' (U ×ˢ V)

theorem anchor {U : Set X} {V : Set ℝ} (hU : IsOpen U) (hV : IsOpen V)
    (hu : U.Nonempty) (hv : V.Nonempty) :
    ∃ a : D, a.val ∈ U ∧ ∃ q : ℚ, (q : ℝ) ∈ V := by
  obtain ⟨a,ha,haD⟩ := DenseGraph.dense_selected.inter_open_nonempty U hU hu
  obtain ⟨b,hb,q,rfl⟩ := Rat.denseRange_cast.inter_open_nonempty V hV hv
  exact ⟨⟨a,haD⟩,ha,q,hb⟩

private theorem span {U : Set X} {V : Set ℝ} (a : D) (ha : a.val ∈ U) (q : ℚ)
    (hq : (q : ℝ) ∈ V) (z : RationalCross X) (hz : z ∈ box U V) :
    ∃ b : D, ∃ r : ℚ, b.val ∈ U ∧ (r : ℝ) ∈ V ∧
      horizontal q a.val ∈ (horizontal r '' U ∪ vertical b '' V) ∧
      z ∈ (horizontal r '' U ∪ vertical b '' V) := by
  obtain ⟨⟨x,t⟩,hx | ⟨r,hr⟩⟩ := z
  · exact ⟨⟨x,hx⟩,q,hz.1,hq,Or.inl ⟨_,ha,rfl⟩,Or.inr ⟨_,hz.2,rfl⟩⟩
  · change (r : ℝ) = t at hr
    subst t
    exact ⟨a,r,ha,hz.2,Or.inr ⟨_,hq,rfl⟩,Or.inl ⟨_,hz.1,rfl⟩⟩

private theorem span_sub {U : Set X} {V : Set ℝ} {b : D} {r : ℚ}
    (hb : b.val ∈ U) (hr : (r : ℝ) ∈ V) :
    horizontal r '' U ∪ vertical b '' V ⊆ box U V := by
  rintro _ (⟨x,hx,rfl⟩ | ⟨y,hy,rfl⟩)
  · exact ⟨hx,hr⟩
  · exact ⟨hb,hy⟩

theorem connected_box {U : Set X} {V : Set ℝ} (hU : IsOpen U) (hV : IsOpen V)
    (hu : IsConnected U) (hv : IsConnected V) : IsConnected (box U V) := by
  obtain ⟨a,ha,q,hq⟩ := anchor hU hV hu.1 hv.1
  refine ⟨⟨horizontal q a.val,ha,hq⟩,isPreconnected_of_forall (horizontal q a.val) ?_⟩
  intro z hz
  obtain ⟨b,r,hb,hr,h₁,h₂⟩ := span a ha q hq z hz
  refine ⟨_,span_sub hb hr,h₁,h₂,?_⟩
  exact IsPreconnected.union' ⟨horizontal r b.val,⟨_,hb,rfl⟩,⟨_,hr,rfl⟩⟩
    (hu.2.image _ (continuous_horizontal r).continuousOn)
    (hv.2.image _ (continuous_vertical b).continuousOn)

theorem pathConnected_box {U : Set X} {V : Set ℝ} (hU : IsOpen U) (hV : IsOpen V)
    (hu : IsPathConnected U) (hv : IsPathConnected V) : IsPathConnected (box U V) := by
  obtain ⟨a,ha,q,hq⟩ := anchor hU hV hu.nonempty hv.nonempty
  refine ⟨horizontal q a.val,⟨ha,hq⟩,?_⟩
  intro z hz
  obtain ⟨b,r,hb,hr,h₁,h₂⟩ := span a ha q hq z hz
  have k := (hu.image (continuous_horizontal r)).union (hv.image (continuous_vertical b))
    ⟨horizontal r b.val,⟨_,hb,rfl⟩,⟨_,hr,rfl⟩⟩
  exact (k.joinedIn _ h₁ _ h₂).mono (span_sub hb hr)

theorem connected [Nonempty X] [PreconnectedSpace X] : PreconnectedSpace (RationalCross X) := by
  constructor
  have h := connected_box (X := X) isOpen_univ isOpen_univ
    (show IsConnected univ from ⟨univ_nonempty,isPreconnected_univ⟩) isConnected_univ
  simpa [box] using h.2

theorem pathConnected [Nonempty X] [PathPreconnectedSpace X] :
    PathPreconnectedSpace (RationalCross X) := by
  have : PathConnectedSpace X := ⟨inferInstance,PathPreconnectedSpace.joined⟩
  have h := pathConnected_box (X := X) isOpen_univ isOpen_univ
    isPathConnected_univ isPathConnected_univ
  have : IsPathConnected (univ : Set (RationalCross X)) := by simpa [box] using h
  exact ⟨fun x y ↦ (this.joinedIn x trivial y trivial).joined⟩

theorem locallyConnected [LocallyConnectedSpace X] : LocallyConnectedSpace (RationalCross X) := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z W hW
  rw [nhds_subtype_eq_comap,nhds_prod_eq] at hW
  obtain ⟨P,hP,k⟩ := mem_comap.mp hW
  obtain ⟨U,hU,V,hV,j⟩ := mem_prod_iff.mp hP
  obtain ⟨A,hA,hAo,hz,ha⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance _ _ hU
  obtain ⟨B,hB,hBo,ht,hb⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance _ _ hV
  exact ⟨box A B,((hAo.prod hBo).preimage continuous_subtypeVal).mem_nhds ⟨hz,ht⟩,
    (connected_box hAo hBo ha hb).2,
    (preimage_mono ((prod_mono hA hB).trans j)).trans k⟩

theorem locallyPathConnected [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (RationalCross X) := by
  refine ⟨fun z ↦ ?_⟩
  rw [hasBasis_self]
  intro W hW
  rw [nhds_subtype_eq_comap,nhds_prod_eq] at hW
  obtain ⟨P,hP,k⟩ := mem_comap.mp hW
  obtain ⟨U,hU,V,hV,j⟩ := mem_prod_iff.mp hP
  obtain ⟨A,⟨hAo,hz,ha⟩,hA⟩ := (isOpen_isPathConnected_basis _).mem_iff.mp hU
  obtain ⟨B,⟨hBo,ht,hb⟩,hB⟩ := (isOpen_isPathConnected_basis _).mem_iff.mp hV
  exact ⟨box A B,((hAo.prod hBo).preimage continuous_subtypeVal).mem_nhds ⟨hz,ht⟩,
    pathConnected_box hAo hBo ha hb,
    (preimage_mono ((prod_mono hA hB).trans j)).trans k⟩


private theorem box_nhds {z : RationalCross X} {W : Set (RationalCross X)}
    (hW : W ∈ 𝓝 z) :
    ∃ U : Set X, U ∈ 𝓝 (proj z) ∧ ∃ V : Set ℝ, V ∈ 𝓝 (height z) ∧ box U V ⊆ W := by
  rw [nhds_subtype_eq_comap,nhds_prod_eq] at hW
  obtain ⟨P,hP,k⟩ := mem_comap.mp hW
  obtain ⟨U,hU,V,hV,j⟩ := mem_prod_iff.mp hP
  exact ⟨U,hU,V,hV,(preimage_mono j).trans k⟩

theorem open_proj : IsOpenMap (proj (X := X)) := by
  intro W hW
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨z,hz,rfl⟩
  obtain ⟨U,hU,V,hV,k⟩ := box_nhds (hW.mem_nhds hz)
  obtain ⟨r,hr,q,rfl⟩ := mem_closure_iff_nhds.mp (Rat.denseRange_cast (height z)) V hV
  exact mem_of_superset hU fun x hx ↦ ⟨horizontal q x,k ⟨hx,hr⟩,rfl⟩

theorem open_height : IsOpenMap (height (X := X)) := by
  intro W hW
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨z,hz,rfl⟩
  obtain ⟨U,hU,V,hV,k⟩ := box_nhds (hW.mem_nhds hz)
  obtain ⟨x,hx,hD⟩ := mem_closure_iff_nhds.mp (DenseGraph.dense_selected (proj z)) U hU
  exact mem_of_superset hV fun r hr ↦ ⟨vertical ⟨x,hD⟩ r,k ⟨hx,hr⟩,rfl⟩

private theorem meagre_singleton {Y : Type*} [TopologicalSpace Y] [PreconnectedSpace Y]
    [Nontrivial Y] [T1Space Y] (y : Y) : IsMeagre ({y} : Set Y) := by
  apply IsNowhereDense.isMeagre
  rw [isClosed_singleton.isNowhereDense_iff]
  apply eq_empty_of_forall_notMem
  intro z hz
  have e := mem_singleton_iff.mp (interior_subset hz)
  subst z
  have ho : IsOpen ({y} : Set Y) := by
    rw [← singleton_subset_iff.mpr hz |>.antisymm' interior_subset]
    exact isOpen_interior
  obtain ⟨w,hw⟩ := exists_ne y
  exact hw (show w ∈ ({y} : Set Y) from
    (IsClopen.eq_univ ⟨isClosed_singleton,ho⟩ (singleton_nonempty y)).symm ▸ mem_univ w)

theorem meagre [SeparableSpace X] [PreconnectedSpace X] [Nontrivial X] [T1Space X] :
    IsMeagre (univ : Set (RationalCross X)) := by
  rw [univ_eq]
  apply IsMeagre.union
  · apply isMeagre_iUnion
    intro q
    refine (IsMeagre.preimage_of_isOpenMap continuous_height open_height
      (meagre_singleton (q : ℝ))).mono ?_
    rintro _ ⟨x,rfl⟩
    exact rfl
  · apply isMeagre_iUnion
    intro x
    refine (IsMeagre.preimage_of_isOpenMap continuous_proj open_proj
      (meagre_singleton x.val)).mono ?_
    rintro _ ⟨t,rfl⟩
    exact rfl

theorem dispersion [SeparableSpace X] [HasCountableDispersionSet X]
    [FunctionallyHausdorffSpace X] : HasCountableDispersionSet (RationalCross X) := by
  obtain ⟨A,hA,hD⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨B,hB,hBi,hBd⟩ := exists_countable_dense_subset {t : ℝ | Irrational t}
  have hd : Dense B := fun t ↦
    closure_minimal hBd isClosed_closure (dense_irrational t)
  let C := (⋃ q : ℚ, horizontal q '' A) ∪ ⋃ x : D, vertical x '' B
  have hc : C.Countable := (countable_iUnion fun _ ↦ hA.image _).union
    (countable_iUnion fun _ ↦ hB.image _)
  refine ⟨C,hc,?_⟩
  intro W hW hp
  have he {z : RationalCross X} (hz : z ∈ W) : height z ∉ B := by
    intro hb
    apply hW hz
    rcases z.property with h | h
    · exact Or.inr (mem_iUnion.mpr ⟨⟨proj z,h⟩,height z,hb,rfl⟩)
    · exact (hBi hb h).elim
  have hle {x y} (hx : x ∈ W) (hy : y ∈ W) : height x ≤ height y := by
    by_contra! h
    obtain ⟨t,h₁,h₂⟩ := hd.inter_open_nonempty _ isOpen_Ioo (nonempty_Ioo.mpr h)
    obtain ⟨z,hz,rfl⟩ := hp.intermediate_value hy hx continuous_height.continuousOn
      (Ioo_subset_Icc_self h₁)
    exact he hz h₂
  intro x hx y hy
  have eq {z} (hz : z ∈ W) : height z = height x := le_antisymm (hle hz hx) (hle hx hz)
  refine Subtype.ext (Prod.ext ?_ (eq hy).symm)
  have hP := hp.image _ (continuous_proj (X := X)).continuousOn
  by_cases h : height x ∈ range ((↑) : ℚ → ℝ)
  · obtain ⟨q,hq⟩ := h
    have hsub : proj '' W ⊆ Aᶜ := by
      rintro _ ⟨z,hz,rfl⟩ ha
      exact hW hz (Or.inl (mem_iUnion.mpr ⟨q,proj z,ha,
        Subtype.ext (Prod.ext rfl (hq.trans (eq hz).symm))⟩))
    exact hD _ hsub hP (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  · have hsub : proj '' W ⊆ D := by
      rintro _ ⟨z,hz,rfl⟩
      exact z.property.resolve_right (fun hr ↦ h ((eq hz) ▸ hr))
    change proj x = proj y
    by_contra hne
    obtain ⟨f,hf,hf'⟩ := FunctionallyHausdorffSpace.exists_continuousMap _ _ hne
    let g := fun z ↦ (f z).val
    have hg : Continuous g := continuous_subtypeVal.comp f.continuous
    have hct := ((to_countable D).mono hsub).image g
    have hI : Icc (0 : ℝ) 1 ⊆ g '' (proj '' W) := by
      have h0 : g (proj x) = 0 := by simp [g,hf]
      have h1 : g (proj y) = 1 := by simp [g,hf']
      rw [← h0,← h1]
      exact hP.intermediate_value (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
        hg.continuousOn
    exact not_le_of_gt zero_lt_one (Cardinal.Real.Icc_countable_iff.mp (hct.mono hI))


theorem dispersion_seed [HasCountableDispersionSet (RationalCross X)] :
    HasCountableDispersionSet X := by
  obtain ⟨A,hA,hD⟩ := HasCountableDispersionSet.exists_set (X := RationalCross X)
  have hi := isClosedEmbedding_horizontal (X := X) 0
  refine ⟨horizontal 0 ⁻¹' A, hA.preimage hi.injective,?_⟩
  intro B hB hp x hx y hy
  have hsub : horizontal 0 '' B ⊆ Aᶜ := image_subset_iff.mpr hB
  exact hi.injective (hD _ hsub (hp.image _ hi.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem not_totallyPathDisconnected [Nonempty X] :
    ¬ TotallyPathDisconnectedSpace (RationalCross X) := by
  intro h
  obtain ⟨x,hx⟩ := (DenseGraph.dense_selected (X := X)).nonempty
  have hj := (PathConnectedSpace.joined (0 : ℝ) 1).map (continuous_vertical ⟨x,hx⟩)
  exact zero_ne_one (congrArg height (h.eq_of_joined _ _ hj))

theorem path_seed [PathPreconnectedSpace (RationalCross X)] : PathPreconnectedSpace X :=
  ⟨fun x y ↦ (PathPreconnectedSpace.joined (horizontal 0 x) (horizontal 0 y)).map
    continuous_proj⟩

open Cardinal in
theorem card_le (h : #X ≤ 𝔠) : #(RationalCross X) ≤ 𝔠 := by
  calc #(RationalCross X) ≤ #(X × ℝ) := mk_le_of_injective Subtype.val_injective
    _ = #X * 𝔠 := by simp [mk_prod,mk_real]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' h le_rfl
    _ = 𝔠 := continuum_mul_self

open Cardinal in
theorem card [Nonempty X] (h : #X ≤ 𝔠) : #(RationalCross X) = 𝔠 := by
  obtain ⟨x,hx⟩ := (DenseGraph.dense_selected (X := X)).nonempty
  have hi : Function.Injective (vertical ⟨x,hx⟩) := fun _ _ e ↦ congrArg height e
  apply le_antisymm (card_le h)
  simpa [mk_real] using lift_mk_le_lift_mk_of_injective hi


theorem firstCountable [FirstCountableTopology X] : FirstCountableTopology (RationalCross X) := by
  constructor
  intro z
  rw [nhds_subtype_eq_comap,nhds_prod_eq]
  infer_instance

theorem lindelof [SeparableSpace X] [LindelofSpace X] : LindelofSpace (RationalCross X) := by
  rw [← isLindelof_univ_iff,univ_eq]
  exact (isLindelof_iUnion fun q ↦ isLindelof_range (continuous_horizontal q)).union
    (isLindelof_iUnion fun x ↦ isLindelof_range (continuous_vertical x))

end RationalCross
end TopologyByExample
