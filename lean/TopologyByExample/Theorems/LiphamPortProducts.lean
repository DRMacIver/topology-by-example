/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiphamCategoryModels
public import TopologyByExample.Spaces.LiphamFibres
public import TopologyByExample.Theorems.PortProduct
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.LeafBundle009
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Operators.ProductTransfers
import Mathlib.Tactic.TypeStar

/-!
# Port products of marked second countable Hausdorff spaces

Collapsing compact fibres over the marks preserves first countability and
paracompactness, even when the fibres are not Hausdorff. A nonseparable
fibre with an isolated point gives a nonhomogeneous example for each
choice of category under coanalytic induction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.LiphamPortProducts

open PortProduct

universe u

/-- The product of a second countable Baire space and a Baire space is a Baire space. -/
theorem baire_prod {Y D : Type*} [TopologicalSpace Y] [TopologicalSpace D]
    [SecondCountableTopology Y] [BaireSpace Y] [BaireSpace D] : BaireSpace (Y × D) := by
  constructor
  intro U ho hd
  let B := {V ∈ countableBasis Y | V.Nonempty}
  have : Countable B := ((countable_countableBasis Y).mono (show B ⊆ _ from
    fun _ h ↦ h.1)).to_subtype
  let S (i : ℕ × B) := Prod.snd '' (U i.1 ∩ (i.2.val ×ˢ univ))
  have hs : Dense (⋂ i, S i) := by
    refine dense_iInter_of_isOpen (fun i ↦ isOpenMap_snd _ ((ho _).inter
      ((isOpen_of_mem_countableBasis i.2.property.1).prod isOpen_univ))) ?_
    intro i
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨⟨y, d⟩, h, hu⟩ := (hd i.1).inter_open_nonempty _
      ((isOpen_of_mem_countableBasis i.2.property.1).prod hv) (i.2.property.2.prod hn)
    exact ⟨d, h.2, (y, d), ⟨hu, h.1, trivial⟩, rfl⟩
  refine dense_iff_inter_open.mpr fun W hw hn ↦ ?_
  obtain ⟨⟨a, b⟩, hab⟩ := hn
  obtain ⟨V, T, hv, ht, ha, hb, hsub⟩ := isOpen_prod_iff.mp hw a b hab
  obtain ⟨d, hdT, hdS⟩ := hs.inter_open_nonempty T ht ⟨b, hb⟩
  have hd' : Dense (⋂ n, {y | (y, d) ∈ U n}) := by
    refine dense_iInter_of_isOpen (fun n ↦ (ho n).preimage
      (continuous_id.prodMk continuous_const)) fun n ↦ ?_
    rw [(isBasis_countableBasis Y).dense_iff]
    intro V hV hne
    obtain ⟨⟨y, e⟩, ⟨hy, hyV, -⟩, he⟩ := mem_iInter.mp hdS (n, ⟨V, hV, hne⟩)
    change e = d at he
    subst e
    exact ⟨y, hyV, hy⟩
  obtain ⟨y, hyV, hy⟩ := hd'.inter_open_nonempty V hv ⟨a, ha⟩
  exact ⟨(y, d), hsub ⟨hyV, hdT⟩, mem_iInter.mpr fun n ↦ mem_iInter.mp hy n⟩

private theorem separable_of_homogeneous {Z : Type*} [TopologicalSpace Z]
    [LindelofSpace Z] (h : HomogeneousSpace Z) {U : Set Z} (ho : IsOpen U)
    (hn : U.Nonempty) (hs : IsSeparable U) : SeparableSpace Z := by
  obtain ⟨x, hx⟩ := hn
  choose e he using h.out x
  obtain ⟨r, hr, hr'⟩ := isLindelof_univ.elim_countable_subcover (fun z ↦ e z '' U)
    (fun z ↦ (e z).isOpenMap _ ho) fun z _ ↦ mem_iUnion.mpr ⟨z, x, hx, he z⟩
  have := hr.to_subtype
  apply isSeparable_univ_iff.mp
  apply IsSeparable.mono (IsSeparable.iUnion (s := fun z : r ↦ e z.val '' U)
    (fun z ↦ hs.image (e z.val).continuous))
  intro z hz
  obtain ⟨w, hw, he⟩ := mem_iUnion₂.mp (hr' hz)
  exact mem_iUnion.mpr ⟨⟨w, hw⟩, he⟩

/-- A closed projection with compact fibres pulls paracompactness back from its target. -/
private theorem para_of_closed {Z : Type*} {Y : Type} [TopologicalSpace Z] [TopologicalSpace Y]
    [ParacompactSpace Y] {p : Z → Y} (hc : Continuous p) (hf : IsClosedMap p)
    (hk : ∀ y, IsCompact (p ⁻¹' {y})) : ParacompactSpace Z := by
  constructor
  intro ι U ho hu
  choose I hI using fun y ↦ (hk y).elim_finite_subcover U ho (by rw [hu]; exact subset_univ _)
  let V (y : Y) := kernImage p (⋃ i ∈ I y, U i)
  have hv : ∀ y, IsOpen (V y) := fun _ ↦ isClosedMap_iff_kernImage.mp hf
    (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ ho _)
  obtain ⟨W, hw, hcov, hfin, hsub⟩ := precise_refinement V hv
    (iUnion_eq_univ_iff.mpr fun y ↦ ⟨y, fun z hz ↦ hI y hz⟩)
  refine ⟨Σ y, I y, fun i ↦ p ⁻¹' W i.1 ∩ U i.2.val,
    fun i ↦ ((hw _).preimage hc).inter (ho _), ?_, ?_, fun i ↦ ⟨_, inter_subset_right⟩⟩
  · refine iUnion_eq_univ_iff.mpr fun z ↦ ?_
    obtain ⟨y, hy⟩ := iUnion_eq_univ_iff.mp hcov (p z)
    obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (hsub y hy (x := z) rfl)
    exact ⟨⟨y, i, hi⟩, hy, hz⟩
  · intro z
    obtain ⟨L, hl, hlf⟩ := hfin (p z)
    refine ⟨p ⁻¹' L, hc.continuousAt hl, (hlf.biUnion fun y _ ↦
      finite_range (Sigma.mk (β := fun y ↦ ↥(I y)) y)).subset ?_⟩
    rintro ⟨y, i⟩ ⟨a, ha, hal⟩
    exact mem_iUnion₂.mpr ⟨y, ⟨p a, ha.1, hal⟩, mem_range_self i⟩

section Quotient

variable {Y : Type} [TopologicalSpace Y] {P : Set Y}
  (D : Type u) [TopologicalSpace D] [Nonempty D]

omit [Nonempty D] in
private theorem off (hp : IsClosed P) :
    IsOpenEmbedding (glue P D ∘ (Subtype.val : ↥(Pᶜ ×ˢ (univ : Set D)) → Y × D)) := by
  refine .of_continuous_injective_isOpenMap
    ((cont _ D).comp continuous_subtypeVal)
    (fun a b e ↦ Subtype.ext (inj _ D (a := a.val) (b := b.val) a.property.1 e)) ?_
  intro s hs
  rw [image_comp]
  change IsOpen (glue P D ⁻¹' (glue P D '' (Subtype.val '' s)))
  rw [show glue P D ⁻¹' (glue P D '' (Subtype.val '' s)) = Subtype.val '' s from by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro z ⟨_, ⟨w, hw, rfl⟩, he⟩
    exact ⟨w, hw, inj P D w.property.1 he⟩]
  exact (hp.isOpen_compl.prod isOpen_univ).isOpenMap_subtypeVal _ hs

private theorem closed_proj [CompactSpace D] : IsClosedMap (proj P D) := by
  intro S hs
  have he : proj P D '' S = Prod.fst '' (glue P D ⁻¹' S) := by
    rw [show (Prod.fst : Y × D → Y) = proj P D ∘ glue P D from
      funext fun z ↦ (proj_glue P D z).symm, image_comp, (surj P D).image_preimage]
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ (hs.preimage (cont P D))

private theorem para [ParacompactSpace Y] [CompactSpace D] : ParacompactSpace (Space P D) := by
  refine para_of_closed (cont_proj P D) (closed_proj D) fun y ↦ ?_
  have he : proj P D ⁻¹' {y} = range (fun d ↦ copy P D d y) := by
    ext z
    constructor
    · intro hz
      obtain ⟨⟨w, d⟩, rfl⟩ := surj P D z
      have hw : w = y := by simpa only [mem_preimage, proj_glue, mem_singleton_iff] using hz
      subst w
      exact ⟨d, rfl⟩
    · rintro ⟨d, rfl⟩
      exact proj_copy P D d y
  rw [he]
  exact isCompact_range ((cont P D).comp (continuous_const.prodMk continuous_id))

private theorem first [FirstCountableTopology Y] [CompactSpace D] [FirstCountableTopology D]
    (hp : ∀ s ⊆ P, IsClosed s) : FirstCountableTopology (Space P D) := by
  constructor
  intro z
  obtain ⟨⟨y, d⟩, rfl⟩ := surj P D z
  by_cases hy : y ∈ P
  · have he : proj P D ⁻¹' {y} = {glue P D (y, d)} :=
      (one P D y hy).eq_singleton_of_mem (show glue P D (y, d) ∈ _ from proj_glue P D _)
    have h := (closed_proj D (P := P)).comap_nhds_eq (cont_proj P D) y
    rw [he, nhdsSet_singleton] at h
    rw [← h]
    infer_instance
  · have he : glue P D ⁻¹' {glue P D (y, d)} = {(y, d)} := by
      ext z
      exact ⟨fun hz ↦ (inj P D (a := (y, d)) hy (show glue P D z = _ from hz).symm).symm,
        fun hz ↦ congrArg _ (mem_singleton_iff.mp hz)⟩
    have h := (closed P D hp).comap_nhds_eq (cont P D) (glue P D (y, d))
    rw [he, nhdsSet_singleton] at h
    rw [← map_comap_of_surjective (surj P D) (𝓝 _), h]
    infer_instance

end Quotient

open LiphamCategoryCones

/-- The model with the chosen category. -/
def model (h : VidnyanszkyCoanalyticInduction) : (b : Bool) → Model b
  | true => polishModel h
  | false => sheetModel h

open PolishBiconnectedVL in
private theorem closed_marks (h : VidnyanszkyCoanalyticInduction) :
    ∀ A ⊆ setDX (spaceData h), IsClosed A := by
  intro A hs
  apply Metric.isClosed_of_pairwise_le_dist one_pos
  intro x hx y hy hne
  obtain ⟨i, rfl⟩ := hs hx
  obtain ⟨j, rfl⟩ := hs hy
  exact (dist_mark_mark _ (fun e : i = j ↦ hne (e ▸ rfl))).ge

open PolishBiconnectedVL LiphamRationalSheets in
private theorem closed_core (h : VidnyanszkyCoanalyticInduction) (b : Bool) :
    ∀ A ⊆ (model h b).core, IsClosed A := by
  cases b
  · change ∀ A ⊆ core h, IsClosed A
    intro A hs
    let f : LiphamRationalSheets.Space h → PolishBiconnectedVL.Space h := fun z ↦ z.val.1
    have hz (z : LiphamRationalSheets.Space h) (hz : z ∈ core h) : z.val.2 = 0 := by
      obtain ⟨i, hi⟩ := z.property
      change z.val.1 ∈ setDX (spaceData h) at hz
      rw [hi, Metric.infDist_zero_of_mem hz, zero_mul]
    have he : f ⁻¹' (f '' A) = A := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro z ⟨w, hw, he⟩
      have hm : f z ∈ setDX (spaceData h) := he ▸ (show f w ∈ setDX (spaceData h) from hs hw)
      have : w = z := Subtype.ext (Prod.ext he ((hz w (hs hw)).trans (hz z hm).symm))
      exact this ▸ hw
    rw [← he]
    exact (closed_marks h _ (image_subset_iff.mpr hs)).preimage continuous_subtypeVal.fst
  · exact closed_marks h

variable (D : Type u) [TopologicalSpace D]

/-- Package the quotient with its topology, returning the label space outside
the coanalytic induction hypothesis. -/
def bundle (b : Bool) : Σ Z : Type u, TopologicalSpace Z := by
  classical
  exact if h : VidnyanszkyCoanalyticInduction then
    ⟨PortProduct.Space (model h b).core D, inferInstance⟩
  else ⟨D, inferInstance⟩

/-- The port product of the Polish model or the rational sheets with a label space. -/
def Product (b : Bool) (D : Type u) [TopologicalSpace D] := (bundle D b).1

instance (b : Bool) : TopologicalSpace (Product b D) := (bundle D b).2

/-- Properties of port products with totally disconnected labels. -/
structure Common (b : Bool) (Z : Type u) [TopologicalSpace Z] : Prop where
  /-- Nondegeneracy. -/
  nt : Nontrivial Z
  /-- Closed singletons. -/
  t1 : T1Space Z
  /-- Biconnectedness. -/
  bic : BiconnectedSpace Z
  /-- Deleting a point never disperses. -/
  free : ¬HasDispersionPoint Z
  /-- The lifted marks disperse. -/
  cds : HasCountableDispersionSet Z
  /-- Countable subcovers. -/
  lind : LindelofSpace Z
  /-- The product has the prescribed category. -/
  cat : BaireSpace Z ↔ b = true
  /-- The model is not a countable union of compact sets. -/
  sigma : ¬SigmaCompactSpace Z
  /-- Disjoint nonempty open sets obstruct local connectedness. -/
  localConn : ¬LocallyConnectedSpace Z
  /-- Homogeneity forces separability in the presence of isolated labels. -/
  symm : HasIsolatedPoint D → HomogeneousSpace Z → SeparableSpace Z
  /-- Separable products have separable labels. -/
  sep : SeparableSpace Z → SeparableSpace D
  /-- First countability in both directions for compact labels. -/
  first : CompactSpace D → (FirstCountableTopology Z ↔ FirstCountableTopology D)
  /-- Hausdorffness in both directions. -/
  t2 : T2Space Z ↔ T2Space D

/-- Extra transfers when the model is metrizable. -/
structure Profile (b : Bool) (Z : Type u) [TopologicalSpace Z] : Prop extends Common D b Z where
  /-- Locally finite refinements. -/
  para : ParacompactSpace Z
  /-- Perfect normality in both directions. -/
  pn : PerfectlyNormalSpace Z ↔ PerfectlyNormalSpace D

variable [Nonempty D] [CompactSpace D] [T1Space D] [TotallyDisconnectedSpace D] [BaireSpace D]

omit [T1Space D] [TotallyDisconnectedSpace D] [BaireSpace D] in
private theorem lind_of_compact {Y : Type} [TopologicalSpace Y] [LindelofSpace Y] {P : Set Y}
    : LindelofSpace (PortProduct.Space P D) := by
  constructor
  rw [← (surj P D).range_eq, ← image_univ]
  exact isLindelof_univ.image (cont P D)

omit [CompactSpace D] in
private theorem common {b : Bool} {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    [Nontrivial Y] [T2Space Y] [BiconnectedSpace Y] {P : Set Y}
    (hp : ∀ A ⊆ P, IsClosed A) (hcount : P.Countable) (hmeet : CoreIntersection Y P)
    (hnop : ¬HasDispersionPoint Y) (hsigma : ¬SigmaCompactSpace Y)
    (hcat : BaireSpace Y ↔ b = true) (hl : LindelofSpace (PortProduct.Space P D)) :
    Common D b (PortProduct.Space P D) := by
  let Z := PortProduct.Space P D
  let π := proj P D
  have cp : Continuous π := cont_proj P D
  have sp : Surjective π := fun y ↦ ⟨copy P D (Classical.arbitrary D) y, proj_copy P D _ y⟩
  obtain ⟨y, hy⟩ := exists_notMem_of_forall_isClosed hp
  have hn : P.Nonempty := by
    obtain ⟨z, _, hz⟩ := hmeet univ univ isPreconnected_univ isPreconnected_univ
      nontrivial_univ.not_subsingleton nontrivial_univ.not_subsingleton
    exact ⟨z, hz⟩
  have hc : IsClosed P := hp _ Subset.rfl
  have hd : Dense Pᶜ := by
    refine dense_iff_inter_open.mpr fun V hv ⟨z, hz⟩ ↦ ?_
    by_contra hf
    have hsub : V ⊆ P := fun x hx ↦ by_contra fun h ↦ hf ⟨x, hx, h⟩
    apply not_isOpen_singleton_of_preconnectedSpace z
    have he : {z} = V ∩ (V \ {z})ᶜ := by
      ext a
      by_cases h : a = z <;> simp [h, hz]
    rw [he]
    exact hv.inter (hp _ (sdiff_subset.trans hsub)).isOpen_compl
  have : T1Space Z := t1 P D hp
  have : BiconnectedSpace Z := bic P D hp hn hmeet
  have e := label P D hp hy
  have j := off D hc
  refine {
    nt := sp.nontrivial
    t1 := inferInstance
    bic := inferInstance
    free := noPoint P D hnop
    cds := cds P D hp hcount (isTotallyDisconnected_compl_of_coreIntersection hmeet)
    lind := hl
    cat := ?_
    sigma := ?_
    localConn := ?_
    symm := ?_
    sep := ?_
    first := fun _ ↦ ⟨fun _ ↦ e.isEmbedding.firstCountableTopology, fun _ ↦ first D hp⟩
    t2 := ⟨fun _ ↦ e.isEmbedding.t2Space, ?_⟩ }
  · rw [← hcat]
    constructor
    · intro _
      constructor
      intro U ho hu
      have h := dense_iInter_of_isOpen (fun n ↦ (ho n).preimage cp)
        (fun n ↦ (hu n).preimage (open_proj P D))
      rw [← preimage_iInter] at h
      exact (sp.denseRange.dense_image cp h).mono (image_preimage_subset _ _)
    · intro _
      have : BaireSpace (Y × D) := baire_prod
      have := (hc.isOpen_compl.prod (isOpen_univ (X := D))).baireSpace
      exact baireSpace_of_isInducing_of_denseRange j.isInducing
        ((surj P D).denseRange.comp (hd.prod dense_univ).denseRange_subtypeVal (cont P D))
  · intro _
    have hs : IsSigmaCompact (univ : Set Y) := by
      rw [← sp.range_eq]
      exact isSigmaCompact_range cp
    exact hsigma ⟨hs⟩
  · intro _
    have := preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace (X := Z)
    obtain ⟨a, b, hab⟩ := exists_pair_ne Y
    obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation hab
    obtain ⟨z, hz, hz'⟩ := nonempty_preirreducible_inter (hu.preimage cp) (hv.preimage cp)
      ((singleton_nonempty a).mono (singleton_subset_iff.mpr ha) |>.preimage sp)
      ((singleton_nonempty b).mono (singleton_subset_iff.mpr hb) |>.preimage sp)
    exact disjoint_left.mp hd hz hz'
  · intro hi hh
    obtain ⟨d, hdo⟩ := hi.exists_isOpen_singleton
    have ho : IsOpen (copy P D d '' Pᶜ) := by
      change IsOpen (glue P D ⁻¹' (copy P D d '' Pᶜ))
      have he : glue P D ⁻¹' (copy P D d '' Pᶜ) = Pᶜ ×ˢ {d} := by
        ext z
        constructor
        · rintro ⟨w, hw, he⟩
          have := inj P D (a := (w,d)) hw he
          exact this ▸ (show (w,d) ∈ Pᶜ ×ˢ {d} from ⟨hw, rfl⟩)
        · rintro ⟨hw, he⟩
          exact ⟨z.1, hw, congrArg (glue P D) (Prod.ext rfl (mem_singleton_iff.mp he).symm)⟩
      rw [he]
      exact hc.isOpen_compl.prod hdo
    exact separable_of_homogeneous hh ho ⟨_, mem_image_of_mem _ hy⟩
      ((IsSeparable.of_separableSpace _).image (cont_copy _ _ _))
  · intro _
    have := j.separableSpace
    have hsur : Surjective (Prod.snd ∘ (Subtype.val : ↥(Pᶜ ×ˢ (univ : Set D)) → Y × D)) :=
      fun d ↦ ⟨⟨(y,d), hy, trivial⟩, rfl⟩
    exact hsur.denseRange.separableSpace (continuous_snd.comp continuous_subtypeVal)
  · intro _
    constructor
    intro x z hne
    by_cases he : π x = π z
    · obtain ⟨⟨a, d⟩, rfl⟩ := surj P D x
      obtain ⟨⟨w, e⟩, rfl⟩ := surj P D z
      simp only [π, proj_glue] at he
      subst w
      have ha : a ∉ P := fun h ↦ hne ((shared P D h d).trans (shared P D h e).symm)
      let x : ↥(Pᶜ ×ˢ (univ : Set D)) := ⟨(a,d), ha, trivial⟩
      let z : ↥(Pᶜ ×ˢ (univ : Set D)) := ⟨(a,e), ha, trivial⟩
      let f := glue P D ∘ (Subtype.val : ↥(Pᶜ ×ˢ (univ : Set D)) → Y × D)
      have h : x ≠ z := fun hx ↦ hne (congrArg f hx)
      obtain ⟨U, V, hu, hv, hx, hz, hdis⟩ := t2_separation h
      exact ⟨f '' U, f '' V, j.isOpenMap _ hu, j.isOpenMap _ hv,
        mem_image_of_mem f hx, mem_image_of_mem f hz, disjoint_image_of_injective j.injective hdis⟩
    · obtain ⟨U, V, hu, hv, hx, hz, hdis⟩ := t2_separation he
      exact ⟨_, _, hu.preimage cp, hv.preimage cp, hx, hz, hdis.preimage π⟩

omit [CompactSpace D] [TotallyDisconnectedSpace D] [BaireSpace D] in
private theorem hl_product {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    [RegularSpace Y] [T1Space Y] [RegularSpace D] [HereditarilyLindelofSpace D]
    {P : Set Y} (hp : ∀ A ⊆ P, IsClosed A) :
    HereditarilyLindelofSpace (PortProduct.Space P D) ∧
      PerfectlyNormalSpace (PortProduct.Space P D) := by
  let Z := PortProduct.Space P D
  have : T1Space Z := t1 P D hp
  have : HereditarilyLindelofSpace (D × Y) :=
    SatW1.hereditarilyLindelofSpace_prod_of_secondCountable
  let f := glue P D ∘ Prod.swap
  have hf : Continuous f := (cont P D).comp continuous_swap
  have hfc : IsClosedMap f := (closed P D hp).comp (Homeomorph.prodComm D Y).isClosedMap
  have hf' : Surjective f := (surj P D).comp (Homeomorph.prodComm D Y).surjective
  have : NormalSpace Z := normalSpace_of_closed_continuous_surjective hf hfc hf'
  have : HereditarilyLindelofSpace Z := by
    refine ⟨fun S _ ↦ ?_⟩
    exact image_preimage_eq S hf' ▸ (HereditarilyLindelofSpace.isLindelof (f ⁻¹' S)).image hf
  exact ⟨inferInstance, perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace⟩

private theorem model_free {b : Bool} (m : Model b) : ¬HasDispersionPoint m.M := by
  intro h
  obtain ⟨p, ht⟩ := h.exists_point
  have hs := ht _ Subset.rfl (m.survives _ (finite_singleton p))
  obtain ⟨x, hx⟩ := exists_notMem_of_countable (hs.countable.union (countable_singleton p))
  exact hx (or_iff_not_imp_right.mpr fun hn ↦ hn)

private theorem model_sigma {b : Bool} (m : Model b) : ¬SigmaCompactSpace m.M := by
  intro _
  obtain ⟨a, b, hab⟩ := exists_pair_ne m.M
  exact hab (isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace isSigmaCompact_univ
    univ Subset.rfl isPreconnected_univ trivial trivial)

private theorem profile_model {b : Bool} (m : Model b) (hp : ∀ A ⊆ m.core, IsClosed A) :
    Profile D b (PortProduct.Space m.core D) := by
  let P := m.core
  obtain ⟨y, hy⟩ := exists_notMem_of_countable m.count
  have e := label P D hp hy
  refine ⟨common D hp m.count m.meet (model_free m) (model_sigma m) m.category
    (lind_of_compact D), para D, fun _ ↦ e.isInducing.perfectlyNormalSpace, ?_⟩
  intro _
  have : HereditarilyLindelofSpace D :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact (hl_product D hp).2

/-- The chosen marked model has precisely the required transfer properties. -/
theorem profile (h : VidnyanszkyCoanalyticInduction) (b : Bool) :
    Profile D b (Product b D) := by
  let F (s : Σ Z : Type u, TopologicalSpace Z) := @Profile D _ b s.1 s.2
  change F (bundle D b)
  rw [bundle, dite_eq_left h]
  exact profile_model D (model h b) (closed_core h b)

/-! ### Nonregular products -/

attribute [local instance] ArensSquare.nonempty

/-- Marks on the cone blow-up with the Arens square as fibre. -/
def arensCore {b : Bool} (m : Model b) : Set (ConeBlowUp m.M m.point ArensSquare) :=
  ConeBlowUp.proj ⁻¹' m.core

/-- Use the port product on the cone blow-up when coanalytic induction holds. -/
def arensBundle (b : Bool) : Σ Z : Type u, TopologicalSpace Z := by
  classical
  exact if h : VidnyanszkyCoanalyticInduction then
    ⟨PortProduct.Space (arensCore (model h b)) D, inferInstance⟩
  else ⟨D, inferInstance⟩

/-- Port products with a nonregular section. -/
def ArensProduct (b : Bool) (D : Type u) [TopologicalSpace D] := (arensBundle D b).1

instance (b : Bool) : TopologicalSpace (ArensProduct b D) := (arensBundle D b).2

/-- The closed section prevents regularity and paracompactness. -/
structure ArensProfile (b : Bool) (Z : Type u) [TopologicalSpace Z] : Prop
    extends Common D b Z where
  /-- Failure of regularity. -/
  reg : ¬RegularSpace Z
  /-- Failure of paracompactness. -/
  para : ¬ParacompactSpace Z

private theorem arensProfile_model {b : Bool} (m : Model b) (hp : ∀ A ⊆ m.core, IsClosed A) :
    ArensProfile D b (PortProduct.Space (arensCore m) D) := by
  let Y := ConeBlowUp m.M m.point ArensSquare
  let p : Y → m.M := ConeBlowUp.proj
  have hpc : Continuous p := ConeBlowUp.continuous_proj
  have ha : m.point ∉ m.core := (exists_notMem_of_countable m.count).choose_spec
  have hs (k : m.M) (hk : k ∈ m.core) : (p ⁻¹' {k}).Subsingleton :=
    ConeBlowUp.proj_fiber_subsingleton (ne_of_mem_of_not_mem hk ha)
  have hcl : ∀ A ⊆ arensCore m, IsClosed A := by
    intro A hA
    have he : p ⁻¹' (p '' A) = A := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro z ⟨w, hw, he⟩
      have : w = z := hs (p w) (hA hw) rfl he.symm
      exact this ▸ hw
    rw [← he]
    exact (hp _ (image_subset_iff.mpr hA)).preimage hpc
  have hct : (arensCore m).Countable := by
    refine (m.count.biUnion fun k hk ↦ (hs k hk).countable).mono ?_
    exact fun z hz ↦ mem_iUnion₂.mpr ⟨p z, hz, rfl⟩
  have h := LiphamCategoryCones.properties_model ArensSquare m
  have := h.bic
  have := h.nt
  have : T2Space Y := h.t2.mpr inferInstance
  have : SecondCountableTopology Y := h.second.mpr inferInstance
  have e := section_closed _ D hcl (Classical.arbitrary D)
  have hr : ¬RegularSpace Y := fun hreg ↦ ArensSquare.not_regularSpace (h.reg.mp hreg)
  refine ⟨common D hcl hct (ConeBlowUp.coreIntersection ha m.meet) h.free h.sigma h.category
    (lind_of_compact D),
    fun _ ↦ hr e.isEmbedding.regularSpace, ?_⟩
  intro _
  have := e.paracompactSpace
  have : NormalSpace Y := normalSpace_of_paracompactSpace_of_t2Space
  exact hr inferInstance

/-- Port products of the cone-modified models with compact labels. -/
theorem arensProfile (h : VidnyanszkyCoanalyticInduction) (b : Bool) :
    ArensProfile D b (ArensProduct b D) := by
  let F (s : Σ Z : Type u, TopologicalSpace Z) := @ArensProfile D _ b s.1 s.2
  change F (arensBundle D b)
  rw [arensBundle, dite_eq_left h]
  exact arensProfile_model D (model h b) (closed_core h b)


/-! ### Noncompact hereditarily Lindelöf labels -/

omit [CompactSpace D] [TotallyDisconnectedSpace D] [BaireSpace D] in
private theorem compactness_of_first {Y : Type} [TopologicalSpace Y] [PreconnectedSpace Y]
    [T1Space Y] [Nontrivial Y] {P : Set Y} (hp : ∀ A ⊆ P, IsClosed A) (hne : P.Nonempty)
    [FirstCountableTopology (PortProduct.Space P D)] : CountablyCompactSpace D := by
  obtain ⟨p, hP⟩ := hne
  let z := copy P D (Classical.arbitrary D) p
  obtain ⟨U, hu⟩ := Filter.exists_antitone_basis (𝓝 z)
  constructor
  apply IsCountablyCompact.of_seq_clusterPt
  intro d _
  by_contra hn
  have : (𝓝[≠] p).NeBot := neBot_of_not_isOpen (not_isOpen_singleton_of_preconnectedSpace p)
  have hex (n : ℕ) : ∃ y, y ≠ p ∧ copy P D (d n) y ∈ U n := by
    have he : copy P D (d n) p = z := (shared P D hP _).trans (shared P D hP _).symm
    have ht : copy P D (d n) ⁻¹' U n ∈ 𝓝 p :=
      (cont_copy P D (d n)).continuousAt (he.symm ▸ hu.mem n)
    exact Filter.nonempty_of_mem (inter_mem_nhdsWithin {p}ᶜ ht)
  choose y hy hyu using hex
  let F (n : ℕ) : Set (Y × D) := {(y n, d n)}
  have hf : LocallyFinite F := by
    rintro ⟨a, x⟩
    have hx : ¬MapClusterPt x atTop d := fun h ↦ hn ⟨x, trivial, h⟩
    rw [mapClusterPt_iff_frequently] at hx
    obtain ⟨V, hv⟩ := not_forall.mp hx
    obtain ⟨hv, hnot⟩ := not_imp.mp hv
    obtain ⟨N, hN⟩ := eventually_atTop.mp (not_frequently.mp hnot)
    refine ⟨Prod.snd ⁻¹' V, continuous_snd.continuousAt hv, (finite_Iio N).subset ?_⟩
    rintro n ⟨w, hw, hwV⟩
    obtain rfl := mem_singleton_iff.mp hw
    exact lt_of_not_ge fun h ↦ hN n h hwV
  have hc := closed P D hp _ (hf.isClosed_iUnion fun _ ↦ isClosed_singleton)
  have hout : z ∉ glue P D '' ⋃ n, F n := by
    rintro ⟨w, hw, he⟩
    obtain ⟨n, rfl⟩ := mem_iUnion.mp hw
    exact hy n (by simpa only [z, proj_glue, proj_copy] using congrArg (proj P D) he)
  obtain ⟨n, hsub⟩ := hu.mem_iff.mp (hc.isOpen_compl.mem_nhds hout)
  exact hsub (hyu n) ⟨(y n, d n), mem_iUnion.mpr ⟨n, rfl⟩, rfl⟩

/-- Perfect normality survives for hereditarily Lindelöf regular labels.
First countability at a mark forces countable compactness of the labels. -/
structure LindelofProfile (b : Bool) (Z : Type u) [TopologicalSpace Z] : Prop
    extends Common D b Z where
  /-- Perfect normality of the product. -/
  perfect : PerfectlyNormalSpace Z
  /-- Obstruction to first countability. -/
  countablyCompact : FirstCountableTopology Z → CountablyCompactSpace D

omit [CompactSpace D] in
/-- Port products with regular hereditarily Lindelöf labels. -/
theorem lindelofProfile [RegularSpace D] [HereditarilyLindelofSpace D]
    (h : VidnyanszkyCoanalyticInduction) (b : Bool) :
    LindelofProfile D b (Product b D) := by
  let F (s : Σ Z : Type u, TopologicalSpace Z) := @LindelofProfile D _ b s.1 s.2
  change F (bundle D b)
  rw [bundle, dite_eq_left h]
  let m := model h b
  have hp : ∀ A ⊆ m.core, IsClosed A := closed_core h b
  obtain ⟨hl, hn⟩ := hl_product D hp
  obtain ⟨p, _, hP⟩ := m.meet univ univ isPreconnected_univ isPreconnected_univ
    nontrivial_univ.not_subsingleton nontrivial_univ.not_subsingleton
  exact ⟨common D hp m.count m.meet (model_free m) (model_sigma m) m.category inferInstance,
    hn, fun _ ↦ compactness_of_first D hp ⟨p, hP⟩⟩

end TopologyByExample.LiphamPortProducts
