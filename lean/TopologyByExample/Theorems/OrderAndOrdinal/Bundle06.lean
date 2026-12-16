/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Module.TransferInstance
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.Order.Separable
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.General.Bundle19
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.General.Bundle16
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.General.Bundle11
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.OrderAndOrdinal.Bundle06`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.OrderExtra
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrdinalSquareCorner
section _Consolidated_002

/-!
# A nowhere dense P-set over the ordinal square's corner

The compact ordinal square has weight at most continuum and a nonisolated
P-point at its top corner. Under CH it is a continuous image of the remainder
with nowhere dense corner fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.DeletedOrdinalSquare

/-- The closed first uncountable ordinal is zero-dimensional. -/
instance : ZeroDimensionalSpace (WithTop OmegaOne) :=
  (Homeomorph.zeroDimensionalSpace_iff OmegaOnePlusOne.homeomorphWithTop).mp inferInstance

/-- The top ordinal is a P-point: countably many tail bounds have a countable supremum. -/
theorem isPPoint_top : SpecialPoints.IsPPoint (⊤ : WithTop OmegaOne) := by
  refine ⟨fun S hSc hSn ↦ ?_⟩
  let := hSc.to_subtype
  have hn (U : S) : ∃ a : OmegaOne, Ioi (a : WithTop OmegaOne) ⊆ U.val := by
    obtain ⟨a, ha, hU⟩ := nhds_top_basis.mem_iff.mp (hSn U.val U.property)
    obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp ha.ne
    exact ⟨a, hU⟩
  choose a ha using hn
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  apply mem_of_superset (Ioi_mem_nhds (WithTop.coe_lt_top b))
  intro x hx
  apply mem_sInter.mpr
  intro U hU
  exact ha ⟨U, hU⟩ ((WithTop.coe_le_coe.mpr (hb (mem_range_self (⟨U, hU⟩ : S)))).trans_lt hx)

/-- The product corner is a P-point. -/
theorem isPPoint_corner : SpecialPoints.IsPPoint ((⊤, ⊤) : Compactification) := by
  let : CountableInterFilter (𝓝 (⊤ : WithTop OmegaOne)) := isPPoint_top
  change CountableInterFilter (𝓝 ((⊤, ⊤) : Compactification))
  rw [nhds_prod_eq, Filter.prod_eq_inf]
  infer_instance

/-- The corner is not isolated, since it is in the closure of the deleted square. -/
theorem corner_singleton_not_mem_nhds :
    ({((⊤, ⊤) : Compactification)} : Set Compactification) ∉ 𝓝 (⊤, ⊤) := by
  intro hn
  obtain ⟨x, hx, y, hy⟩ := mem_closure_iff_nhds.mp corner_mem_closure _ hn
  exact y.property (hy.trans hx)

/-- The compact ordinal square has weight at most continuum, without CH. -/
theorem weightAtMost_compactification : ClopenPatterns.WeightAtMost Compactification continuum := by
  have hc : #(WithTop OmegaOne) ≤ continuum := by
    change #(Option OmegaOne) ≤ continuum
    rw [mk_option, OrdinalCardinalities.omegaOne,
      add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))]
    exact aleph_one_le_continuum
  have hw := ClopenPatterns.WeightAtMost.order aleph0_le_continuum hc
  exact hw.prod aleph0_le_continuum hw

/-- Under CH the ordinal square is a remainder image with nowhere dense corner fibre. -/
theorem exists_surjection_thin_corner (hCH : continuum.{0} = aleph 1) :
    ∃ f : StoneCechRemainder → Compactification, Continuous f ∧ Function.Surjective f ∧
      _root_.interior (f ⁻¹' {((⊤, ⊤) : Compactification)}) = ∅ :=
  StoneCechRemainder.exists_surjection_thin_fibre_of_ch hCH weightAtMost_compactification
    isPPoint_corner corner_singleton_not_mem_nhds

end TopologyByExample.DeletedOrdinalSquare

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.TightMoreOrdinals
section _Consolidated_003

/-!
# Countable witnesses and sequential limits in ordinal and related spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open _root_.OnePoint

/-- The attached copy of a convergent sequence has a nonconstant limit. -/
theorem HartModifiedCocountable.not_seq_discrete :
    ¬ SequentiallyDiscreteSpace HartModifiedCocountable := by
  intro h
  have ht := OnePoint.tendsto_coe_infty (X := ℕ)
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at ht
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _
    ((continuous_right.tendsto _).comp ht)).exists
  exact OnePoint.coe_ne_infty n (Sum.inr.inj hn)

/-- The real part is dense but its countable subsets are closed. -/
theorem HartModifiedCocountable.not_tight : ¬ CountablyTightSpace HartModifiedCocountable := by
  intro h
  have hd : right ∞ ∈ closure (range left) := by
    by_contra hn
    have hc := countable_of_isClosed_of_ne_univ isClosed_closure
      (fun he ↦ hn (he.symm ▸ mem_univ _))
    exact not_countable_univ (α := ℝ) ((hc.preimage (f := left) Sum.inl_injective).mono
      fun x _ ↦ show left x ∈ closure (range left) from subset_closure (mem_range_self x))
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hd
  have he (y) : right y ∉ C := fun hy ↦ by
    obtain ⟨x,hx⟩ := hs hy
    exact Sum.inl_ne_inr hx
  have hh : IsClosed C := by
    apply isOpen_compl_iff.mp
    intro _
    exact ⟨by simpa using hc, by rw [eq_univ_of_forall (s := right ⁻¹' Cᶜ) he]; exact isOpen_univ⟩
  exact he _ (hh.closure_subset hm)

/-- A point on the top edge sees the interior, but no countable part of it. -/
theorem CohenModifiedPlank.not_tight : ¬ CountablyTightSpace CohenModifiedPlank := by
  intro h
  let A := {x | (toProd x).2 ≠ ⊤}
  have hd : edge ⊥ ∈ closure A := by
    refine mem_closure_iff.mpr fun U ho hm ↦ ?_
    obtain ⟨b, hb⟩ := exists_interior_mem_iInter ⊥ (fun _ ↦ U) fun _ ↦ ho.mem_nhds hm
    exact ⟨_, mem_iInter.mp hb 0, WithTop.coe_ne_top⟩
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hd
  exact hs ((isClosed_of_countable_interior hc fun _ h ↦ hs h).closure_subset hm) rfl

open Prod.Lex in
/-- The final point of the altered long ray misses every bounded initial part. -/
theorem AlteredLongRay.not_tight : ¬ CountablyTightSpace AlteredLongRay := by
  intro h
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ (denseRange_ofLongRay infty)
  have hcount : (ofLongRay ⁻¹' C).Countable := hc.preimage ofLongRay_injective
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable
    (hcount.image fun x ↦ (ofLex x).1)
  obtain ⟨z,hz,hz'⟩ := (mem_closure_iff_nhds_basis' hasBasis_nhds_infty).mp hm
    (Order.succ b) trivial
  obtain ⟨p,rfl⟩ := hs hz'
  exact (Order.lt_succ b).not_ge ((ofLongRay_mem_U.mp hz).1.trans
    (hb ⟨p,hz',rfl⟩))

namespace CofiniteRightRayOmegaOnePlusOne

/-- Countable sets of countable ordinals cannot reach the endpoint. -/
theorem not_tight : ¬ CountablyTightSpace CofiniteRightRayOmegaOnePlusOne := by
  intro h
  have hd : ⊤ ∈ closure (range point) := by
    refine mem_closure_iff.mpr fun U ho hm ↦ ?_
    obtain ⟨a, ha⟩ := contains_tail ho ⟨_, hm⟩
    exact ⟨_, ha a le_rfl, mem_range_self _⟩
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hd
  have hi : Function.Injective point := WithTop.coe_injective
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.preimage hi)
  have ho : IsOpen (Ici (point (Order.succ b)) \ ∅) :=
    isTopologicalBasis.isOpen ⟨_, _, finite_empty, rfl⟩
  obtain ⟨x,hx,hx'⟩ := mem_closure_iff.mp hm _ ho ⟨mem_Ici.mpr le_top, by simp⟩
  obtain ⟨z,rfl⟩ := hs hx'
  exact (Order.lt_succ b).not_ge ((WithTop.coe_le_coe.mp hx.1).trans (hb hx'))

/-- The finite ordinals converge to each term of the sequence. -/
theorem not_unique : ¬ UniqueSequentialLimitsSpace CofiniteRightRayOmegaOnePlusOne := by
  intro h
  let f (n : ℕ) := point (CofiniteLeftRayOmegaOne.nat n)
  have hf : StrictMono f := fun _ _ h ↦
    WithTop.coe_lt_coe.mpr (CofiniteLeftRayOmegaOne.nat_strictMono h)
  have ht (k : ℕ) : Tendsto f atTop (𝓝 (f k)) := by
    apply tendsto_nhds.mpr
    intro U ho hu
    obtain ⟨_, ⟨a,F,hF,rfl⟩,hx,hs⟩ := isTopologicalBasis.exists_subset_of_mem_open hu ho
    obtain ⟨b,hb⟩ := (hF.preimage hf.injective.injOn).bddAbove
    filter_upwards [eventually_ge_atTop k, eventually_gt_atTop b] with n hn hbn
    exact hs ⟨hx.1.trans (hf.monotone hn), fun hm ↦ hbn.not_ge (hb hm)⟩
  exact zero_ne_one (hf.injective (h.eq_of_tendsto (ht 0) (ht 1)))

end CofiniteRightRayOmegaOnePlusOne

/-- Restrict to the first axis and bound the countable set of first coordinates. -/
theorem FiniteSupportOrdinalPower.not_tight : ¬ CountablyTightSpace Space := by
  intro h
  let R := range ((↑) : OmegaOne → OnePoint OmegaOne)
  have hm : axis ∞ ∈ closure (axis '' R) :=
    image_closure_subset_closure_image continuous_axis ⟨∞, OnePoint.denseRange_coe ∞, rfl⟩
  obtain ⟨C, hs, hc, hz⟩ := h.out _ _ hm
  have hn : (ev 0 '' C) ⊆ R := by
    rintro _ ⟨z,hz,rfl⟩
    obtain ⟨x,hx,rfl⟩ := hs hz
    exact hx
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable
    ((hc.image (ev 0)).preimage OnePoint.coe_injective)
  have hk : IsClosed (OnePoint.some '' Iic b) :=
    ((OmegaOne.isCompact_Iic b).image continuous_coe).isClosed
  have hk' : ev 0 '' C ⊆ OnePoint.some '' Iic b := by
    intro z hz
    obtain ⟨x,rfl⟩ := hn hz
    exact ⟨x,hb hz,rfl⟩
  exact OnePoint.infty_notMem_image_coe (closure_minimal hk' hk
    (image_closure_subset_closure_image (continuous_ev 0) ⟨axis ∞,hz,ev_axis _⟩))

namespace OmegaOnePlusOneDoubledEndpoint

open WithOrigins

/-- Distinct limits would force a sequence of ordinary points approaching the endpoint. -/
theorem unique : UniqueSequentialLimitsSpace OmegaOnePlusOneDoubledEndpoint := by
  constructor
  intro u x y hx hy
  have ht := (continuous_proj.tendsto _).comp hx
  have he := tendsto_nhds_unique ht ((continuous_proj.tendsto _).comp hy)
  obtain ⟨p,i,rfl⟩ := exists_mk x
  obtain ⟨q,j,rfl⟩ := exists_mk y
  rw [proj_mk, proj_mk] at he
  subst q
  by_cases hp : p = ∞
  · subst p
    by_contra hn
    have ho (k : Bool) : range (chart k) ∈
        𝓝 (mk ∞ k : OmegaOnePlusOneDoubledEndpoint) :=
      (isOpenEmbedding_chart k).isOpen_range.mem_nhds (mem_range_self _)
    have hv := (hx.eventually (ho i)).and (hy.eventually (ho j))
    obtain ⟨n,hn'⟩ := eventually_atTop.1 hv
    have hmem (m : ℕ) :
        (proj ∘ u) (m+n) ∈ range (OnePoint.some : OmegaOne → OnePoint OmegaOne) := by
      obtain ⟨hi,hj⟩ := hn' (m+n) (by omega)
      obtain ⟨r,k,hk⟩ := exists_mk (u (m+n))
      rw [← hk] at hi hj
      rw [Function.comp_apply, ← hk, proj_mk]
      cases r with
      | coe z => exact mem_range_self _
      | infty =>
        have hij : i = j := (origin_mem_range_chart_iff.mp hi).symm.trans
          (origin_mem_range_chart_iff.mp hj)
        exact (hn (hij ▸ rfl)).elim
    exact OnePoint.infty_notMem_range_coe (OmegaOnePlusOne.isSeqClosed_range_coe hmem
      (ht.comp (tendsto_add_atTop_nat n)))
  exact mk_eq_mk_of_ne hp i j

end OmegaOnePlusOneDoubledEndpoint

/-- Positive sequences approach zero in the box topology, but a countable
family of them is avoided by one box about zero. -/
theorem BoxRealPower.not_tight : ¬ CountablyTightSpace Space := by
  intro h
  let z : Space := ⟨fun _ ↦ 0⟩
  let A : Set Space := {x | ∀ i, 0 < x.coord i}
  have hz : z ∈ closure A := by
    refine mem_closure_iff.mpr fun U ho hm ↦ ?_
    obtain ⟨_,⟨V,hV,rfl⟩,hv,hs⟩ := basis.exists_subset_of_mem_open hm ho
    have hh (n : ℕ) : ∃ t ∈ V n, 0 < t := by
      obtain ⟨δ,hd,hd'⟩ := Metric.mem_nhds_iff.mp ((hV n).mem_nhds (show (0 : ℝ) ∈ V n from hv n))
      refine ⟨δ/2, hd' ?_, by positivity⟩
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity : 0 < δ / 2)]
      linarith
    choose f hf hf' using hh
    exact ⟨⟨f⟩, hs hf, hf'⟩
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hz
  have hn : C.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, closure_empty] at hm
    exact hm
  obtain ⟨u,rfl⟩ := hc.exists_eq_range hn
  have ho := isOpen_box (U := fun i ↦ Iio ((u i).coord i)) fun _ ↦ isOpen_Iio
  obtain ⟨p,hp,⟨n,rfl⟩⟩ := mem_closure_iff.mp hm _ ho (fun i ↦ hs (mem_range_self i) i)
  exact (lt_irrefl _ (hp n))

end TopologyByExample

end

end _Consolidated_003
