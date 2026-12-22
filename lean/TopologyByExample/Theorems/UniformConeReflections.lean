/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.UniformConeTransfers
import TopologyByExample.Operators.CoreProductTransfers
import TopologyByExample.Theorems.LocallyCompactCategory
import TopologyByExample.Theorems.ProductCovering
import TopologyByExample.Theorems.TinyBundle018

/-!
# Further transfers for uniform-height cones

A uniform-height cone is metacompact, countably paracompact or semiregular exactly when its base
is. The same holds for second category if the base is nonempty. If the cone is pseudocompact, so is the base, and if the cone is
normal, then the base is countably paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

private theorem locallyCompact_coneHeight : LocallyCompactSpace ConeHeight :=
  isLocallyClosed_Ioc.locallyCompactSpace

/-! ### Covering properties -/

/-- A family on the positive part, cut down to heights above `ε`, with one more set. -/
private def raised (ε : ℝ) (V : Set (Set (X × ConeHeight))) (u : Set (UniformCone X)) :
    Set (Set (UniformCone X)) :=
  insert u ((fun v ↦ of '' (v ∩ {p | ε < p.2.val})) '' V)

private theorem isOpen_raised {ε : ℝ} {V : Set (Set (X × ConeHeight))} {u : Set (UniformCone X)}
    (hu : IsOpen u) (hV : ∀ v ∈ V, IsOpen v) : ∀ r ∈ raised ε V u, IsOpen r := by
  rintro _ (rfl | ⟨v, hv, rfl⟩)
  · exact hu
  · exact isOpen_image_of ((hV v hv).inter
      (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)))

omit [TopologicalSpace X] in
private theorem sUnion_raised {ε δ : ℝ} (hδ : 0 < δ) (hε : ε < δ) {V : Set (Set (X × ConeHeight))}
    {u : Set (UniformCone X)} (hu : {z : UniformCone X | height z < δ} ⊆ u)
    (hV : ⋃₀ V = univ) : ⋃₀ raised ε V u = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  by_cases hz : height z < δ
  · exact ⟨u, mem_insert _ _, hu hz⟩
  · cases z with
    | none => exact absurd hδ hz
    | some p =>
      obtain ⟨v, hv, hpv⟩ := mem_sUnion.mp (hV.symm ▸ mem_univ p : p ∈ ⋃₀ V)
      exact ⟨_, .inr ⟨v, hv, rfl⟩, p, ⟨hpv, hε.trans_le (not_lt.mp hz)⟩, rfl⟩

omit [TopologicalSpace X] in
private theorem raised_refines {ε : ℝ} {V : Set (Set (X × ConeHeight))}
    {U : Set (Set (UniformCone X))} {u : Set (UniformCone X)} (hu : u ∈ U)
    (hV : ∀ v ∈ V, ∃ s ∈ preimage of '' U, v ⊆ s) : ∀ r ∈ raised ε V u, ∃ s ∈ U, r ⊆ s := by
  rintro _ (rfl | ⟨v, hv, rfl⟩)
  · exact ⟨_, hu, Subset.rfl⟩
  · obtain ⟨_, ⟨s, hs, rfl⟩, h⟩ := hV v hv
    exact ⟨s, hs, image_subset_iff.mpr (inter_subset_left.trans h)⟩

omit [TopologicalSpace X] in
private theorem finite_raised_meeting {ε : ℝ} {V : Set (Set (X × ConeHeight))}
    {u t : Set (UniformCone X)}
    (h : {v ∈ V | (v ∩ {p | ε < p.2.val} ∩ of ⁻¹' t).Nonempty}.Finite) :
    {r ∈ raised ε V u | (r ∩ t).Nonempty}.Finite := by
  refine ((h.image fun v ↦ of '' (v ∩ {p | ε < p.2.val})).insert u).subset ?_
  rintro _ ⟨rfl | ⟨v, hv, rfl⟩, hn⟩
  · exact mem_insert _ _
  · obtain ⟨_, ⟨p, hp, rfl⟩, ht⟩ := hn
    exact .inr ⟨v, ⟨hv, p, hp, ht⟩, rfl⟩

private theorem exists_strip {U : Set (Set (UniformCone X))} (hUo : ∀ u ∈ U, IsOpen u)
    (hU : ⋃₀ U = univ) :
    ∃ u ∈ U, ∃ δ : ℝ, 0 < δ ∧ {z : UniformCone X | height z < δ} ⊆ u := by
  obtain ⟨u, hu, ha⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ apex : apex ∈ ⋃₀ U)
  exact ⟨u, hu, exists_strip_subset ((hUo u hu).mem_nhds ha)⟩

omit [TopologicalSpace X] in
private theorem traces_cover {U : Set (Set (UniformCone X))} (hU : ⋃₀ U = univ) :
    ⋃₀ (preimage (of : X × ConeHeight → UniformCone X) '' U) = univ := by
  rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ]

/-- A uniform-height cone is metacompact if and only if its base is. -/
theorem metacompactSpace_iff : MetacompactSpace (UniformCone X) ↔ MetacompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_base.metacompactSpace, fun _ ↦ ⟨fun U hUo hU ↦ ?_⟩⟩
  have := locallyCompact_coneHeight
  have hP : MetacompactSpace (X × ConeHeight) := ProductCovering.metacompactSpace_prod
  obtain ⟨u, hu, δ, hδ, huδ⟩ := exists_strip hUo hU
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := hP.pointFinite_refinement (preimage of '' U)
    (forall_mem_image.mpr fun s hs ↦ (hUo s hs).preimage continuous_of) (traces_cover hU)
  refine ⟨raised (δ / 2) V u, isOpen_raised (hUo u hu) hVo,
    sUnion_raised hδ (by linarith) huδ hV, fun z ↦ ?_, raised_refines hu hVU⟩
  have h : {v ∈ V | (v ∩ {p | δ / 2 < p.2.val} ∩ of ⁻¹' {z}).Nonempty}.Finite := by
    cases z with
    | none => exact finite_empty.subset fun v ⟨_, p, _, hp⟩ ↦ of_ne_apex p hp
    | some p =>
      refine ((hVf p).image Subtype.val).subset ?_
      rintro v ⟨hv, q, hq, hqp⟩
      exact ⟨⟨v, hv⟩, of_injective hqp ▸ hq.1, rfl⟩
  exact ((finite_raised_meeting h).preimage Subtype.val_injective.injOn).subset
    fun r hr ↦ ⟨r.property, z, hr, rfl⟩

/-- A uniform-height cone is countably paracompact if and only if its base is. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (UniformCone X) ↔ CountablyParacompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_base.countablyParacompactSpace,
    fun _ ↦ ⟨fun U hUc hUo hU ↦ ?_⟩⟩
  have := locallyCompact_coneHeight
  have hP : CountablyParacompactSpace (X × ConeHeight) :=
    ProductCovering.countablyParacompactSpace_prod
  obtain ⟨u, hu, δ, hδ, huδ⟩ := exists_strip hUo hU
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := hP.locallyFinite_refinement (preimage of '' U)
    (hUc.image _) (forall_mem_image.mpr fun s hs ↦ (hUo s hs).preimage continuous_of)
    (traces_cover hU)
  refine ⟨raised (δ / 2) V u, isOpen_raised (hUo u hu) hVo,
    sUnion_raised hδ (by linarith) huδ hV, locallyFinite_subtype_iff.mpr fun z ↦ ?_,
    raised_refines hu hVU⟩
  cases z with
  | none =>
    refine ⟨_, strip_mem_nhds (half_pos hδ), finite_raised_meeting (finite_empty.subset ?_)⟩
    rintro v ⟨_, p, ⟨_, hp⟩, hp'⟩
    exact lt_asymm hp (show p.2.val < δ / 2 from hp')
  | some p =>
    obtain ⟨t, ht, htf⟩ := locallyFinite_subtype_iff.mp hVf p
    refine ⟨_, isOpenEmbedding_of.image_mem_nhds.mpr ht, finite_raised_meeting (htf.subset ?_)⟩
    rintro v ⟨hv, q, hq, hqt⟩
    exact ⟨hv, q, hq.1, (of_injective.mem_set_image).mp hqt⟩

/-- The base of a normal uniform-height cone is countably paracompact. -/
theorem countablyParacompactSpace_of_normalSpace [NormalSpace (UniformCone X)] :
    CountablyParacompactSpace X := by
  let φ : unitInterval → ConeHeight := fun t ↦ ⟨(1 + t.val) / 2,
    by have := t.property.1; linarith, by have := t.property.2; linarith⟩
  have hφ : IsClosedEmbedding φ := by
    refine Continuous.isClosedEmbedding (Continuous.subtype_mk (by fun_prop) _) fun s t h ↦ ?_
    have : (1 + s.val) / 2 = (1 + t.val) / 2 := congrArg Subtype.val h
    exact Subtype.ext (by linarith)
  have hf : IsClosedEmbedding ((of : X × ConeHeight → UniformCone X) ∘ Prod.map id φ) := by
    refine ⟨isOpenEmbedding_of.isEmbedding.comp (IsEmbedding.id.prodMap hφ.isEmbedding), ?_⟩
    convert isClosed_le continuous_const (continuous_height (X := X)) (f := fun _ ↦ (1 / 2 : ℝ))
      using 1
    ext z
    constructor
    · rintro ⟨p, rfl⟩
      change (1 / 2 : ℝ) ≤ (1 + p.2.val) / 2
      linarith [p.2.property.1]
    · intro hz
      cases z with
      | none =>
        have : (1 / 2 : ℝ) ≤ 0 := hz
        norm_num at this
      | some p =>
        have h : (1 / 2 : ℝ) ≤ p.2.val := hz
        refine ⟨(p.1, ⟨2 * p.2.val - 1, by linarith, by linarith [p.2.property.2]⟩),
          congrArg of (Prod.ext rfl (Subtype.ext ?_))⟩
        change (1 + (2 * p.2.val - 1)) / 2 = p.2.val
        ring
  have : NormalSpace (X × unitInterval) := hf.normalSpace
  exact countablyParacompactSpace_of_normalSpace_prod_unitInterval

/-! ### Pseudocompactness -/

/-- The base of a pseudocompact uniform-height cone is pseudocompact. -/
theorem pseudocompactSpace_of [h : PseudocompactSpace (UniformCone X)] : PseudocompactSpace X := by
  refine ⟨fun f ↦ ?_⟩
  let g : UniformCone X → ℝ := fun z ↦ z.elim 0 fun p ↦ f p.1 * max 0 (2 * p.2.val - 1)
  have hg : Continuous g := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    cases z with
    | none =>
      refine (continuousAt_const (y := (0 : ℝ))).congr ?_
      filter_upwards [strip_mem_nhds (X := X) (show (0 : ℝ) < 1 / 2 by norm_num)] with z hz
      cases z with
      | none => rfl
      | some p =>
        have : 2 * p.2.val - 1 ≤ 0 := by
          have : p.2.val < 1 / 2 := hz
          linarith
        change 0 = f p.1 * max 0 (2 * p.2.val - 1)
        rw [max_eq_left this, mul_zero]
    | some p =>
      refine (isOpenEmbedding_of.continuousAt_iff (x := p)).mp (Continuous.continuousAt ?_)
      change Continuous fun p : X × ConeHeight ↦ f p.1 * max 0 (2 * p.2.val - 1)
      fun_prop
  obtain ⟨ha, hb⟩ := h.bddAbove_and_bddBelow_range ⟨g, hg⟩
  have hs : range f ⊆ range g := by
    rintro _ ⟨x, rfl⟩
    refine ⟨base x, ?_⟩
    change f x * max 0 (2 * 1 - 1) = f x
    norm_num
  exact ⟨ha.mono hs, hb.mono hs⟩

/-! ### Category -/

/-- If a uniform-height cone is meagre, then so is its base. -/
theorem meagre_base (h : IsMeagre (univ : Set (UniformCone X))) : IsMeagre (univ : Set X) := by
  have := locallyCompact_coneHeight
  have : Nonempty ConeHeight := ⟨⟨1, by norm_num, le_rfl⟩⟩
  by_contra hx
  refine not_isMeagre_univ_prod_of_locallyCompact_right (Y := ConeHeight) hx ?_
  simpa using h.preimage_of_isOpenMap continuous_of isOpenEmbedding_of.isOpenMap

/-! ### Semiregularity -/

private theorem preimage_interior_closure {Z W : Type*} [TopologicalSpace Z] [TopologicalSpace W]
    {f : Z → W} (hf : IsOpenEmbedding f) (s : Set W) :
    f ⁻¹' interior (closure s) = interior (closure (f ⁻¹' s)) := by
  rw [← hf.isOpenMap.preimage_closure_eq_closure_preimage hf.continuous,
    hf.isOpenMap.preimage_interior_eq_interior_preimage hf.continuous]

private theorem semiregularSpace_of_isOpenEmbedding {Z W : Type*} [TopologicalSpace Z]
    [TopologicalSpace W] {f : Z → W} (hf : IsOpenEmbedding f) [h : SemiregularSpace W] :
    SemiregularSpace Z := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) fun z O hz hO ↦ ?_⟩
  obtain ⟨U, hU, hzU, hUO⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (mem_image_of_mem f hz) (hf.isOpenMap O hO)
  refine ⟨f ⁻¹' U, ?_, hzU, ?_⟩
  · change interior (closure (f ⁻¹' U)) = f ⁻¹' U
    rw [← preimage_interior_closure hf, show interior (closure U) = U from hU]
  · rw [← hf.injective.preimage_image O]
    exact preimage_mono hUO

/-- A uniform-height cone is semiregular if and only if its base is. -/
theorem semiregularSpace_iff : SemiregularSpace (UniformCone X) ↔ SemiregularSpace X := by
  have : Nonempty ConeHeight := ⟨⟨1, by norm_num, le_rfl⟩⟩
  constructor
  · intro _
    have := semiregularSpace_of_isOpenEmbedding (isOpenEmbedding_of (X := X))
    exact CoreProductTransfers.semiregularSpace_of_prod_left (Y := ConeHeight)
  intro hX
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) fun z W hz hW ↦ ?_⟩
  cases z with
  | none =>
    obtain ⟨ε, hε, hεW⟩ := exists_strip_subset (hW.mem_nhds hz)
    refine ⟨interior (closure {z | height z < ε / 2}), by simp, ?_, ?_⟩
    · exact interior_maximal subset_closure (isOpen_lt continuous_height continuous_const)
        (half_pos hε)
    · refine interior_subset.trans fun z hz' ↦ hεW ?_
      have : height z ≤ ε / 2 := closure_lt_subset_le continuous_height continuous_const hz'
      exact lt_of_le_of_lt this (half_lt_self hε)
  | some p =>
    have : Nonempty X := ⟨p.1⟩
    have hP : SemiregularSpace (X × ConeHeight) :=
      CoreProductTransfers.semiregularSpace_prod_iff.mpr ⟨hX, inferInstance⟩
    have hp := p.2.property.1
    obtain ⟨O, hO, hpO, hOs⟩ := hP.isTopologicalBasis.exists_subset_of_mem_open
      (show p ∈ of ⁻¹' W ∩ {q | p.2.val / 2 < q.2.val} from ⟨hz, half_lt_self hp⟩)
      ((hW.preimage continuous_of).inter
        (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)))
    have hOo : IsOpen O := by
      rw [← show interior (closure O) = O from hO]
      exact isOpen_interior
    refine ⟨of '' O, Subset.antisymm (fun z hz ↦ ?_)
      (interior_maximal subset_closure (isOpen_image_of hOo)), ⟨p, hpO, rfl⟩,
      image_subset_iff.mpr fun q hq ↦ (hOs hq).1⟩
    cases z with
    | none =>
      have hc : closure (of '' O) ⊆ {z | p.2.val / 2 ≤ height z} :=
        closure_minimal (image_subset_iff.mpr fun q hq ↦
          show p.2.val / 2 ≤ q.2.val from le_of_lt (hOs hq).2)
          (isClosed_le continuous_const continuous_height)
      have : p.2.val / 2 ≤ 0 := hc (interior_subset hz)
      linarith
    | some q =>
      have hq : q ∈ of ⁻¹' interior (closure (of '' O)) := hz
      rw [preimage_interior_closure isOpenEmbedding_of, of_injective.preimage_image,
        show interior (closure O) = O from hO] at hq
      exact ⟨q, hq, rfl⟩

end TopologyByExample.UniformCone
