/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
public import Mathlib.Algebra.Module.TransferInstance
public import Mathlib.Topology.Order.Separable
public import Mathlib.Analysis.Convex.Contractible

/-!
# Compatible orders, real vector spaces and hereditary realcompactness

We transport order and vector space structures along homeomorphisms and use
noncompact countably compact subspaces to obstruct hereditary realcompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A T₁ space admitting a linear order with convex neighbourhood bases. -/
class GeneralizedOrderedSpace (X : Type*) [TopologicalSpace X] : Prop extends T1Space X where
  /-- The order and the convex refinement property. -/
  out : ∃ _ : LinearOrder X, ∀ x : X, ∀ U ∈ 𝓝 x,
    ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U

/-- An order topology for a well order. -/
class OrdinalTopologySpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- A compatible well order. -/
  out : ∃ _ : LinearOrder X, WellFoundedLT X ∧ OrderTopology X

/-- A compatible real vector space structure, with no separation assumption. -/
class RealVectorTopologySpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Continuous vector addition, negation and real scalar multiplication. -/
  out : ∃ (_ : AddCommGroup X) (_ : Module ℝ X), IsTopologicalAddGroup X ∧ ContinuousSMul ℝ X

/-- Every subspace is realcompact. -/
class HereditarilyRealcompactSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Realcompactness on subtypes. -/
  out : ∀ s : Set X, RealcompactSpace s

/-- Convex neighbourhood bases restrict to embedded subspaces. -/
theorem generalizedOrdered_of_embedding [h : GeneralizedOrderedSpace Y]
    {f : X → Y} (hf : IsEmbedding f) : GeneralizedOrderedSpace X := by
  obtain ⟨o, ho⟩ := h.out
  let : LinearOrder X := LinearOrder.lift' f hf.injective
  have := hf.t1Space
  refine ⟨‹LinearOrder X›, fun x U hu ↦ ?_⟩
  rw [hf.nhds_eq_comap] at hu
  obtain ⟨A, ha, hsub⟩ := mem_comap.mp hu
  obtain ⟨V, hv, hc, hva⟩ := ho (f x) A ha
  refine ⟨f ⁻¹' V, hf.continuous.continuousAt hv, ?_, (preimage_mono hva).trans hsub⟩
  exact ⟨fun _ hx _ hy _ hz ↦ hc.out hx hy hz⟩

/-- Generalized orderability is preserved by homeomorphisms. -/
theorem Homeomorph.generalizedOrdered_iff (e : X ≃ₜ Y) :
    GeneralizedOrderedSpace X ↔ GeneralizedOrderedSpace Y :=
  ⟨fun _ ↦ generalizedOrdered_of_embedding e.symm.isEmbedding,
    fun _ ↦ generalizedOrdered_of_embedding e.isEmbedding⟩

private theorem ordinal_pull (e : X ≃ₜ Y) [h : OrdinalTopologySpace Y] :
    OrdinalTopologySpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  classical
  let : LinearOrder X := e.toEquiv.linearOrder
  refine ⟨‹LinearOrder X›, InvImage.wf e hw, ⟨?_⟩⟩
  rw [e.isInducing.eq_induced]
  have hm : StrictMono e := fun _ _ h ↦ h
  apply hm.induced_topology_eq_preorder
  rw [e.surjective.range_eq]
  exact ordConnected_univ

/-- Ordinal spaces are preserved by homeomorphisms. -/
theorem Homeomorph.ordinalTopology_iff (e : X ≃ₜ Y) :
    OrdinalTopologySpace X ↔ OrdinalTopologySpace Y :=
  ⟨fun _ ↦ ordinal_pull e.symm, fun _ ↦ ordinal_pull e⟩

/-- A compatible well order is in particular a compatible linear order. -/
theorem orderable_of_ordinal [h : OrdinalTopologySpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, _, ht⟩ := h.out
  exact ⟨o, ht⟩

/-- The canonical order on an ordinal initial segment. -/
theorem OrdinalSpace.ordinalTopology {α : Ordinal.{0}} : OrdinalTopologySpace (Iio α) :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- The countable ordinals in their usual order. -/
theorem OmegaOne.ordinalTopology : OrdinalTopologySpace OmegaOne :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- Adjoining a last element preserves well ordering. -/
theorem OmegaOnePlusOne.ordinalTopology : OrdinalTopologySpace (OnePoint OmegaOne) :=
  (Homeomorph.ordinalTopology_iff homeomorphWithTop).mpr
    ⟨inferInstance, inferInstance, inferInstance⟩

/-- The Sorgenfrey half-open intervals are convex. -/
theorem SorgenfreyLine.generalizedOrdered : GeneralizedOrderedSpace SorgenfreyLine := by
  refine ⟨inferInstance, fun x U hu ↦ ?_⟩
  obtain ⟨y, hxy, hsub⟩ := (nhds_basis_Ico x).mem_iff.mp hu
  exact ⟨Ico x y, (isOpen_Ico x y).mem_nhds ⟨le_rfl, hxy⟩, ordConnected_Ico, hsub⟩

/-- A compatible vector space structure gives a real TVS topology. -/
theorem vectorTopology [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X]
    [ContinuousSMul ℝ X] : RealVectorTopologySpace X :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

private theorem vector_pull (e : X ≃ₜ Y) [h : RealVectorTopologySpace Y] :
    RealVectorTopologySpace X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  let : AddCommGroup X := e.toEquiv.addCommGroup
  let : Module ℝ X := e.toEquiv.addEquiv.module ℝ
  have : ContinuousAdd X := ⟨e.symm.continuous.comp
    ((e.continuous.comp continuous_fst).add (e.continuous.comp continuous_snd))⟩
  have : ContinuousNeg X := ⟨e.symm.continuous.comp e.continuous.neg⟩
  exact ⟨‹_›, ‹_›, ⟨⟩, ⟨e.symm.continuous.comp
    (continuous_fst.smul (e.continuous.comp continuous_snd))⟩⟩

/-- Real TVS topologies are preserved by homeomorphisms. -/
theorem Homeomorph.vectorTopology_iff (e : X ≃ₜ Y) :
    RealVectorTopologySpace X ↔ RealVectorTopologySpace Y :=
  ⟨fun _ ↦ vector_pull e.symm, fun _ ↦ vector_pull e⟩

/-- Any space embedded in a hereditarily realcompact space is realcompact. -/
theorem realcompact_of_embedding [h : HereditarilyRealcompactSpace Y] {f : X → Y}
    (hf : IsEmbedding f) : RealcompactSpace X :=
  (Homeomorph.realcompactSpace_iff hf.toHomeomorph).mpr (h.out _)

/-- Hereditary realcompactness passes to subspaces. -/
theorem hereditaryRealcompact_of_embedding [HereditarilyRealcompactSpace Y] {f : X → Y}
    (hf : IsEmbedding f) : HereditarilyRealcompactSpace X :=
  ⟨fun _ ↦ realcompact_of_embedding (hf.comp IsEmbedding.subtypeVal)⟩

/-- Hereditary realcompactness is preserved by homeomorphisms. -/
theorem Homeomorph.hereditaryRealcompact_iff (e : X ≃ₜ Y) :
    HereditarilyRealcompactSpace X ↔ HereditarilyRealcompactSpace Y :=
  ⟨fun _ ↦ hereditaryRealcompact_of_embedding e.symm.isEmbedding,
    fun _ ↦ hereditaryRealcompact_of_embedding e.isEmbedding⟩

/-- Hereditarily realcompact spaces are realcompact. -/
theorem realcompact_of_hereditary [HereditarilyRealcompactSpace X] : RealcompactSpace X :=
  realcompact_of_embedding (IsEmbedding.id (X := X))

/-- Order topologies have convex neighbourhood bases. -/
theorem generalizedOrdered_of_orderable
    (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) : GeneralizedOrderedSpace X := by
  obtain ⟨o, ho⟩ := h
  refine ⟨o, fun x U hu ↦ ?_⟩
  obtain ⟨V, ⟨⟨hv, hvc⟩, hx⟩, hsub⟩ := (nhds_basis_isOpen_ordConnected x).mem_iff.mp hu
  exact ⟨V, hv.mem_nhds hx, hvc, hsub⟩

/-- The usual order works on the Michael line. -/
theorem MichaelLine.generalizedOrdered : GeneralizedOrderedSpace MichaelLine := by
  let : LinearOrder MichaelLine := LinearOrder.lift' toReal toReal.injective
  refine ⟨‹LinearOrder MichaelLine›, fun x U hu ↦ ?_⟩
  by_cases hx : Irrational (toReal x)
  · exact ⟨{x}, (isOpen_singleton hx).mem_nhds rfl, ordConnected_singleton,
      singleton_subset_iff.mpr (mem_of_mem_nhds hu)⟩
  obtain ⟨V, hv, hsub⟩ := (mem_nhds_of_not_irrational hx).mp hu
  obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, h⟩ := (nhds_basis_Ioo _).mem_iff.mp hv
  exact ⟨_, (isOpen_preimage (isOpen_Ioo (a := a) (b := b))).mem_nhds ⟨ha, hb⟩,
    ⟨fun _ hy _ hz _ ht ↦ ordConnected_Ioo.out hy hz ht⟩, (preimage_mono h).trans hsub⟩

/-- Hereditarily Lindelöf Tychonoff spaces are hereditarily realcompact. -/
theorem hereditarilyRealcompact_of_lindelof [HereditarilyLindelofSpace X]
    (h : CompletelyRegularSpace X ∧ T2Space X) : HereditarilyRealcompactSpace X := by
  obtain ⟨hr, ht⟩ := h
  exact ⟨fun _ ↦ realcompactSpace_of_lindelofSpace⟩

/-- A noncompact countably compact subspace obstructs hereditary realcompactness. -/
theorem not_hereditaryRealcompact_of_embedding [CountablyCompactSpace X]
    (hn : ¬ CompactSpace X) {f : X → Y} (hf : IsEmbedding f) :
    ¬ HereditarilyRealcompactSpace Y := by
  intro h
  have := realcompact_of_embedding hf
  exact hn RealcompactSpace.compactSpace

/-- The countable ordinals are a non-realcompact subspace. -/
theorem OmegaOnePlusOne.not_hereditarilyRealcompact :
    ¬ HereditarilyRealcompactSpace (OnePoint OmegaOne) :=
  not_hereditaryRealcompact_of_embedding OmegaOne.not_compactSpace
    OnePoint.isOpenEmbedding_coe.isEmbedding

/-- The continuum cube contains a copy of the countable ordinals. -/
theorem ContinuumCube.not_hereditarilyRealcompact :
    ¬ HereditarilyRealcompactSpace ContinuumCube := by
  obtain ⟨f, hf⟩ := ContinuumCubeProducts.exists_isClosedEmbedding_ordinal
  exact not_hereditaryRealcompact_of_embedding OmegaOne.not_compactSpace
    (hf.isEmbedding.comp WithTop.isEmbedding_coe)

/-- The closed long ray contains the noncompact countably compact long ray. -/
theorem LongRay.not_hereditarilyRealcompact :
    ¬ HereditarilyRealcompactSpace (OnePoint LongRay) :=
  not_hereditaryRealcompact_of_embedding not_compactSpace OnePoint.isOpenEmbedding_coe.isEmbedding

/-- Novák's space is a noncompact countably compact subspace of the ultrafilters. -/
theorem NovakSpace.not_hereditaryRealcompact_ultrafilters :
    ¬ HereditarilyRealcompactSpace (Ultrafilter ℕ) :=
  not_hereditaryRealcompact_of_embedding not_compactSpace IsEmbedding.subtypeVal

/-- The first coordinate axis contains the countable ordinals. -/
theorem FiniteSupportOrdinalPower.not_hereditarilyRealcompact :
    ¬ HereditarilyRealcompactSpace Space := by
  intro h
  exact OmegaOnePlusOne.not_hereditarilyRealcompact
    (hereditaryRealcompact_of_embedding
      (IsEmbedding.of_comp continuous_axis (continuous_ev 0) IsEmbedding.id))

/-- A well order has open initial segments through each point. -/
theorem scattered_of_ordinal [h : OrdinalTopologySpace X] : ScatteredSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  apply scatteredSpace_of_isOpen_Iic
  intro x
  by_cases hn : (Ioi x).Nonempty
  · let y := hw.min (Ioi x) hn
    have hxy : x < y := hw.min_mem (Ioi x) hn
    have he : Iic x = Iio y := by
      ext z
      exact ⟨fun hz ↦ (show z ≤ x from hz).trans_lt hxy,
        fun hz ↦ le_of_not_gt fun hxz ↦ hw.not_lt_min (Ioi x) hxz hz⟩
    rw [he]
    exact isOpen_Iio
  · have he : Iic x = univ := eq_univ_of_forall fun z ↦
      le_of_not_gt fun h ↦ hn ⟨z, h⟩
    rw [he]
    exact isOpen_univ

/-- Scalar multiplication contracts the space to zero. -/
theorem contractible_of_vector [h : RealVectorTopologySpace X] : ContractibleSpace X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  infer_instance

/-- Straight segments join any two points by an arc. -/
theorem injectivelyPathConnected_of_vector
    [h : RealVectorTopologySpace X] : InjectivelyPathConnectedSpace X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  exact injectivelyPathConnectedSpace_of_real_vector_space

/-- Vector addition supplies a compatible group structure. -/
theorem group_of_vector [h : RealVectorTopologySpace X] : AdmitsTopologicalGroupStructure X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  exact ⟨inferInstanceAs (Group (Multiplicative X)),
    inferInstanceAs (IsTopologicalGroup (Multiplicative X))⟩

/-- Products of real TVS topologies have coordinatewise operations. -/
theorem vector_prod [h : RealVectorTopologySpace X] [k : RealVectorTopologySpace Y] :
    RealVectorTopologySpace (X × Y) := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  obtain ⟨g', m', ht', hs'⟩ := k.out
  exact vectorTopology

/-- A nonempty product inherits the hereditary realcompactness obstruction
of either factor. -/
theorem hereditaryRealcompact_factors [Nonempty X] [Nonempty Y]
    [HereditarilyRealcompactSpace (X × Y)] :
    HereditarilyRealcompactSpace X ∧ HereditarilyRealcompactSpace Y := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  exact ⟨hereditaryRealcompact_of_embedding (f := fun x ↦ (x, b))
      (IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id),
    hereditaryRealcompact_of_embedding (f := fun y ↦ (a, y))
      (IsEmbedding.of_comp (continuous_const.prodMk continuous_id) continuous_snd IsEmbedding.id)⟩

/-- The initial summand is a convex copy of the closed ordinal. -/
theorem OmegaOnePlusOnePlusReverseOmega.not_hereditarilyRealcompact :
    ¬ HereditarilyRealcompactSpace OmegaOnePlusOnePlusReverseOmega := by
  have hf : IsEmbedding ofTop := by
    apply (show StrictMono ofTop from fun _ _ h ↦ ofTop_lt_ofTop.mpr h).isEmbedding_of_ordConnected
    constructor
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ z hz
    rcases eq_ofTop_or_eq_ofNat z with ⟨c, rfl⟩ | ⟨n, rfl⟩
    · exact mem_range_self _
    · exact (not_ofNat_le_ofTop hz.2).elim
  exact not_hereditaryRealcompact_of_embedding OmegaOne.not_compactSpace
    (hf.comp WithTop.isEmbedding_coe)

/-- The long circle contains a noncompact countably compact final segment. -/
theorem OpenLongRay.not_hereditarilyRealcompact :
    ¬ HereditarilyRealcompactSpace (OnePoint OpenLongRay) := by
  have : CountablyCompactSpace (Ici (r 0)) :=
    isCountablyCompact_iff_countablyCompactSpace.mp (isCountablyCompact_Ici _)
  exact not_hereditaryRealcompact_of_embedding
    (not_compactSpace_of_noMaxOrder (X := Ici (r 0)))
    (OnePoint.isOpenEmbedding_coe.isEmbedding.comp IsEmbedding.subtypeVal)

/-- In a GO-space open rays are open, so distinct points can be separated. -/
theorem t2_of_go [h : GeneralizedOrderedSpace X] : T2Space X := by
  obtain ⟨o, ho⟩ := h.out
  have hL : ∀ x y : X, x < y → Iio y ∈ 𝓝 x := by
    intro x y hxy
    obtain ⟨V, hv, hc, hs⟩ := ho x {y}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hxy.ne)
    exact mem_of_superset hv fun z hz ↦ lt_of_not_ge fun hyz ↦
      hs (hc.out (mem_of_mem_nhds hv) hz ⟨hxy.le, hyz⟩) rfl
  have hR : ∀ x y : X, x < y → Ioi x ∈ 𝓝 y := by
    intro x y hxy
    obtain ⟨V, hv, hc, hs⟩ := ho y {x}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hxy.ne')
    exact mem_of_superset hv fun z hz ↦ lt_of_not_ge fun hzx ↦
      hs (hc.out hz (mem_of_mem_nhds hv) ⟨hzx, hxy.le⟩) rfl
  have hd : ∀ x y : X, x < y → Disjoint (𝓝 x) (𝓝 y) := by
    intro x y hxy
    by_cases h : (Ioo x y).Nonempty
    · obtain ⟨z, hxz, hzy⟩ := h
      exact disjoint_of_disjoint_of_mem (Set.disjoint_left.mpr fun _ ha hb ↦ lt_asymm ha hb)
        (hL x z hxz) (hR z y hzy)
    · exact disjoint_of_disjoint_of_mem (Set.disjoint_left.mpr fun z ha hb ↦ h ⟨z, hb, ha⟩)
        (hL x y hxy) (hR x y hxy)
  exact t2Space_iff_disjoint_nhds.mpr fun x y hne ↦
    (lt_or_gt_of_ne hne).elim (hd x y) fun h ↦ (hd y x h).symm

namespace FortissimoCardinalities

open Cardinal

private theorem small_initial {Z : Type} [LinearOrder Z] {p : Z}
    (h : ∀ a < p, (Iic a).Countable) : #(Iio p) ≤ ℵ₁ := by
  by_contra hbad
  obtain ⟨e⟩ := (Cardinal.le_def AlephOne (Iio p)).mp (by
    rw [mk_toType, Ordinal.card_omega]
    exact (not_le.mp hbad).le)
  let f (i : AlephOne) := (e i).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hcov : Iio p ⊆ ⋃ i, Iic (f i) := by
    intro x hx
    by_contra hn
    have := alephOne_uncountable
    apply not_countable_univ (α := AlephOne)
    exact ((h x hx).preimage hf).mono fun i _ ↦
      le_of_not_ge fun hi ↦ hn (mem_iUnion.mpr ⟨i, hi⟩)
  apply hbad
  refine (mk_le_mk_of_subset hcov).trans ((mk_iUnion_le _).trans ?_)
  rw [mk_toType, Ordinal.card_omega]
  refine le_trans ?_ (mul_eq_self aleph0_lt_aleph_one.le).le
  apply mul_le_mul' le_rfl
  apply ciSup_le'
  intro i
  have := (h _ (e i).property).to_subtype
  exact mk_le_aleph0.trans aleph0_lt_aleph_one.le

/-- The two sides of the particular point would each have size at most aleph one. -/
theorem not_generalizedOrdered : ¬ GeneralizedOrderedSpace (Fortissimo AlephTwo) := by
  intro h
  obtain ⟨o, ho⟩ := h.out
  let p : Fortissimo AlephTwo := Fortissimo.point
  have avoid : ∀ a ≠ p, ∃ V : Set (Fortissimo AlephTwo),
      p ∈ V ∧ a ∉ V ∧ OrdConnected V ∧ Vᶜ.Countable := by
    intro a ha
    obtain ⟨V, hv, hc, hs⟩ := ho p {a}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds ha.symm)
    have hp := mem_of_mem_nhds hv
    refine ⟨V, hp, fun ha ↦ hs ha rfl, hc, ?_⟩
    rw [← Fortissimo.image_some_preimage_some (s := Vᶜ) (by simpa using hp), preimage_compl]
    exact ((Fortissimo.mem_nhds_point_iff.mp hv).2).image _
  have hl : #(Iio p) ≤ ℵ₁ := by
    apply small_initial
    intro a ha
    obtain ⟨V, hp, hn, hc, hV⟩ := avoid a ha.ne
    apply hV.mono
    intro x hx hv
    exact hn (hc.out hv hp ⟨hx, ha.le⟩)
  have hr : #(Ioi p) ≤ ℵ₁ := by
    apply small_initial (p := OrderDual.toDual p)
    intro a ha
    obtain ⟨V, hp, hn, hc, hV⟩ := avoid a ha.ne
    apply hV.mono
    intro x hx hv
    exact hn (hc.out hp hv ⟨ha.le, hx⟩)
  have he : Set.univ = Iio p ∪ Ioi p ∪ {p} := by
    ext x
    simp only [mem_univ, mem_union, mem_Iio, mem_Ioi, mem_singleton_iff, true_iff]
    exact (lt_trichotomy x p).elim (fun h ↦ .inl (.inl h))
      (fun h ↦ h.elim Or.inr fun h ↦ .inl (.inr h))
  have hu : #(Iio p ∪ Ioi p : Set (Fortissimo AlephTwo)) ≤ ℵ₁ :=
    (mk_union_le _ _).trans ((add_le_add hl hr).trans (add_eq_self aleph0_lt_aleph_one.le).le)
  have hh :=
    (mk_union_le (Iio p ∪ Ioi p : Set (Fortissimo AlephTwo)) {p}).trans (add_le_add_left hu _)
  rw [← he, mk_univ, alephTwo_cardinal, mk_singleton, add_one_eq aleph0_lt_aleph_one.le] at hh
  exact (aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)).not_ge hh

end FortissimoCardinalities

end TopologyByExample
