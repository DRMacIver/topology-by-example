/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Operators.ConsolidatedPart05`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Operators.CofinitePoint
section _Consolidated_001

/-!
# Adjoining a point with cofinite neighbourhoods

The original space is open, and an open neighbourhood of the extra point
omits only finitely many points. Every subset containing the extra point
is compact. This construction preserves and reflects local compactness,
core compactness and the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A space with one additional point whose open neighbourhoods are cofinite. -/
inductive CofinitePoint (X : Type*)
  | point
  | base (x : X)

namespace CofinitePoint

variable {X : Type*}

instance : Inhabited (CofinitePoint X) := ⟨point⟩

instance [Nonempty X] : Nontrivial (CofinitePoint X) :=
  ⟨point, base (Classical.arbitrary X), by simp⟩

private def code : CofinitePoint X → Option X
  | point => none
  | base x => some x

instance [Countable X] : Countable (CofinitePoint X) :=
  (show Function.Injective (code : CofinitePoint X → Option X) by
    intro x y
    cases x <;> cases y <;> simp [code]).countable

private theorem base_injective : Function.Injective (base : X → CofinitePoint X) :=
  fun _ _ ↦ base.inj

/-- Adding one point preserves and reflects countability. -/
theorem countable_iff : Countable (CofinitePoint X) ↔ Countable X :=
  ⟨fun _ ↦ base_injective.countable, fun _ ↦ inferInstance⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (CofinitePoint X) where
  IsOpen W := IsOpen (base ⁻¹' W) ∧ (point ∈ W → Wᶜ.Finite)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    rw [compl_inter]
    exact (hu.2 h.1).union (hv.2 h.2)
  isOpen_sUnion S h := by
    constructor
    · rw [sUnion_eq_biUnion, preimage_iUnion₂]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rintro ⟨U, hu, hx⟩
      exact ((h U hu).2 hx).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

/-- The original space embeds as an open subspace. -/
theorem openEmbedding : IsOpenEmbedding (base : X → CofinitePoint X) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1)
    base_injective fun U hu ↦ ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ base_injective]
  · simp

/-- The cofinite filter converges to the extra point. -/
theorem cofinite_le : cofinite ≤ 𝓝 (point : CofinitePoint X) := by
  intro N hn
  obtain ⟨U, hun, hu, hx⟩ := mem_nhds_iff.mp hn
  exact (hu.2 hx).subset (compl_subset_compl.mpr hun)

/-- Any set containing the new point is compact. -/
theorem compact_of_mem {K : Set (CofinitePoint X)} (hk : point ∈ K) : IsCompact K := by
  have ht : Tendsto (Subtype.val : K → CofinitePoint X) cofinite (𝓝 point) :=
    Subtype.val_injective.tendsto_cofinite.mono_right cofinite_le
  simpa [insert_eq_of_mem hk] using ht.isCompact_insert_range_of_cofinite

/-- Adjoining the cofinite point always gives a compact space. -/
theorem compactSpace : CompactSpace (CofinitePoint X) :=
  ⟨compact_of_mem (mem_univ _)⟩

/-- The T₁ axiom passes in both directions. -/
theorem t1Space_iff : T1Space (CofinitePoint X) ↔ T1Space X := by
  constructor
  · intro h
    exact openEmbedding.isEmbedding.t1Space
  intro h
  constructor
  intro p
  apply isOpen_compl_iff.mp
  refine ⟨?_, fun _ ↦ by simp⟩
  rw [preimage_compl]
  exact ((subsingleton_singleton.preimage base_injective).isClosed).isOpen_compl

/-- The T₀ axiom passes in both directions. -/
theorem t0Space_iff : T0Space (CofinitePoint X) ↔ T0Space X := by
  constructor
  · intro h
    exact openEmbedding.isEmbedding.t0Space
  intro h
  apply (t0Space_iff_inseparable _).mpr
  intro p q he
  have hr := he.mem_open_iff openEmbedding.isOpen_range
  cases p <;> cases q <;> try rfl
  all_goals simp at hr
  exact congrArg base (openEmbedding.isEmbedding.inseparable_iff.mp he).eq

/-- Local compactness passes in both directions. -/
theorem locallyCompactSpace_iff :
    LocallyCompactSpace (CofinitePoint X) ↔ LocallyCompactSpace X := by
  constructor
  · intro h
    exact openEmbedding.locallyCompactSpace
  intro h
  constructor
  intro p N hn
  obtain ⟨U, hun, hu, hp⟩ := mem_nhds_iff.mp hn
  cases p with
  | point => exact ⟨_, hu.mem_nhds hp, hun, compact_of_mem hp⟩
  | base x =>
    obtain ⟨K, hk, hku, hc⟩ := h.local_compact_nhds x _ (hu.1.mem_nhds hp)
    exact ⟨_, openEmbedding.isOpenMap.image_mem_nhds hk, (image_subset_iff.mpr hku).trans hun,
      hc.image openEmbedding.continuous⟩

/-- Having a compact open basis passes in both directions. -/
theorem prespectralSpace_iff :
    PrespectralSpace (CofinitePoint X) ↔ PrespectralSpace X := by
  constructor
  · intro h
    exact openEmbedding.prespectralSpace
  intro h
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun p U hp hu ↦ ?_
  cases p with
  | point => exact ⟨_, ⟨hu, compact_of_mem hp⟩, hp, subset_rfl⟩
  | base x =>
    obtain ⟨V, ⟨hv, hc⟩, hx, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hp hu.1
    exact ⟨_, ⟨openEmbedding.isOpenMap V hv, hc.image openEmbedding.continuous⟩,
      mem_image_of_mem _ hx, image_subset_iff.mpr hsub⟩

/-- Core compactness passes in both directions. -/
theorem coreCompactSpace_iff :
    CoreCompactSpace (CofinitePoint X) ↔ CoreCompactSpace X := by
  constructor
  · intro h
    exact coreCompactSpace_of_isOpenEmbedding openEmbedding
  intro h
  constructor
  intro U hu p hp
  cases p with
  | point =>
    refine ⟨_, hu, hp, subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
    rw [sUnion_eq_biUnion] at hc
    obtain ⟨I, hi, hf, hcov⟩ := (compact_of_mem hp).elim_finite_subcover_image ho hc
    exact ⟨I, hi, hf, by rwa [sUnion_eq_biUnion]⟩
  | base x =>
    obtain ⟨V, hv, hx, hw⟩ := h.exists_wayBelowOpen _ hu.1 x hp
    exact ⟨_, openEmbedding.isOpenMap V hv, mem_image_of_mem _ hx, WayBelowOpen.mono subset_rfl
      (hw.image openEmbedding.continuous) (image_preimage_subset _ _)⟩

/-- Adjoining the extra point preserves and reflects the Baire property. -/
theorem baireSpace_iff : BaireSpace (CofinitePoint X) ↔ BaireSpace X := by
  constructor
  · intro h
    exact openEmbedding.baireSpace
  intro h
  constructor
  intro f ho hd
  have hbase := h.baire_property (fun n ↦ base ⁻¹' f n) (fun n ↦ (ho n).1)
    (fun n ↦ (hd n).preimage openEmbedding.isOpenMap)
  apply dense_iff_inter_open.mpr
  intro U hu hne
  by_cases hn : (base ⁻¹' U).Nonempty
  · obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp hbase _ hu.1 hn
    exact ⟨base x, hx, mem_iInter.mpr fun n ↦ mem_iInter.mp hx' n⟩
  have he : ∀ p ∈ U, p = point := by
    rintro (_ | x) hp
    · rfl
    · exact (hn ⟨x, hp⟩).elim
  obtain ⟨p, hp⟩ := hne
  refine ⟨p, hp, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨q, hq, hq'⟩ := dense_iff_inter_open.mp (hd n) U hu ⟨p, hp⟩
  rwa [(he p hp).trans (he q hq).symm]

private theorem saturated_image {K : Set X} (hk : IsSaturated K) :
    IsSaturated (base '' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  rintro _ ⟨x, hx, rfl⟩ y hy
  have hr := specLE_iff_forall_isOpen.mp hy _ openEmbedding.isOpen_range ⟨x, rfl⟩
  obtain ⟨z, rfl⟩ := hr
  refine ⟨z, isSaturated_iff_forall_specLE.mp hk x hx z ?_, rfl⟩
  apply specLE_iff_forall_isOpen.mpr
  intro U hu hxu
  exact base_injective.mem_set_image.mp
    (specLE_iff_forall_isOpen.mp hy _ (openEmbedding.isOpenMap U hu) (mem_image_of_mem _ hxu))

/-- Coherence of the extension implies coherence of the original space. -/
theorem reflectCoherentSpace (h : CoherentSpace (CofinitePoint X)) : CoherentSpace X where
  isCompact_inter K L hk hs hl ht := by
    apply openEmbedding.isEmbedding.isCompact_iff.mpr
    rw [image_inter base_injective]
    exact h.isCompact_inter _ _ (hk.image openEmbedding.continuous) (saturated_image hs)
      (hl.image openEmbedding.continuous) (saturated_image ht)

/-- First countability passes to the original space. -/
theorem reflectFirstCountable (h : FirstCountableTopology (CofinitePoint X)) :
    FirstCountableTopology X := openEmbedding.isEmbedding.firstCountableTopology

/-- A first countable T₁ extension has a countable original space. -/
theorem countable_of_firstCountable [T1Space X]
    [FirstCountableTopology (CofinitePoint X)] : Countable X := by
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  have hc := countable_compl_ker (cofinite_le (X := X))
  rw [ker_nhds] at hc
  exact countable_iff.mp ((countable_univ_iff.mp (by
    simpa using hc.union (countable_singleton (point : CofinitePoint X)))))

/-- A countable first countable space has a first countable extension. -/
theorem firstCountable [Countable X] [FirstCountableTopology X] :
    FirstCountableTopology (CofinitePoint X) where
  nhds_generated_countable
    | base x => by
      rw [← openEmbedding.map_nhds_eq]
      infer_instance
    | point => by
      let S := {U : Set (CofinitePoint X) | IsOpen U ∧ point ∈ U}
      have hS : S.Countable := by
        apply (Set.Countable.ofPred_finite.image (compl : Set (CofinitePoint X) → _)).mono
        exact fun U h ↦ ⟨Uᶜ, h.1.2 h.2, compl_compl U⟩
      have hb : (𝓝 (point : CofinitePoint X)).HasBasis (· ∈ S) id := by
        constructor
        intro U
        exact ⟨fun hu ↦ by
          obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
          exact ⟨V, ⟨ho, hx⟩, hv⟩, fun ⟨_, h, hs⟩ ↦ mem_of_superset (h.1.mem_nhds h.2) hs⟩
      exact (HasCountableBasis.mk hb hS).isCountablyGenerated
omit [TopologicalSpace X] in
/-- Finiteness passes in both directions. -/
theorem finite_iff : Finite (CofinitePoint X) ↔ Finite X := by
  constructor
  · intro h
    exact Finite.of_injective base base_injective
  intro h
  apply Finite.of_injective code
  intro x y
  cases x <;> cases y <;> simp [code]

/-- An extension is hyperconnected only if the original space is. -/
theorem reflectHyperconnected (h : PreirreducibleSpace (CofinitePoint X)) :
    PreirreducibleSpace X := openEmbedding.preirreducibleSpace

/-- Every nonempty open set meets the original space if it is infinite. -/
theorem trace_nonempty [Infinite X] {W : Set (CofinitePoint X)} (hw : IsOpen W)
    (hne : W.Nonempty) : (base ⁻¹' W).Nonempty := by
  obtain ⟨p, hp⟩ := hne
  cases p with
  | base x => exact ⟨x, hp⟩
  | point =>
    by_contra hn
    exact (infinite_range_of_injective base_injective)
      ((hw.2 hp).subset (by rintro _ ⟨x, rfl⟩ hx; exact hn ⟨x, hx⟩))

/-- Adding the cofinite point preserves hyperconnectedness for infinite spaces. -/
theorem hyperconnected [Infinite X] [PreirreducibleSpace X] :
    PreirreducibleSpace (CofinitePoint X) := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hn hm
  obtain ⟨x, hx, hy⟩ := nonempty_preirreducible_inter hu.1 hv.1
    (trace_nonempty hu hn) (trace_nonempty hv hm)
  exact ⟨base x, hx, hy⟩

/-- The extension is Hausdorff exactly when the original space is discrete. -/
theorem t2Space_iff : T2Space (CofinitePoint X) ↔ DiscreteTopology X := by
  constructor
  · intro h
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    obtain ⟨U, V, hu, hv, hx, hp, hd⟩ := t2_separation (show base x ≠ point by simp)
    have hs := isOpen_singleton_of_finite_mem_nhds (base x) (hu.mem_nhds hx)
      ((hv.2 hp).subset (disjoint_left.mp hd))
    rw [← image_singleton] at hs
    simpa only [preimage_image_eq _ base_injective] using hs.preimage openEmbedding.continuous
  intro h
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  have ho (x : X) : IsOpen ({base x} : Set (CofinitePoint X)) := by
    simpa using openEmbedding.isOpenMap {x} (isOpen_discrete _)
  constructor
  intro p q he
  cases p with
  | base x => exact ⟨_, _, ho x, isOpen_compl_singleton, rfl, Ne.symm he, disjoint_compl_right⟩
  | point =>
    cases q with
    | point => exact (he rfl).elim
    | base y => exact ⟨_, _, isOpen_compl_singleton, ho y, he, rfl, disjoint_compl_left⟩
end CofinitePoint

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Operators.CofiniteRefinement
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TopologyByExample.Operators.CofiniteSober
section _Consolidated_003

/-!
# Sobriety and coherence of cofinite-point extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- An irreducible closed subset meeting the old space has a dense trace there. -/
theorem soberSpace_iff : SoberSpace (CofinitePoint X) ↔ SoberSpace X := by
  constructor
  · intro h
    exact { toQuasiSober := openEmbedding.quasiSober, toT0Space := t0Space_iff.mp h.toT0Space }
  intro h
  refine { toT0Space := t0Space_iff.mpr h.toT0Space, sober := ?_ }
  intro F hir hc
  by_cases hm : (F ∩ range base).Nonempty
  · obtain ⟨x, hx⟩ := QuasiSober.sober (hir.preimage openEmbedding hm)
      (hc.preimage openEmbedding.continuous)
    refine ⟨base x, le_antisymm (hc.closure_subset_iff.mpr (singleton_subset_iff.mpr hx.mem)) ?_⟩
    rw [← image_singleton, ← closure_image_closure openEmbedding.continuous, hx.def,
      image_preimage_eq_inter_range]
    exact subset_closure_inter_of_isPreirreducible_of_isOpen hir.2 openEmbedding.isOpen_range hm
  have hsub : F ⊆ {point} := by
    rintro (_ | x) hx
    · rfl
    · exact (hm ⟨_, hx, x, rfl⟩).elim
  obtain ⟨x, hx⟩ := hir.nonempty
  exact ⟨point, le_antisymm (hc.closure_subset_iff.mpr
    (singleton_subset_iff.mpr ((show x = point from hsub hx) ▸ hx))) (hsub.trans subset_closure)⟩

/-- If the base is KC, coherence forces its compact subsets to be finite. -/
theorem anticompact_of_coherent [KCSpace X] (h : CoherentSpace (CofinitePoint X)) :
    AnticompactSpace X where
  finite_of_isCompact K hk := by
    have : T1Space X := ⟨fun x ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
    have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
    have hd : IsDiscrete K := by
      apply isDiscrete_iff_forall_subset_exists_isOpen.mpr
      intro S hs
      have hc : IsCompact (K \ S) := by
        apply openEmbedding.isEmbedding.isCompact_iff.mpr
        have he : base '' (K \ S) = base '' K ∩ insert point (base '' (K \ S)) := by
          refine Subset.antisymm (subset_inter (image_mono sdiff_subset) (subset_insert _ _)) ?_
          rintro _ ⟨⟨x, _, rfl⟩, hx⟩
          exact hx.resolve_left (by simp)
        rw [he]
        exact h.isCompact_inter _ _ (hk.image openEmbedding.continuous)
          (SmythPowerdomain.isSaturated_of_t1Space _) (compact_of_mem (mem_insert _ _))
          (SmythPowerdomain.isSaturated_of_t1Space _)
      refine ⟨_, (KCSpace.isClosed_of_isCompact _ hc).isOpen_compl, ?_⟩
      grind
    have := isDiscrete_iff_discreteTopology.mp hd
    have := isCompact_iff_compactSpace.mp hk
    exact finite_coe_iff.mp finite_of_compact_of_discrete

/-- The extension is KC exactly when the original space is discrete. -/
theorem kcSpace_iff : KCSpace (CofinitePoint X) ↔ DiscreteTopology X := by
  constructor
  · intro h
    apply discreteTopology_iff_forall_isOpen.mpr
    intro S
    have hc := h.isClosed_of_isCompact (insert point (base '' Sᶜ)) (compact_of_mem (mem_insert _ _))
    have ho := hc.isOpen_compl.preimage openEmbedding.continuous
    simpa [preimage_compl, preimage_image_eq _ openEmbedding.injective,
      show base ⁻¹' insert point (base '' Sᶜ) = Sᶜ by
        ext x
        simp] using ho
  intro h
  have := t2Space_iff.mpr h
  exact ⟨fun _ hk ↦ hk.isClosed⟩

end TopologyByExample.CofinitePoint

end

end _Consolidated_003

-- Source: TopologyByExample.Operators.DuplicateTransfers
section _Consolidated_004

/-!
# The Alexandroff duplicate and core compactness

Every open neighbourhood of an inner point contains both layers over an open
neighbourhood in the base, with finitely many outer exceptions. This allows
finite subcovers to lift without separation assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

private def block (U F : Set X) : Set (AlexandroffDuplicate X) :=
  (fst ⁻¹' U) \ (outer '' F)

private theorem isOpen_block {U F : Set X} (hu : IsOpen U) (hf : F.Finite) :
    IsOpen (block U F) := by
  apply (isOpen_fst_preimage hu).sdiff
  rw [← biUnion_of_singleton (outer '' F)]
  exact (hf.image outer).isClosed_biUnion
    (by rintro _ ⟨x, _, rfl⟩; exact (isClopen_singleton_outer x).1)

private theorem exists_block {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    {x : X} (hx : inner x ∈ W) :
    ∃ U F : Set X, IsOpen U ∧ x ∈ U ∧ F.Finite ∧ block U F ⊆ W := by
  change GenerateOpen (generators X) W at hw
  induction hw with
  | basic W h =>
    rcases h with (⟨U, hu, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩
    · exact ⟨U, ∅, hu, hx, finite_empty, sdiff_subset⟩
    · exact (inner_ne_outer x y hx).elim
    · exact ⟨univ, {y}, isOpen_univ, trivial, finite_singleton y, fun _ h he ↦
        h.2 ⟨y, rfl, (show _ = outer y from he).symm⟩⟩
  | univ => exact ⟨univ, ∅, isOpen_univ, trivial, finite_empty, subset_univ _⟩
  | inter A B _ _ ha hb =>
    obtain ⟨U, F, hu, hxu, hf, huA⟩ := ha hx.1
    obtain ⟨V, G, hv, hxv, hg, hvB⟩ := hb hx.2
    refine ⟨U ∩ V, F ∪ G, hu.inter hv, ⟨hxu, hxv⟩, hf.union hg, fun p hp ↦ ?_⟩
    exact ⟨huA ⟨hp.1.1, fun h ↦ hp.2 (image_mono subset_union_left h)⟩,
      hvB ⟨hp.1.2, fun h ↦ hp.2 (image_mono subset_union_right h)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨W, hw, hx⟩ := hx
    obtain ⟨U, F, hu, hxu, hf, h⟩ := ih W hw hx
    exact ⟨U, F, hu, hxu, hf, h.trans (subset_sUnion_of_mem hw)⟩

private theorem wayBelow_block {V U F : Set X} (hv : WayBelowOpen V U) :
    WayBelowOpen (block V F) (block U F) := by
  classical
  refine ⟨sdiff_subset_sdiff (preimage_mono hv.1) subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
  let A := {Z : Set X | IsOpen Z ∧ ∃ W ∈ 𝒰, ∃ G : Set X, G.Finite ∧ block Z G ⊆ W}
  have hA : U ⊆ ⋃₀ A := by
    intro x hx
    have hx' : inner x ∈ block U F := ⟨hx, by simp⟩
    obtain ⟨W, hw, hxw⟩ := hc hx'
    obtain ⟨Z, G, hz, hxz, hg, h⟩ := exists_block (ho W hw) hxw
    exact ⟨Z, ⟨hz, W, hw, G, hg, h⟩, hxz⟩
  obtain ⟨I, hi, hfin, hcov⟩ := hv.2 A (fun _ h ↦ h.1) hA
  have hs : ∀ Z ∈ I, ∃ W ∈ 𝒰, ∃ G : Set X, G.Finite ∧ block Z G ⊆ W :=
    fun _ hz ↦ (hi hz).2
  choose! W hw G hg h using hs
  let E := (outer '' (⋃ Z ∈ I, G Z)) ∩ block V F
  have he : E.Finite := ((hfin.biUnion hg).image outer).inter_of_left _
  obtain ⟨J, hj, hjf, hjc⟩ := he.isCompact.elim_finite_subcover_image ho
    (by
      rw [← sUnion_eq_biUnion]
      exact inter_subset_right.trans
        ((sdiff_subset_sdiff (preimage_mono hv.1) subset_rfl).trans hc))
  refine ⟨W '' I ∪ J, union_subset (image_subset_iff.mpr hw) hj, (hfin.image W).union hjf, ?_⟩
  rw [← sUnion_eq_biUnion] at hjc
  rw [sUnion_union]
  intro p hp
  obtain ⟨Z, hz, hpz⟩ := hcov hp.1
  by_cases hpe : p ∈ outer '' G Z
  · exact Or.inr (hjc ⟨image_mono (subset_biUnion_of_mem hz) hpe, hp⟩)
  exact Or.inl ⟨W Z, mem_image_of_mem _ hz, h Z hz ⟨hpz, hpe⟩⟩

/-- Inner points form a copy of the original space. -/
theorem innerEmbedding : IsEmbedding (inner : X → AlexandroffDuplicate X) :=
  IsEmbedding.of_comp continuous_inner continuous_fst IsEmbedding.id

private theorem compact_block {K : Set X} (hk : IsCompact K) (F : Set X) :
    IsCompact (block K F) := by
  classical
  have hh : WayBelowOpen K K := by
    refine ⟨subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
    rw [sUnion_eq_biUnion] at hc
    obtain ⟨I, hi, hf, hcov⟩ := hk.elim_finite_subcover_image ho hc
    exact ⟨I, hi, hf, by rwa [sUnion_eq_biUnion]⟩
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hu hcov ↦ ?_
  rw [← sUnion_range] at hcov
  obtain ⟨J, hj, hfin, hsub⟩ := (wayBelow_block (F := F) hh).2 (U '' univ)
    (by rintro _ ⟨i, _, rfl⟩; exact hu i) (by simpa using hcov)
  obtain ⟨I, _, hi, rfl⟩ := hfin.exists_subset_finite_image_eq hj
  exact ⟨hi.toFinset, by simpa [sUnion_image] using hsub⟩

private theorem compact_preimage {K : Set X} (hk : IsCompact K) : IsCompact (fst ⁻¹' K) := by
  simpa [block] using compact_block hk ∅

private theorem isSaturated_preimage {K : Set X} (hk : IsSaturated K) :
    IsSaturated (fst ⁻¹' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  intro a ha b hab
  apply isSaturated_iff_forall_specLE.mp hk (fst a) ha (fst b)
  exact specLE_iff_forall_isOpen.mpr fun U hu ↦
    specLE_iff_forall_isOpen.mp hab _ (isOpen_fst_preimage hu)

private theorem compact_of_preimage {K : Set X} (hk : IsCompact (fst ⁻¹' K)) : IsCompact K := by
  have hsur : Function.Surjective (fst : AlexandroffDuplicate X → X) :=
    fun x ↦ ⟨inner x, rfl⟩
  simpa [image_preimage_eq _ hsur] using hk.image continuous_fst

/-- Coherence of the duplicate implies coherence of the base. -/
theorem reflectCoherentSpace (h : CoherentSpace (AlexandroffDuplicate X)) : CoherentSpace X where
  isCompact_inter _ _ hk hs hl ht :=
    compact_of_preimage (h.isCompact_inter _ _ (compact_preimage hk) (isSaturated_preimage hs)
      (compact_preimage hl) (isSaturated_preimage ht))

/-- A duplicate is compact exactly when its base is. -/
theorem compactSpace_iff : CompactSpace (AlexandroffDuplicate X) ↔ CompactSpace X := by
  rw [← isCompact_univ_iff, ← isCompact_univ_iff]
  exact ⟨compact_of_preimage (K := univ), compact_preimage (K := univ)⟩

/-- Local compactness passes in both directions. -/
theorem locallyCompactSpace_iff :
    LocallyCompactSpace (AlexandroffDuplicate X) ↔ LocallyCompactSpace X := by
  constructor
  · intro h
    constructor
    intro x N hn
    obtain ⟨K, hk, hs, hc⟩ := h.local_compact_nhds (inner x) (fst ⁻¹' N)
      (continuous_fst.continuousAt.preimage_mem_nhds hn)
    refine ⟨fst '' K, ?_, image_subset_iff.mpr hs, hc.image continuous_fst⟩
    exact Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hk)
      fun z hz ↦ ⟨inner z, hz, rfl⟩
  intro h
  constructor
  intro p N hn
  induction p using induction with
  | outer x =>
    exact ⟨_, (isOpen_singleton_outer x).mem_nhds rfl,
      singleton_subset_iff.mpr (mem_of_mem_nhds hn), isCompact_singleton⟩
  | inner x =>
    obtain ⟨W, hwn, hw, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨U, F, hu, hxu, hf, hsub⟩ := exists_block hw hx
    obtain ⟨K, hk, hku, hc⟩ := h.local_compact_nhds x U (hu.mem_nhds hxu)
    obtain ⟨V, hvk, hv, hxv⟩ := mem_nhds_iff.mp hk
    refine ⟨_, ?_, ?_, compact_block hc F⟩
    · exact Filter.mem_of_superset ((isOpen_block hv hf).mem_nhds (show inner x ∈ block V F from
        ⟨hxv, by simp⟩)) (sdiff_subset_sdiff (preimage_mono hvk) subset_rfl)
    · exact (sdiff_subset_sdiff (preimage_mono hku) subset_rfl).trans (hsub.trans hwn)

private theorem finite_open {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    (hne : W.Nonempty) :
    ∃ A ⊆ W, IsOpen A ∧ A.Nonempty ∧ A.Finite := by
  by_cases h : ∃ x, outer x ∈ W
  · obtain ⟨x, hx⟩ := h
    exact ⟨_, singleton_subset_iff.mpr hx, isOpen_singleton_outer x, singleton_nonempty _,
      finite_singleton _⟩
  obtain ⟨p, hp⟩ := hne
  induction p using induction with
  | outer x => exact (h ⟨x, hp⟩).elim
  | inner x =>
    obtain ⟨U, F, hu, hx, hf, hsub⟩ := exists_block hw hp
    have huf : U ⊆ F := by
      intro z hz
      by_contra hn
      exact h ⟨z, hsub ⟨hz, by simpa using hn⟩⟩
    refine ⟨_, hsub, isOpen_block hu hf, ⟨inner x, hx, by simp⟩, (hf.image inner).subset ?_⟩
    intro y hy
    induction y using induction with
    | inner z => exact ⟨z, huf hy.1, rfl⟩
    | outer z => exact (h ⟨z, hsub hy⟩).elim

/-- Every Alexandroff duplicate is Baire, regardless of separation assumptions. -/
theorem baireSpace : BaireSpace (AlexandroffDuplicate X) where
  baire_property f ho hd := by
    apply dense_iff_inter_open.mpr
    intro W hw hne
    obtain ⟨A, ha, hao, han, haf⟩ := finite_open hw hne
    let S := {B | B ⊆ A ∧ IsOpen B ∧ B.Nonempty}
    have hs : S.Finite := haf.powerset.subset fun _ h ↦ h.1
    obtain ⟨B, ⟨hb, hbo, hbn⟩, hm⟩ := hs.exists_minimal ⟨A, subset_rfl, hao, han⟩
    obtain ⟨x, hx⟩ := hbn
    refine ⟨x, ha (hb hx), mem_iInter.mpr fun n ↦ ?_⟩
    have hn : B ∩ f n ∈ S :=
      ⟨inter_subset_left.trans hb, hbo.inter (ho n), dense_iff_inter_open.mp (hd n) B hbo ⟨x, hx⟩⟩
    exact (hm hn inter_subset_left hx).2
/-- Duplicating the points preserves and reflects core compactness. -/
theorem coreCompactSpace_iff :
    CoreCompactSpace (AlexandroffDuplicate X) ↔ CoreCompactSpace X := by
  constructor
  · intro h
    exact coreCompactSpace_of_retract inner fst continuous_inner continuous_fst (fun _ ↦ rfl)
  intro h
  constructor
  intro W hw p hp
  induction p using induction with
  | outer x =>
    refine ⟨_, isOpen_singleton_outer x, rfl, singleton_subset_iff.mpr hp, fun 𝒰 _ hc ↦ ?_⟩
    obtain ⟨O, ho, hx⟩ := hc hp
    exact ⟨{O}, singleton_subset_iff.mpr ho, finite_singleton _,
      by simpa using hx⟩
  | inner x =>
    obtain ⟨U, F, hu, hx, hf, hsub⟩ := exists_block hw hp
    obtain ⟨V, hv, hxv, hway⟩ := h.exists_wayBelowOpen U hu x hx
    exact ⟨_, isOpen_block hv hf, ⟨hxv, by simp⟩, WayBelowOpen.mono subset_rfl
      (wayBelow_block hway) hsub⟩

/-- The inner copy is closed. -/
theorem closedInnerEmbedding : IsClosedEmbedding (inner : X → AlexandroffDuplicate X) where
  toIsEmbedding := innerEmbedding
  isClosed_range := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_forall_mem_open.mpr
    intro p hp
    induction p using induction with
    | inner x => exact (hp ⟨x, rfl⟩).elim
    | outer x => exact ⟨_, singleton_subset_iff.mpr hp, isOpen_singleton_outer x, rfl⟩

/-- A compact open basis passes in both directions. -/
theorem prespectralSpace_iff :
    PrespectralSpace (AlexandroffDuplicate X) ↔ PrespectralSpace X := by
  constructor
  · intro h
    exact PrespectralSpace.of_isClosedEmbedding inner closedInnerEmbedding
  intro h
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun p W hp hw ↦ ?_
  induction p using induction with
  | outer x =>
    exact ⟨_, ⟨isOpen_singleton_outer x, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hp⟩
  | inner x =>
    obtain ⟨U, F, hu, hx, hf, hsub⟩ := exists_block hw hp
    obtain ⟨V, ⟨hv, hc⟩, hxv, hvu⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hx hu
    exact ⟨_, ⟨isOpen_block hv hf, compact_block hc F⟩, ⟨hxv, by simp⟩,
      (sdiff_subset_sdiff (preimage_mono hvu) subset_rfl).trans hsub⟩

omit [TopologicalSpace X] in
/-- Countability passes in both directions. -/
theorem countable_iff : Countable (AlexandroffDuplicate X) ↔ Countable X :=
  ⟨fun _ ↦ (show Function.Injective (inner : X → AlexandroffDuplicate X) from
    fun _ _ ↦ inner_inj.mp).countable, fun _ ↦ inferInstanceAs (Countable (X × Bool))⟩

/-- T₁ passes in both directions. -/
theorem t1Space_iff : T1Space (AlexandroffDuplicate X) ↔ T1Space X := by
  constructor
  · intro h
    exact innerEmbedding.t1Space
  intro h
  constructor
  intro p
  induction p using induction with
  | outer x => exact (isClopen_singleton_outer x).1
  | inner x =>
    simpa [image_singleton] using closedInnerEmbedding.isClosedMap _ (isClosed_singleton (x := x))

/-- Hausdorffness passes in both directions. -/
theorem t2Space_iff : T2Space (AlexandroffDuplicate X) ↔ T2Space X :=
  ⟨fun _ ↦ innerEmbedding.t2Space, fun _ ↦ inferInstance⟩

/-- First countability of the duplicate implies first countability of the base. -/
theorem reflectFirstCountableTopology (h : FirstCountableTopology (AlexandroffDuplicate X)) :
    FirstCountableTopology X := innerEmbedding.firstCountableTopology

omit [TopologicalSpace X] in
/-- Duplicating a nonempty space gives a nonempty space. -/
theorem nonempty [Nonempty X] : Nonempty (AlexandroffDuplicate X) :=
  ⟨inner (Classical.arbitrary X)⟩

omit [TopologicalSpace X] in
/-- A duplicate of a nonempty space contains two distinct points. -/
theorem nontrivial [Nonempty X] : Nontrivial (AlexandroffDuplicate X) :=
  let x := Classical.arbitrary X
  ⟨inner x, outer x, inner_ne_outer _ _⟩
/-- T₀ passes in both directions. -/
theorem t0Space_iff : T0Space (AlexandroffDuplicate X) ↔ T0Space X := by
  constructor
  · intro h
    exact innerEmbedding.t0Space
  intro h
  apply (t0Space_iff_inseparable _).mpr
  intro p q hpq
  induction p using induction with
  | outer x => exact (show q = outer x from
      (hpq.mem_open_iff (isOpen_singleton_outer x)).mp rfl).symm
  | inner x =>
    induction q using induction with
    | inner y => exact inner_inj.mpr (hpq.map continuous_fst).eq
    | outer y => exact (hpq.mem_open_iff (isOpen_singleton_outer y)).mpr rfl

/-- Weak local compactness passes in both directions. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (AlexandroffDuplicate X) ↔ WeaklyLocallyCompactSpace X := by
  constructor
  · intro h
    constructor
    intro x
    obtain ⟨K, hc, hk⟩ := h.exists_compact_mem_nhds (inner x)
    exact ⟨_, hc.image continuous_fst,
      Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hk)
        fun z hz ↦ ⟨inner z, hz, rfl⟩⟩
  intro h
  constructor
  intro p
  obtain ⟨K, hc, hk⟩ := h.exists_compact_mem_nhds (fst p)
  exact ⟨_, compact_preimage hc, continuous_fst.continuousAt.preimage_mem_nhds hk⟩
end TopologyByExample.AlexandroffDuplicate

end

end _Consolidated_004

-- Source: TopologyByExample.Operators.DuplicateSeparation
section _Consolidated_005

/-!
# Well-filteredness and coherence of Alexandroff duplicates

The inner copy controls filtered intersections of compact saturated sets,
since compact sets contained in the isolated outer layer are finite.
Distinct limits of a sequence in a T₁ space yield a noncompact intersection
of compact saturated sets in its duplicate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

private theorem finite_outer {K : Set (AlexandroffDuplicate X)}
    (hk : IsCompact K) (h : ∀ x, inner x ∉ K) : K.Finite := by
  have hc : K ⊆ ⋃ x, ({outer x} : Set (AlexandroffDuplicate X)) := by
    intro p hp
    induction p using induction with
    | inner x => exact (h x hp).elim
    | outer x => exact mem_iUnion.mpr ⟨x, rfl⟩
  obtain ⟨I, hi⟩ := hk.elim_finite_subcover _ isOpen_singleton_outer hc
  exact (I.finite_toSet.biUnion fun _ _ ↦ finite_singleton _).subset hi

private theorem saturated_inner {K : Set X} (h : IsSaturated K) : IsSaturated (inner '' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  rintro _ ⟨x, hx, rfl⟩ p hp
  induction p using induction with
  | outer y =>
    exact (specLE_iff_forall_isOpen.mp hp _ (isOpen_compl_singleton_outer y)
      (inner_ne_outer x y) rfl).elim
  | inner y =>
    refine ⟨y, isSaturated_iff_forall_specLE.mp h x hx y ?_, rfl⟩
    exact specLE_iff_forall_isOpen.mpr fun U hu ↦
      specLE_iff_forall_isOpen.mp hp _ (isOpen_fst_preimage hu)

private theorem saturated_trace {K : Set (AlexandroffDuplicate X)} (h : IsSaturated K) :
    IsSaturated (inner ⁻¹' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  intro x hx y hy
  refine isSaturated_iff_forall_specLE.mp h (inner x) hx (inner y) ?_
  exact specLE_iff_forall_isOpen.mpr fun U hu ↦
    specLE_iff_forall_isOpen.mp hy _ (hu.preimage continuous_inner)

private theorem refine_away {Y : Type*} {𝒦 : Set (Set Y)} (hn : 𝒦.Nonempty)
    (hd : DirectedOn (· ⊇ ·) 𝒦) {S : Set Y} (hf : S.Finite)
    (hs : ∀ x ∈ S, x ∉ ⋂₀ 𝒦) : ∃ K ∈ 𝒦, ∀ x ∈ S, x ∉ K := by
  induction S, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨K, hk⟩ := hn
    exact ⟨K, hk, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨K, hk, hx⟩ := ih fun z hz ↦ hs z (mem_insert_of_mem _ hz)
    obtain ⟨L, hl, hxl⟩ := not_forall.mp (hs x (mem_insert _ _)) |>.imp
      (fun _ ↦ not_imp.mp)
    obtain ⟨M, hm, hmk, hml⟩ := hd _ hk _ hl
    refine ⟨M, hm, ?_⟩
    rintro _ (rfl | hz) h
    · exact hxl (hml h)
    · exact hx _ hz (hmk h)

/-- Well-filteredness passes in both directions. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (AlexandroffDuplicate X) ↔ WellFilteredSpace X := by
  constructor
  · intro h
    constructor
    intro 𝒦 hn hd hk U hu hsub
    let 𝒜 := image inner '' 𝒦
    have had : DirectedOn (· ⊇ ·) 𝒜 := by
      rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
      obtain ⟨M, hm, hmk, hml⟩ := hd K hK L hL
      exact ⟨_, ⟨M, hm, rfl⟩, image_mono hmk, image_mono hml⟩
    have hap : ∀ A ∈ 𝒜, IsCompact A ∧ IsSaturated A := by
      rintro _ ⟨K, hK, rfl⟩
      exact ⟨(hk K hK).1.image continuous_inner, saturated_inner (hk K hK).2⟩
    have hsu : ⋂₀ 𝒜 ⊆ fst ⁻¹' U := by
      intro p hp
      apply hsub
      intro K hK
      obtain ⟨x, hx, rfl⟩ := hp _ (mem_image_of_mem _ hK)
      exact hx
    obtain ⟨_, ⟨K, hK, rfl⟩, hku⟩ := h.exists_subset_of_sInter_subset 𝒜 (hn.image _) had hap
      _ (isOpen_fst_preimage hu) hsu
    exact ⟨K, hK, fun x hx ↦ hku (mem_image_of_mem _ hx)⟩
  intro h
  constructor
  intro 𝒦 hn hd hk U hu hsub
  let 𝒜 := preimage inner '' 𝒦
  have had : DirectedOn (· ⊇ ·) 𝒜 := by
    rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
    obtain ⟨M, hm, hmk, hml⟩ := hd K hK L hL
    exact ⟨_, ⟨M, hm, rfl⟩, preimage_mono hmk, preimage_mono hml⟩
  have hap : ∀ A ∈ 𝒜, IsCompact A ∧ IsSaturated A := by
    rintro _ ⟨K, hK, rfl⟩
    exact ⟨closedInnerEmbedding.isCompact_preimage (hk K hK).1, saturated_trace (hk K hK).2⟩
  have hsu : ⋂₀ 𝒜 ⊆ inner ⁻¹' U := fun x hx ↦
    hsub fun K hK ↦ hx _ (mem_image_of_mem _ hK)
  obtain ⟨_, ⟨K, hK, rfl⟩, hku⟩ := h.exists_subset_of_sInter_subset 𝒜 (hn.image _) had hap
    _ (hu.preimage continuous_inner) hsu
  have hf := finite_outer ((hk K hK).1.inter_right hu.isClosed_compl) fun x hx ↦ hx.2 (hku hx.1)
  obtain ⟨L, hl, hav⟩ := refine_away hn hd hf fun _ hx hc ↦ hx.2 (hsub hc)
  obtain ⟨M, hm, hmk, hml⟩ := hd K hK L hl
  exact ⟨M, hm, fun x hx ↦ by_contra fun he ↦ hav x ⟨hmk hx, he⟩ (hml hx)⟩

private theorem lifted_limit [T1Space X] {u : ℕ → X} {x y : X} (hx : Tendsto u atTop (𝓝 x))
    (hy : Tendsto u atTop (𝓝 y)) (hne : x ≠ y) :
    Tendsto (outer ∘ u) atTop (𝓝 (inner x)) := by
  intro W hw
  obtain ⟨V, hv, hs⟩ := mem_nhds_inner_iff.mp hw
  have ne : ∀ᶠ n in atTop, u n ≠ x :=
    hy (isOpen_compl_singleton.mem_nhds (show y ∈ ({x} : Set X)ᶜ from hne.symm))
  have hu : ∀ᶠ n in atTop, u n ∈ V := hx hv
  exact (hu.and ne).mono fun n hn ↦ hs (outer (u n)) hn.1 (fun h ↦ hn.2 (outer_inj.mp h))

/-- Coherence of a duplicate over a T₁ space forces unique sequential limits in the base. -/
theorem uniqueSequentialLimitsSpace_of_coherent [T1Space X]
    (h : CoherentSpace (AlexandroffDuplicate X)) : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {u x y} hx hy := by
    by_contra hne
    have h₁ := lifted_limit hx hy hne
    have h₂ := lifted_limit hy hx (Ne.symm hne)
    have : T1Space (AlexandroffDuplicate X) := t1Space_iff.mpr inferInstance
    have hsat (A : Set (AlexandroffDuplicate X)) : IsSaturated A :=
      isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
        have : a = b := by simpa [SpecLE] using hab
        exact this ▸ ha
    let S := range (outer ∘ u)
    have hc := h.isCompact_inter _ _ h₁.isCompact_insert_range (hsat _)
      h₂.isCompact_insert_range (hsat _)
    have he : insert (inner x) S ∩ insert (inner y) S = S := by
      have hxy := mt inner_inj.mp hne
      ext z
      simp only [mem_inter_iff, mem_insert_iff]
      grind
    rw [he] at hc
    have hp (z : X) : inner z ∉ S := by
      rintro ⟨i, hi⟩
      exact outer_ne_inner _ _ hi
    have hf := finite_outer hc hp
    obtain ⟨n, hn⟩ := (h₁.eventually (hf.isClosed.isOpen_compl.eventually_mem (hp x))).exists
    exact hn (mem_range_self n)
end TopologyByExample.AlexandroffDuplicate

end

end _Consolidated_005

-- Source: TopologyByExample.Operators.DuplicateKC
section _Consolidated_006

/-!
# Compact closed sets and sobriety in Alexandroff duplicates

Deleting one outer point before projecting a compact set separates it from
the corresponding missing inner point whenever compact sets are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- Sobriety passes to the closed inner copy. -/
theorem reflectSoberSpace (h : SoberSpace (AlexandroffDuplicate X)) : SoberSpace X :=
  { toQuasiSober := closedInnerEmbedding.quasiSober
    toT0Space := t0Space_iff.mp h.toT0Space }

/-- Compact sets are closed in the duplicate exactly when they are closed in the base. -/
theorem kcSpace_iff : KCSpace (AlexandroffDuplicate X) ↔ KCSpace X := by
  constructor
  · intro h
    refine ⟨fun K hk ↦ ?_⟩
    have hc := h.isClosed_of_isCompact _ (hk.image continuous_inner)
    simpa only [preimage_image_eq _ innerEmbedding.injective] using hc.preimage continuous_inner
  intro h
  refine ⟨fun K hk ↦ isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_)⟩
  intro p
  induction p using induction with
  | outer x =>
    intro hx
    exact ⟨{outer x}, singleton_subset_iff.mpr hx, isOpen_singleton_outer x, rfl⟩
  | inner x =>
    intro hx
    let A := K \ {outer x}
    have hc := h.isClosed_of_isCompact (fst '' A)
      ((hk.diff (isOpen_singleton_outer x)).image continuous_fst)
    refine ⟨(fst ⁻¹' (fst '' A)ᶜ) \ {outer x}, fun y hy hyk ↦
      hy.1 (mem_image_of_mem _ (show y ∈ A from ⟨hyk, hy.2⟩)),
      (isOpen_fst_preimage hc.isOpen_compl).sdiff (isClopen_singleton_outer x).1,
      ?_, inner_ne_outer x x⟩
    rintro ⟨q, hq, he⟩
    induction q using induction with
    | inner y =>
      have : y = x := he
      exact hx (this ▸ hq.1)
    | outer y =>
      have : y = x := he
      exact hq.2 (congrArg outer this)

end TopologyByExample.AlexandroffDuplicate

end

end _Consolidated_006

-- Source: TopologyByExample.Operators.CoreDuplicateTransfers
section _Consolidated_007

/-!
# Core transfer theorems and counterexamples for the Alexandroff duplicate

Establishes preservation, reflection, and anti-transfer results for `AlexandroffDuplicate X`
across separation, connectedness, metrizability, tightness, dispersion, and covering properties,
together with counterexample witnesses for the non-transferring directions.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-! ### Basic open blocks -/

private def block_m007 (U F : Set X) : Set (AlexandroffDuplicate X) :=
  (fst ⁻¹' U) \ (outer '' F)

private theorem isOpen_block_m007 {U F : Set X} (hu : IsOpen U) (hf : F.Finite) :
    IsOpen (block_m007 U F) := by
  apply (isOpen_fst_preimage hu).sdiff
  rw [← biUnion_of_singleton (outer '' F)]
  exact (hf.image outer).isClosed_biUnion
    (by rintro _ ⟨x, _, rfl⟩; exact (isClopen_singleton_outer x).1)

private theorem exists_block_m007 {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    {x : X} (hx : inner x ∈ W) :
    ∃ U F : Set X, IsOpen U ∧ x ∈ U ∧ F.Finite ∧ block_m007 U F ⊆ W := by
  change GenerateOpen (generators X) W at hw
  induction hw with
  | basic W h =>
    rcases h with (⟨U, hu, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩
    · exact ⟨U, ∅, hu, hx, finite_empty, sdiff_subset⟩
    · exact (inner_ne_outer x y hx).elim
    · exact ⟨univ, {y}, isOpen_univ, trivial, finite_singleton y, fun _ h he ↦
        h.2 ⟨y, rfl, (show _ = outer y from he).symm⟩⟩
  | univ => exact ⟨univ, ∅, isOpen_univ, trivial, finite_empty, subset_univ _⟩
  | inter A B _ _ ha hb =>
    obtain ⟨U, F, hu, hxu, hf, huA⟩ := ha hx.1
    obtain ⟨V, G, hv, hxv, hg, hvB⟩ := hb hx.2
    refine ⟨U ∩ V, F ∪ G, hu.inter hv, ⟨hxu, hxv⟩, hf.union hg, fun p hp ↦ ?_⟩
    exact ⟨huA ⟨hp.1.1, fun h ↦ hp.2 (image_mono subset_union_left h)⟩,
      hvB ⟨hp.1.2, fun h ↦ hp.2 (image_mono subset_union_right h)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨W, hw, hx⟩ := hx
    obtain ⟨U, F, hu, hxu, hf, h⟩ := ih W hw hx
    exact ⟨U, F, hu, hxu, hf, h.trans (subset_sUnion_of_mem hw)⟩

private theorem subset_range_inner_of_isPreconnected {C : Set (AlexandroffDuplicate X)}
    (hC : IsPreconnected C) {x : X} (hx : inner x ∈ C) :
    C ⊆ range inner := by
  intro p hp
  induction p using induction with
  | inner y => exact ⟨y, rfl⟩
  | outer y =>
    have hcl : IsClopen ({outer y} : Set (AlexandroffDuplicate X)) := isClopen_singleton_outer y
    have hne : (C ∩ {outer y}).Nonempty := ⟨outer y, hp, rfl⟩
    have hsub : C ⊆ {outer y} := hC.subset_isClopen hcl hne
    exact (inner_ne_outer x y (hsub hx)).elim

/-! ### Metrizability, perfect normality, and σ-locally finite bases (reflection) -/

/-- Metrizability passes from the duplicate to the base space. -/
theorem metrizableSpace_of_duplicate (h : MetrizableSpace (AlexandroffDuplicate X)) :
    MetrizableSpace X :=
  innerEmbedding.metrizableSpace

/-- Complete metrizability passes from the duplicate to the base space. -/
theorem isCompletelyMetrizableSpace_of_duplicate
    (h : IsCompletelyMetrizableSpace (AlexandroffDuplicate X)) :
    IsCompletelyMetrizableSpace X :=
  closedInnerEmbedding.IsCompletelyMetrizableSpace

/-- Perfect normality passes from the duplicate to the base space. -/
theorem perfectlyNormalSpace_of_duplicate
    (h : PerfectlyNormalSpace (AlexandroffDuplicate X)) :
    PerfectlyNormalSpace X := by
  let : NormalSpace (AlexandroffDuplicate X) := h.toNormalSpace
  let : NormalSpace X := closedInnerEmbedding.normalSpace
  refine ⟨fun s hs ↦ ?_⟩
  have hcl : IsClosed (inner '' s) := closedInnerEmbedding.isClosedMap s hs
  have hgd : IsGδ (inner '' s) := h.closed_gdelta hcl
  have hpre : inner ⁻¹' (inner '' s) = s := preimage_image_eq s innerEmbedding.injective
  rw [← hpre]
  exact hgd.preimage continuous_inner

/-- Having a σ-locally finite base passes from the duplicate to the base space. -/
theorem sigmaLocallyFiniteBase_of_duplicate
    (h : SigmaLocallyFiniteBase (AlexandroffDuplicate X)) :
    SigmaLocallyFiniteBase X :=
  sigmaLocallyFiniteBase_of_isInducing innerEmbedding.isInducing

/-! ### Full T₄ and full normality (reflection) -/

/-- Full `T₄` passes from the duplicate to the base space. -/
theorem fullyT4Space_of_duplicate (h : FullyT4Space (AlexandroffDuplicate X)) :
    FullyT4Space X :=
  fullyT4Space_of_isClosedEmbedding closedInnerEmbedding

/-- Full normality passes from the duplicate to the base space. -/
theorem fullyNormalSpace_of_duplicate (h : FullyNormalSpace (AlexandroffDuplicate X)) :
    FullyNormalSpace X :=
  ⟨fullyT4Space_of_duplicate h.1, t1Space_iff.mp h.2⟩

/-! ### Extremal disconnectedness (reflection) -/

/-- Extremal disconnectedness passes from the duplicate to the base space. -/
theorem extremallyDisconnected_of_duplicate
    (h : ExtremallyDisconnected (AlexandroffDuplicate X)) :
    ExtremallyDisconnected X := by
  refine ⟨fun U hU ↦ ?_⟩
  have hW : IsOpen (closure (fst ⁻¹' U : Set (AlexandroffDuplicate X))) :=
    h.open_closure _ (isOpen_fst_preimage hU)
  have heq : inner ⁻¹' closure (fst ⁻¹' U : Set (AlexandroffDuplicate X)) = closure U := by
    ext x
    constructor
    · intro hx
      have h1 : fst (inner x) ∈ fst '' closure (fst ⁻¹' U) := mem_image_of_mem fst hx
      have h2 : fst '' closure (fst ⁻¹' U) ⊆ closure (fst '' (fst ⁻¹' U)) :=
        image_closure_subset_closure_image continuous_fst
      have h3 : closure (fst '' (fst ⁻¹' U)) ⊆ closure U :=
        closure_mono (image_preimage_subset fst U)
      exact h3 (h2 h1)
    · intro hx
      have h1 : inner x ∈ inner '' closure U := mem_image_of_mem inner hx
      have h2 : inner '' closure U ⊆ closure (inner '' U) :=
        image_closure_subset_closure_image continuous_inner
      have h3 : closure (inner '' U) ⊆ closure (fst ⁻¹' U) :=
        closure_mono (by rintro _ ⟨y, hy, rfl⟩; exact hy)
      exact h3 (h2 h1)
  rw [← heq]
  exact hW.preimage continuous_inner

/-! ### Local connectedness properties (reflection) -/

/-- Local connectedness passes from the duplicate to the base space. -/
theorem locallyConnectedSpace_of_duplicate
    (h : LocallyConnectedSpace (AlexandroffDuplicate X)) :
    LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨W, hWnhds, hWconn, hWU⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp h (inner x) (fst ⁻¹' U)
      (continuous_fst.continuousAt.preimage_mem_nhds hU)
  refine ⟨fst '' W, ?_, hWconn.image fst continuous_fst.continuousOn, image_subset_iff.mpr hWU⟩
  exact Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hWnhds)
    fun z hz ↦ ⟨inner z, hz, rfl⟩

/-- Local path connectedness passes from the duplicate to the base space. -/
theorem locallyPathConnectedSpace_of_duplicate
    (h : LocallyPathConnectedSpace (AlexandroffDuplicate X)) :
    LocallyPathConnectedSpace X := by
  refine ⟨fun x ↦ ?_⟩
  rw [Filter.hasBasis_self]
  intro U hU
  obtain ⟨W, hWnhds, hWpc, hWU⟩ :=
    (Filter.hasBasis_self.mp (h.path_connected_basis (inner x))) (fst ⁻¹' U)
      (continuous_fst.continuousAt.preimage_mem_nhds hU)
  refine ⟨fst '' W, ?_, hWpc.image continuous_fst, image_subset_iff.mpr hWU⟩
  exact Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hWnhds)
    fun z hz ↦ ⟨inner z, hz, rfl⟩

/-- Local arc connectedness passes from the duplicate to the base space. -/
theorem locallyInjectivelyPathConnectedSpace_of_duplicate
    (h : LocallyInjectivelyPathConnectedSpace (AlexandroffDuplicate X)) :
    LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  obtain ⟨W, hW, hxW, hWU, hWarc⟩ :=
    h.exists_open (inner x) (fst ⁻¹' U) (isOpen_fst_preimage hU) hxU
  let : InjectivelyPathConnectedSpace W := hWarc
  let : Nonempty W := ⟨⟨inner x, hxW⟩⟩
  have hWpc : IsPreconnected W :=
    (isPathConnected_iff_pathConnectedSpace.mpr
      PathPreconnectedSpace.pathConnectedSpace).isConnected.isPreconnected
  have hsub : W ⊆ range inner := subset_range_inner_of_isPreconnected hWpc hxW
  refine ⟨inner ⁻¹' W, hW.preimage continuous_inner, hxW, fun y hy ↦ hWU hy, ?_⟩
  have hinv_mem : ∀ p : W, fst p.val ∈ inner ⁻¹' W := fun p ↦ by
    obtain ⟨z, hz⟩ := hsub p.property
    have hp : p.val = inner z := hz.symm
    simpa [hp] using p.property
  let e : (inner ⁻¹' W : Set X) ≃ₜ W :=
    { toFun := fun y ↦ ⟨inner y.val, y.property⟩
      invFun := fun p ↦ ⟨fst p.val, hinv_mem p⟩
      left_inv := fun y ↦ by ext; rfl
      right_inv := fun p ↦ by
        ext
        obtain ⟨z, hz⟩ := hsub p.property
        have hp : p.val = inner z := hz.symm
        simp [hp]
      continuous_toFun := (continuous_inner.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_fst.comp continuous_subtypeVal).subtype_mk hinv_mem }
  exact (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr hWarc

/-! ### Countable tightness (iff) -/

/-- Countable tightness passes in both directions for the Alexandroff duplicate. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (AlexandroffDuplicate X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : inner x ∈ closure (inner '' A) :=
      image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hx)
    obtain ⟨C, hCA, hCc, hxC⟩ := h.out (inner '' A) (inner x) hx'
    refine ⟨inner ⁻¹' C, fun y hy ↦ ?_, hCc.preimage innerEmbedding.injective, ?_⟩
    · obtain ⟨z, hzA, hzy⟩ := hCA hy
      exact (inner_inj.mp hzy) ▸ hzA
    · have h1 : fst (inner x) ∈ fst '' closure C := mem_image_of_mem fst hxC
      have h2 : fst '' closure C ⊆ closure (fst '' C) :=
        image_closure_subset_closure_image continuous_fst
      have h3 : fst '' C ⊆ inner ⁻¹' C := by
        rintro _ ⟨p, hpC, rfl⟩
        obtain ⟨z, _, rfl⟩ := hCA hpC
        simpa using hpC
      exact closure_mono h3 (h2 h1)
  · intro h
    classical
    refine ⟨fun S p hp ↦ ?_⟩
    induction p using induction with
    | outer x =>
      have hxS : outer x ∈ S := by
        rw [mem_closure_iff] at hp
        obtain ⟨q, hq1, hq2⟩ := hp {outer x} (isOpen_singleton_outer x) rfl
        exact (mem_singleton_iff.mp hq1) ▸ hq2
      exact ⟨{outer x}, singleton_subset_iff.mpr hxS, countable_singleton _,
        subset_closure (mem_singleton _)⟩
    | inner x =>
      by_cases hxi : x ∈ closure (inner ⁻¹' S)
      · obtain ⟨C, hCS, hCc, hxC⟩ := h.out (inner ⁻¹' S) x hxi
        refine ⟨inner '' C, image_subset_iff.mpr hCS, hCc.image _, ?_⟩
        exact image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hxC)
      · obtain ⟨U₀, hU₀, hxU₀, hU₀disj⟩ :
            ∃ U₀ : Set X, IsOpen U₀ ∧ x ∈ U₀ ∧ Disjoint U₀ (inner ⁻¹' S) := by
          rw [mem_closure_iff] at hxi
          push Not at hxi
          obtain ⟨U₀, hU₀, hxU₀, hempty⟩ := hxi
          exact ⟨U₀, hU₀, hxU₀, disjoint_iff_inter_eq_empty.mpr hempty⟩
        let B : Set X := outer ⁻¹' S
        have hB : ∀ F : Set X, F.Finite → x ∈ closure (B \ F) := by
          intro F hF
          rw [mem_closure_iff]
          intro U hU hxU
          have hblk : IsOpen (block_m007 (U ∩ U₀) F) := isOpen_block_m007 (hU.inter hU₀) hF
          have hmem : inner x ∈ block_m007 (U ∩ U₀) F := ⟨⟨hxU, hxU₀⟩, by simp⟩
          obtain ⟨q, hqblk, hqS⟩ := mem_closure_iff.mp hp _ hblk hmem
          induction q using induction with
          | inner y =>
            exact (Set.disjoint_left.mp hU₀disj hqblk.1.2 hqS).elim
          | outer y =>
            refine ⟨y, hqblk.1.1, hqS, fun hyF ↦ hqblk.2 ⟨y, hyF, rfl⟩⟩
        have hD : ∀ F : Set X, F.Finite → ∃ D ⊆ B \ F, D.Countable ∧ x ∈ closure D :=
          fun F hF ↦ h.out (B \ F) x (hB F hF)
        choose! D hDB hDc hxD using hD
        let step : Set X → Set X := fun A ↦
          A ∪ ⋃ F ∈ {F : Set X | F ⊆ A ∧ F.Finite}, D F
        let seq : ℕ → Set X := fun n ↦ step^[n] ∅
        have hseq_sub : ∀ n, seq n ⊆ B := by
          intro n
          induction n with
          | zero => exact empty_subset B
          | succ n ih =>
            rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
            refine union_subset ih (iUnion₂_subset fun F hF ↦ ?_)
            exact (hDB F hF.2).trans sdiff_subset
        have hseq_cnt : ∀ n, (seq n).Countable := by
          intro n
          induction n with
          | zero => exact countable_empty
          | succ n ih =>
            rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
            refine ih.union ?_
            have hfin_cnt : {F : Set X | F ⊆ seq n ∧ F.Finite}.Countable := by
              have hsub : {F : Set X | F ⊆ seq n ∧ F.Finite} ⊆
                  (fun s : Finset (seq n) ↦ (Subtype.val '' (s : Set (seq n)))) '' univ := by
                intro F ⟨hFA, hFf⟩
                refine ⟨hFf.toFinset.attach.map
                  ⟨fun a ↦ ⟨a.val, hFA (hFf.mem_toFinset.mp a.property)⟩,
                    fun a b hab ↦ Subtype.ext (Subtype.mk.inj hab)⟩,
                  mem_univ _, ?_⟩
                ext y
                simp only [mem_image, Finset.mem_coe, Finset.mem_map, Finset.mem_attach,
                  true_and, Subtype.exists]
                constructor
                · rintro ⟨w, _, ⟨z, hz, hze⟩, rfl⟩
                  have hzw : z = w := Subtype.mk.inj hze
                  exact hzw ▸ hFf.mem_toFinset.mp hz
                · intro hy
                  exact ⟨y, hFA hy, ⟨y, hFf.mem_toFinset.mpr hy, rfl⟩, rfl⟩
              let : Countable (seq n) := ih.to_subtype
              exact (countable_univ.image _).mono hsub
            exact hfin_cnt.biUnion fun F hF ↦ hDc F hF.2
        have hseq_mono : Monotone seq := monotone_nat_of_le_succ fun n ↦ by
          rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
          exact subset_union_left
        let C : Set X := ⋃ n, seq n
        have hCB : C ⊆ B := iUnion_subset hseq_sub
        have hCc : C.Countable := countable_iUnion hseq_cnt
        refine ⟨outer '' C, image_subset_iff.mpr hCB, hCc.image _, ?_⟩
        rw [mem_closure_iff]
        intro W hW hxW
        obtain ⟨U, F, hU, hxU, hF, hblkW⟩ := exists_block_m007 hW hxW
        let F' : Set X := F ∩ C
        have hF'fin : F'.Finite := hF.subset inter_subset_left
        have hF'ex : ∃ n, F' ⊆ seq n := by
          have hmem : ∀ y ∈ F', ∃ n, y ∈ seq n := fun y hy ↦ mem_iUnion.mp hy.2
          choose idx hidx using hmem
          refine ⟨hF'fin.toFinset.sup (fun y ↦ if hy : y ∈ F' then idx y hy else 0),
            fun y hy ↦ hseq_mono ?_ (hidx y hy)⟩
          have hle := Finset.le_sup (f := fun y ↦ if hy : y ∈ F' then idx y hy else 0)
            (hF'fin.mem_toFinset.mpr hy)
          simpa [hy] using hle
        obtain ⟨n, hF'n⟩ := hF'ex
        have hDF'sub : D F' ⊆ C := by
          refine Subset.trans ?_ (subset_iUnion seq (n + 1))
          rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
          exact subset_union_of_subset_right
            (subset_biUnion_of_mem (show F' ∈ {G : Set X | G ⊆ seq n ∧ G.Finite} from
              ⟨hF'n, hF'fin⟩)) _
        obtain ⟨y, hyU, hyD⟩ := mem_closure_iff.mp (hxD F' hF'fin) U hU hxU
        have hyC : y ∈ C := hDF'sub hyD
        have hyNotF : y ∉ F := fun hyF ↦ (hDB F' hF'fin hyD).2 ⟨hyF, hyC⟩
        refine ⟨outer y, hblkW ⟨hyU, fun h ↦ ?_⟩, mem_image_of_mem outer hyC⟩
        obtain ⟨z, hzF, hzy⟩ := h
        exact hyNotF (outer_inj.mp hzy ▸ hzF)

/-! ### Functionally Hausdorff (iff) -/

/-- Functional Hausdorffness passes in both directions for the Alexandroff duplicate. -/
theorem functionallyHausdorffSpace_iff :
    FunctionallyHausdorffSpace (AlexandroffDuplicate X) ↔ FunctionallyHausdorffSpace X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨f, hf0, hf1⟩ := h.exists_continuousMap (inner x) (inner y) (mt inner_inj.mp hxy)
    exact ⟨f.comp ⟨inner, continuous_inner⟩, hf0, hf1⟩
  · intro h
    classical
    refine ⟨fun p q hpq ↦ ?_⟩
    induction p using induction with
    | outer x =>
      let f : AlexandroffDuplicate X → unitInterval :=
        fun r ↦ if r = outer x then 0 else 1
      have hf : Continuous f := by
        refine continuous_iff_isClosed.mpr fun s _ ↦ ?_
        by_cases h0 : (0 : unitInterval) ∈ s <;> by_cases h1 : (1 : unitInterval) ∈ s
        · convert isClosed_univ
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
        · convert (isClopen_singleton_outer x).1
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
        · convert (isClopen_singleton_outer x).2.isClosed_compl
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
        · convert isClosed_empty
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
      exact ⟨⟨f, hf⟩, by simp [f], by simp [f, hpq.symm]⟩
    | inner x =>
      induction q using induction with
      | outer y =>
        let f : AlexandroffDuplicate X → unitInterval :=
          fun r ↦ if r = outer y then 1 else 0
        have hf : Continuous f := by
          refine continuous_iff_isClosed.mpr fun s _ ↦ ?_
          by_cases h0 : (0 : unitInterval) ∈ s <;> by_cases h1 : (1 : unitInterval) ∈ s
          · convert isClosed_univ
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
          · convert (isClopen_singleton_outer y).2.isClosed_compl
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
          · convert (isClopen_singleton_outer y).1
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
          · convert isClosed_empty
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
        exact ⟨⟨f, hf⟩, by simp [f, hpq], by simp [f]⟩
      | inner y =>
        obtain ⟨f, hf0, hf1⟩ := h.exists_continuousMap x y (mt inner_inj.mpr hpq)
        exact ⟨f.comp ⟨fst, continuous_fst⟩, hf0, hf1⟩

/-! ### Countable dispersion set (iff) -/

/-- Having a countable dispersion set passes in both directions for the Alexandroff duplicate. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (AlexandroffDuplicate X) ↔ HasCountableDispersionSet X := by
  constructor
  · intro h
    obtain ⟨S, hSc, hSt⟩ := h.exists_set
    refine ⟨inner ⁻¹' S, hSc.preimage innerEmbedding.injective, ?_⟩
    intro C hC hCconn
    have himg : inner '' C ⊆ Sᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      exact hC hx
    have hsub : (inner '' C).Subsingleton :=
      hSt (inner '' C) himg (hCconn.image inner continuous_inner.continuousOn)
    intro x hx y hy
    exact innerEmbedding.injective (hsub (mem_image_of_mem inner hx) (mem_image_of_mem inner hy))
  · intro h
    obtain ⟨D, hDc, hDt⟩ := h.exists_set
    refine ⟨inner '' D, hDc.image _, ?_⟩
    intro C hC hCconn
    by_cases hne : C.Nonempty
    · obtain ⟨p, hp⟩ := hne
      induction p using induction with
      | outer x =>
        exact subsingleton_singleton.anti
          (hCconn.subset_isClopen (isClopen_singleton_outer x) ⟨outer x, hp, rfl⟩)
      | inner x =>
        have hsub : C ⊆ range inner := subset_range_inner_of_isPreconnected hCconn hp
        have hfsub : fst '' C ⊆ Dᶜ := by
          rintro _ ⟨q, hqC, rfl⟩ hqD
          obtain ⟨z, rfl⟩ := hsub hqC
          exact hC hqC ⟨z, hqD, rfl⟩
        have hfsing : (fst '' C).Subsingleton :=
          hDt (fst '' C) hfsub (hCconn.image fst continuous_fst.continuousOn)
        intro a ha b hb
        obtain ⟨y, rfl⟩ := hsub ha
        obtain ⟨z, rfl⟩ := hsub hb
        exact congrArg inner (hfsing (mem_image_of_mem fst ha) (mem_image_of_mem fst hb))
    · rw [not_nonempty_iff_eq_empty.mp hne]
      exact subsingleton_empty

/-! ### KC square (iff) -/

/-- Having a KC square passes in both directions for the Alexandroff duplicate. -/
theorem kcSquare_iff :
    KCSquare (AlexandroffDuplicate X) ↔ KCSquare X := by
  constructor
  · intro h
    rw [TopologyByExample.kcSquare_iff] at h ⊢
    intro K hK
    have ⟨hcl, ht2⟩ := h (inner '' K) (hK.image continuous_inner)
    refine ⟨?_, ?_⟩
    · simpa only [preimage_image_eq _ innerEmbedding.injective] using hcl.preimage continuous_inner
    · let f : K → (inner '' K : Set (AlexandroffDuplicate X)) :=
        fun x ↦ ⟨inner x.val, mem_image_of_mem inner x.property⟩
      have hf : Continuous f := (continuous_inner.comp continuous_subtypeVal).subtype_mk _
      have hinj : Function.Injective f := fun a b hab ↦
        Subtype.ext (inner_inj.mp (congrArg Subtype.val hab))
      exact T2Space.of_injective_continuous hinj hf
  · intro h
    have hKC : KCSpace (AlexandroffDuplicate X) :=
      kcSpace_iff.mpr (kcSpace_of_kcSquare (X := X))
    rw [TopologyByExample.kcSquare_iff] at h ⊢
    intro K hK
    refine ⟨hKC.isClosed_of_isCompact K hK, ?_⟩
    have hbaseT2 : T2Space (fst '' K : Set X) := (h (fst '' K) (hK.image continuous_fst)).2
    refine ⟨fun a b hab ↦ ?_⟩
    rcases a with ⟨p, hp⟩
    rcases b with ⟨q, hq⟩
    have hpq : p ≠ q := fun heq ↦ hab (Subtype.ext heq)
    induction p using induction with
    | outer x =>
      refine ⟨Subtype.val ⁻¹' {outer x}, Subtype.val ⁻¹' {outer x}ᶜ,
        (isOpen_singleton_outer x).preimage continuous_subtypeVal,
        (isOpen_compl_singleton_outer x).preimage continuous_subtypeVal,
        rfl, hpq.symm, disjoint_compl_right.preimage _⟩
    | inner x =>
      induction q using induction with
      | outer y =>
        refine ⟨Subtype.val ⁻¹' {outer y}ᶜ, Subtype.val ⁻¹' {outer y},
          (isOpen_compl_singleton_outer y).preimage continuous_subtypeVal,
          (isOpen_singleton_outer y).preimage continuous_subtypeVal,
          hpq, rfl, disjoint_compl_left.preimage _⟩
      | inner y =>
        have hxy : (⟨x, ⟨inner x, hp, rfl⟩⟩ : (fst '' K : Set X)) ≠
            ⟨y, ⟨inner y, hq, rfl⟩⟩ := fun heq ↦ hpq (congrArg inner (congrArg Subtype.val heq))
        obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
        let g : K → (fst '' K : Set X) := fun r ↦ ⟨fst r.val, mem_image_of_mem fst r.property⟩
        have hg : Continuous g := (continuous_fst.comp continuous_subtypeVal).subtype_mk _
        exact ⟨g ⁻¹' U, g ⁻¹' V, hU.preimage hg, hV.preimage hg, hxU, hyV, hUV.preimage g⟩

/-! ### Semiregularity (preservation) -/

/-- Semiregularity passes from the base space to its Alexandroff duplicate. -/
theorem semiregularSpace_of_base (h : SemiregularSpace X) :
    SemiregularSpace (AlexandroffDuplicate X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro W hW
    rw [← hW]
    exact isOpen_interior
  · intro p W hp hW
    induction p using induction with
    | outer x =>
      refine ⟨{outer x}, ?_, rfl, singleton_subset_iff.mpr hp⟩
      change interior (closure ({outer x} : Set (AlexandroffDuplicate X))) = {outer x}
      rw [(isClopen_singleton_outer x).1.closure_eq, (isClopen_singleton_outer x).2.interior_eq]
    | inner x =>
      obtain ⟨U, F, hU, hxU, hF, hblk⟩ := exists_block_m007 hW hp
      obtain ⟨V, hVreg, hxV, hVU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxU hU
      have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
      refine ⟨block_m007 V F, ?_, ⟨hxV, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hVU) subset_rfl).trans hblk⟩
      refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_block_m007 hVo hF))
      intro q hq
      induction q using induction with
      | outer y =>
        have hcl : outer y ∈ closure (block_m007 V F) := interior_subset hq
        obtain ⟨r, hr1, hr2⟩ := mem_closure_iff.mp hcl {outer y} (isOpen_singleton_outer y) rfl
        exact (mem_singleton_iff.mp hr1) ▸ hr2
      | inner y =>
        have hO : IsOpen (inner ⁻¹' interior (closure (block_m007 V F))) :=
          isOpen_interior.preimage continuous_inner
        have hOsub : inner ⁻¹' interior (closure (block_m007 V F)) ⊆ closure V := by
          intro z hz
          have hcl : inner z ∈ closure (block_m007 V F) := interior_subset hz
          have h1 : fst (inner z) ∈ fst '' closure (block_m007 V F) := mem_image_of_mem fst hcl
          have h2 : fst '' closure (block_m007 V F) ⊆ closure (fst '' block_m007 V F) :=
            image_closure_subset_closure_image continuous_fst
          have h3 : fst '' block_m007 V F ⊆ V := by
            rintro _ ⟨r, hr, rfl⟩
            exact hr.1
          exact closure_mono h3 (h2 h1)
        have hyV : y ∈ V := by
          rw [← hVreg]
          exact interior_maximal hOsub hO hq
        exact ⟨hyV, by simp⟩

/-! ### Total disconnectedness and total path disconnectedness (iff) -/

/-- Total disconnectedness passes in both directions for the Alexandroff duplicate. -/
theorem totallyDisconnectedSpace_iff :
    TotallyDisconnectedSpace (AlexandroffDuplicate X) ↔ TotallyDisconnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun C _ hC ↦ ?_⟩
    have hsub : (inner '' C).Subsingleton :=
      h.isTotallyDisconnected_univ _ (subset_univ _) (hC.image inner continuous_inner.continuousOn)
    intro x hx y hy
    exact innerEmbedding.injective (hsub (mem_image_of_mem inner hx) (mem_image_of_mem inner hy))
  · intro h
    refine ⟨fun C _ hC ↦ ?_⟩
    by_cases hne : C.Nonempty
    · obtain ⟨p, hp⟩ := hne
      induction p using induction with
      | outer x =>
        exact subsingleton_singleton.anti
          (hC.subset_isClopen (isClopen_singleton_outer x) ⟨outer x, hp, rfl⟩)
      | inner x =>
        have hsub : C ⊆ range inner := subset_range_inner_of_isPreconnected hC hp
        have hfsing : (fst '' C).Subsingleton :=
          h.isTotallyDisconnected_univ _ (subset_univ _) (hC.image fst continuous_fst.continuousOn)
        intro a ha b hb
        obtain ⟨y, rfl⟩ := hsub ha
        obtain ⟨z, rfl⟩ := hsub hb
        exact congrArg inner (hfsing (mem_image_of_mem fst ha) (mem_image_of_mem fst hb))
    · rw [not_nonempty_iff_eq_empty.mp hne]
      exact subsingleton_empty

/-- Total path disconnectedness passes in both directions for the Alexandroff duplicate. -/
theorem totallyPathDisconnectedSpace_iff :
    TotallyPathDisconnectedSpace (AlexandroffDuplicate X) ↔ TotallyPathDisconnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    exact inner_inj.mp (h.eq_of_joined (inner x) (inner y) (hxy.map continuous_inner))
  · intro h
    refine ⟨fun p q hpq ↦ ?_⟩
    obtain ⟨γ⟩ := hpq
    have hC : IsPreconnected (range γ) := by
      simpa [image_univ] using isPreconnected_univ.image γ γ.continuous.continuousOn
    induction p using induction with
    | outer x =>
      have hsub : range γ ⊆ {outer x} :=
        hC.subset_isClopen (isClopen_singleton_outer x) ⟨outer x, ⟨0, γ.source⟩, rfl⟩
      exact (hsub ⟨1, γ.target⟩).symm
    | inner x =>
      have hsub : range γ ⊆ range inner :=
        subset_range_inner_of_isPreconnected hC ⟨0, γ.source⟩
      obtain ⟨y, hy⟩ := hsub ⟨1, γ.target⟩
      have hq : q = inner y := hy.symm
      subst hq
      have hxy : Joined x y := ⟨γ.map continuous_fst⟩
      exact congrArg inner (h.eq_of_joined x y hxy)

/-! ### Ultraconnectedness (anti-transfer) -/

/-- No Alexandroff duplicate of a nonempty space is ultraconnected. -/
theorem not_ultraconnectedSpace [Nonempty X] :
    ¬ UltraconnectedSpace (AlexandroffDuplicate X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨p, hp1, hp2⟩ := h.closure_inter_closure_nonempty (inner x) (outer x)
  have hout : closure ({outer x} : Set (AlexandroffDuplicate X)) = {outer x} :=
    (isClopen_singleton_outer x).1.closure_eq
  rw [hout, mem_singleton_iff] at hp2
  subst hp2
  have hcl : closure ({inner x} : Set (AlexandroffDuplicate X)) ⊆ {outer x}ᶜ :=
    closure_minimal (singleton_subset_iff.mpr (inner_ne_outer x x))
      (isClopen_singleton_outer x).2.isClosed_compl
  exact hcl hp1 rfl

/-! ### Urysohn (`T25Space`) and zero-dimensionality (iff) -/

/-- Being Urysohn (`T25Space`) passes in both directions for the Alexandroff duplicate. -/
theorem t25Space_iff :
    T25Space (AlexandroffDuplicate X) ↔ T25Space X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure (mt inner_inj.mp hxy)
    rw [(𝓝 x).basis_sets.lift'_closure.disjoint_iff (𝓝 y).basis_sets.lift'_closure]
    refine ⟨inner ⁻¹' U, continuous_inner.continuousAt.preimage_mem_nhds hU,
      inner ⁻¹' V, continuous_inner.continuousAt.preimage_mem_nhds hV, ?_⟩
    rw [Set.disjoint_left]
    intro z hzU hzV
    have h1 : inner z ∈ closure U :=
      (closure_mono (image_preimage_subset inner U))
        (image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hzU))
    have h2 : inner z ∈ closure V :=
      (closure_mono (image_preimage_subset inner V))
        (image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hzV))
    exact Set.disjoint_left.mp hUV h1 h2
  · intro h
    refine ⟨fun p q hpq ↦ ?_⟩
    rw [(𝓝 p).basis_sets.lift'_closure.disjoint_iff (𝓝 q).basis_sets.lift'_closure]
    induction p using induction with
    | outer x =>
      refine ⟨{outer x}, (isOpen_singleton_outer x).mem_nhds rfl,
        {outer x}ᶜ, (isOpen_compl_singleton_outer x).mem_nhds hpq.symm, ?_⟩
      simp only [id_eq]
      rw [(isClopen_singleton_outer x).1.closure_eq,
        (isClopen_singleton_outer x).2.isClosed_compl.closure_eq]
      exact disjoint_compl_right
    | inner x =>
      induction q using induction with
      | outer y =>
        refine ⟨{outer y}ᶜ, (isOpen_compl_singleton_outer y).mem_nhds hpq,
          {outer y}, (isOpen_singleton_outer y).mem_nhds rfl, ?_⟩
        simp only [id_eq]
        rw [(isClopen_singleton_outer y).2.isClosed_compl.closure_eq,
          (isClopen_singleton_outer y).1.closure_eq]
        exact disjoint_compl_left
      | inner y =>
        obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure (mt inner_inj.mpr hpq)
        refine ⟨fst ⁻¹' U, continuous_fst.continuousAt.preimage_mem_nhds hU,
          fst ⁻¹' V, continuous_fst.continuousAt.preimage_mem_nhds hV, ?_⟩
        exact (hUV.preimage fst).mono (continuous_fst.closure_preimage_subset U)
          (continuous_fst.closure_preimage_subset V)

/-- Zero-dimensionality passes in both directions for the Alexandroff duplicate. -/
theorem zeroDimensionalSpace_iff :
    ZeroDimensionalSpace (AlexandroffDuplicate X) ↔ ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen,
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  constructor
  · intro h
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hcl ↦ hcl.2) fun x U hxU hU ↦ ?_
    obtain ⟨W, hWcl, hxW, hWU⟩ :=
      h.exists_subset_of_mem_open (show inner x ∈ fst ⁻¹' U from hxU) (isOpen_fst_preimage hU)
    exact ⟨inner ⁻¹' W, hWcl.preimage continuous_inner, hxW, fun y hy ↦ hWU hy⟩
  · intro h
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hcl ↦ hcl.2) fun p W hp hW ↦ ?_
    induction p using induction with
    | outer x =>
      exact ⟨{outer x}, isClopen_singleton_outer x, rfl, singleton_subset_iff.mpr hp⟩
    | inner x =>
      obtain ⟨U, F, hU, hxU, hF, hblk⟩ := exists_block_m007 hW hp
      obtain ⟨V, hVcl, hxV, hVU⟩ := h.exists_subset_of_mem_open hxU hU
      have hopenF : IsOpen (outer '' F) := by
        rw [← biUnion_of_singleton (outer '' F)]
        exact isOpen_biUnion fun _ ⟨y, _, hy⟩ ↦ hy ▸ isOpen_singleton_outer y
      have hcl : IsClopen (block_m007 V F) :=
        ⟨(hVcl.1.preimage continuous_fst).sdiff hopenF, isOpen_block_m007 hVcl.2 hF⟩
      exact ⟨block_m007 V F, hcl, ⟨hxV, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hVU) subset_rfl).trans hblk⟩

/-! ### Counterexamples for non-transferring directions -/

/-- The Alexandroff duplicate of the cofinite topology on `ℕ` is not extremally disconnected. -/
theorem not_extremallyDisconnected_cofiniteNat :
    ¬ ExtremallyDisconnected (AlexandroffDuplicate (CofiniteTopology ℕ)) := by
  intro h
  let E : Set (CofiniteTopology ℕ) := {n | Even (CofiniteTopology.of.symm n)}
  let U : Set (AlexandroffDuplicate (CofiniteTopology ℕ)) := outer '' E
  have hUo : IsOpen U := by
    rw [← biUnion_of_singleton U]
    exact isOpen_biUnion fun _ ⟨n, _, hn⟩ ↦ hn ▸ isOpen_singleton_outer n
  have hcl_open : IsOpen (closure U) := h.open_closure U hUo
  have h0cl : inner (CofiniteTopology.of 0) ∈ closure U := by
    rw [mem_closure_iff]
    intro W hW h0W
    obtain ⟨V, F, hVo, h0V, hF, hblk⟩ := exists_block_m007 hW h0W
    have hVfin : Vᶜ.Finite := (CofiniteTopology.isOpen_iff.mp hVo) ⟨_, h0V⟩
    have hEvInf : E.Infinite :=
      Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ CofiniteTopology.of (2 * k))
        (fun a b hab ↦ by
          have := congrArg CofiniteTopology.of.symm hab
          simp only [Equiv.symm_apply_apply] at this
          omega)
        (fun k ↦ ⟨k, by simp [two_mul]⟩)
    obtain ⟨n, hnE, hnNot⟩ := (hEvInf.sdiff (hVfin.union hF)).nonempty
    have hnV : n ∈ V := by_contra fun hnv ↦ hnNot (Or.inl hnv)
    have hnF : n ∉ F := fun hnf ↦ hnNot (Or.inr hnf)
    exact ⟨outer n, hblk ⟨hnV, fun ⟨m, hmF, hmn⟩ ↦ hnF (outer_inj.mp hmn ▸ hmF)⟩,
      mem_image_of_mem outer hnE⟩
  obtain ⟨V, F, hVo, h0V, hF, hblk⟩ := exists_block_m007 hcl_open h0cl
  have hVfin : Vᶜ.Finite := (CofiniteTopology.isOpen_iff.mp hVo) ⟨_, h0V⟩
  have hOddInf : Eᶜ.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ CofiniteTopology.of (2 * k + 1))
      (fun a b hab ↦ by
        have := congrArg CofiniteTopology.of.symm hab
        simp only [Equiv.symm_apply_apply] at this
        omega)
      (fun k ⟨m, hm⟩ ↦ by
        have : 2 * k + 1 = m + m := by simpa using hm
        omega)
  obtain ⟨n, hnOdd, hnNot⟩ := (hOddInf.sdiff (hVfin.union hF)).nonempty
  have hnV : n ∈ V := by_contra fun hnv ↦ hnNot (Or.inl hnv)
  have hnF : n ∉ F := fun hnf ↦ hnNot (Or.inr hnf)
  have hmem : outer n ∈ closure U :=
    hblk ⟨hnV, fun ⟨m, hmF, hmn⟩ ↦ hnF (outer_inj.mp hmn ▸ hmF)⟩
  obtain ⟨r, hr1, hr2⟩ := mem_closure_iff.mp hmem {outer n} (isOpen_singleton_outer n) rfl
  rw [mem_singleton_iff.mp hr1] at hr2
  obtain ⟨m, hmE, hmn⟩ := hr2
  exact hnOdd (outer_inj.mp hmn ▸ hmE)

/-- The Alexandroff duplicate of the indiscrete real line is not first countable. -/
theorem not_firstCountableTopology_indiscreteReal :
    ¬ FirstCountableTopology (AlexandroffDuplicate (WithTopology ℝ ⊤)) := by
  intro h
  let x₀ : WithTopology ℝ ⊤ := (WithTopology.equiv ℝ ⊤).symm (0 : ℝ)
  let : (𝓝 (inner x₀)).IsCountablyGenerated := h.nhds_generated_countable (inner x₀)
  obtain ⟨b, hb⟩ := Filter.exists_antitone_basis (𝓝 (inner x₀))
  have hF : ∀ n, ∃ F : Set (WithTopology ℝ ⊤), F.Finite ∧ block_m007 univ F ⊆ b n := by
    intro n
    obtain ⟨W, hWb, hWo, h0W⟩ := mem_nhds_iff.mp (hb.mem_iff.mpr ⟨n, Subset.rfl⟩)
    obtain ⟨U, F, hUo, h0U, hF, hblk⟩ := exists_block_m007 hWo h0W
    have hUuniv : U = univ := by
      have hUo' : @IsOpen ℝ ⊤ ((WithTopology.equiv ℝ ⊤).symm ⁻¹' U) :=
        (WithTopology.isOpen_iff (t := ⊤)).mp hUo
      rcases (TopologicalSpace.isOpen_top_iff _).mp hUo' with hE | hU
      · have : (0 : ℝ) ∈ (WithTopology.equiv ℝ ⊤).symm ⁻¹' U := h0U
        rw [hE] at this
        exact this.elim
      · ext z
        simp only [mem_univ, iff_true]
        have : WithTopology.equiv ℝ ⊤ z ∈ (WithTopology.equiv ℝ ⊤).symm ⁻¹' U :=
          hU ▸ mem_univ _
        exact (Equiv.symm_apply_apply (WithTopology.equiv ℝ ⊤) z) ▸ this
    exact ⟨F, hF, hUuniv ▸ hblk.trans hWb⟩
  choose F hFfin hFsub using hF
  have hcnt : (⋃ n, F n).Countable := countable_iUnion fun n ↦ (hFfin n).countable
  have hunc : ¬ (univ : Set (WithTopology ℝ ⊤)).Countable := by
    intro hc
    have hct : Countable (WithTopology ℝ ⊤) := countable_univ_iff.mp hc
    exact Cardinal.not_countable_real
      (countable_univ_iff.mpr (WithTopology.equiv ℝ ⊤).symm.injective.countable)
  obtain ⟨y, _, hy⟩ := Set.not_subset.mp fun hsub ↦ hunc (hcnt.mono hsub)
  have hnhd : ({outer y}ᶜ : Set (AlexandroffDuplicate (WithTopology ℝ ⊤))) ∈ 𝓝 (inner x₀) :=
    (isOpen_compl_singleton_outer y).mem_nhds (inner_ne_outer _ _)
  obtain ⟨n, hn⟩ := hb.mem_iff.mp hnhd
  have hout : outer y ∈ block_m007 univ (F n) :=
    ⟨trivial, fun ⟨z, hzF, hzy⟩ ↦ hy (mem_iUnion.mpr ⟨n, outer_inj.mp hzy ▸ hzF⟩)⟩
  exact hn (hFsub n hout) rfl

private theorem isRegularOpen_block_of_infinite_diff {B F : Set X} (hBo : IsOpen B) (hF : F.Finite)
    (hinf : ∀ y ∉ B, ∀ O : Set X, IsOpen O → y ∈ O → (O \ B).Infinite) :
    interior (closure (block_m007 B F)) = block_m007 B F := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_block_m007 hBo hF))
  intro p hp
  induction p using induction with
  | outer y =>
    obtain ⟨r, hr1, hr2⟩ :=
      mem_closure_iff.mp (interior_subset hp) {outer y} (isOpen_singleton_outer y) rfl
    exact (mem_singleton_iff.mp hr1) ▸ hr2
  | inner y =>
    by_contra hy
    have hyB : y ∉ B := fun hyB ↦ hy ⟨hyB, by simp⟩
    obtain ⟨O, G, hOo, hyO, hG, hblk⟩ := exists_block_m007 isOpen_interior hp
    obtain ⟨z, ⟨hzO, hzB⟩, hzG⟩ := ((hinf y hyB O hOo hyO).sdiff hG).nonempty
    have hcl : outer z ∈ closure (block_m007 B F) :=
      interior_subset (hblk ⟨hzO, fun ⟨w, hwG, hwz⟩ ↦ hzG (outer_inj.mp hwz ▸ hwG)⟩)
    obtain ⟨r, hr1, hr2⟩ := mem_closure_iff.mp hcl {outer z} (isOpen_singleton_outer z) rfl
    rw [mem_singleton_iff.mp hr1] at hr2
    exact hzB hr2.1

/-- The Alexandroff duplicate of the indiscrete irrational extension of `ℝ` is semiregular,
even though the base space is not. -/
theorem semiregularSpace_indiscreteIrrationalExtension :
    SemiregularSpace (AlexandroffDuplicate IndiscreteIrrationalExtension) := by
  let D : Set ℝ := {x : ℝ | Irrational x}
  have hDdense : Dense D := dense_irrational
  have hDcdense : Dense Dᶜ := by
    have : Dᶜ = range (Rat.cast : ℚ → ℝ) := by
      ext x
      simp [D, Irrational]
    rw [this]
    exact Rat.denseRange_cast
  have hinf_dense : ∀ {S : Set ℝ}, Dense S → ∀ {a b : ℝ}, a < b → (S ∩ Ioo a b).Infinite := by
    intro S hS a b hab hfin
    have hopen : IsOpen (Ioo a b \ (S ∩ Ioo a b)) := isOpen_Ioo.sdiff hfin.isClosed
    have hne : (Ioo a b \ (S ∩ Ioo a b)).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      exact (Set.Ioo_infinite hab) (hfin.subset hempty)
    obtain ⟨x, hx1, hx2⟩ := hS.inter_open_nonempty _ hopen hne
    exact hx1.2 ⟨hx2, hx1.1⟩
  have hpre_inf : ∀ {S : Set ℝ}, S.Infinite →
      (IndiscreteExtension.toReal ⁻¹' S : Set IndiscreteIrrationalExtension).Infinite :=
    fun hS ↦ hS.preimage (fun x _ ↦ IndiscreteExtension.toReal.surjective x)
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ by rw [← h]; exact isOpen_interior) ?_⟩
  intro p W hp hW
  induction p using induction with
  | outer x =>
    refine ⟨{outer x}, ?_, rfl, singleton_subset_iff.mpr hp⟩
    change interior (closure ({outer x} :
        Set (AlexandroffDuplicate IndiscreteIrrationalExtension))) = {outer x}
    rw [(isClopen_singleton_outer x).1.closure_eq, (isClopen_singleton_outer x).2.interior_eq]
  | inner x =>
    obtain ⟨U, F, hUo, hxU, hF, hblk⟩ := exists_block_m007 hW hp
    by_cases hxD : IndiscreteExtension.toReal x ∈ D
    · obtain ⟨V, hVnhd, hVU⟩ := IndiscreteExtension.exists_subset_of_mem_nhds (hUo.mem_nhds hxU)
      obtain ⟨a, b, hab_mem, hab_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hVnhd
      let B : Set IndiscreteIrrationalExtension :=
        IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo a b)
      have hBo : IsOpen B := IndiscreteExtension.isOpen_preimage_inter isOpen_Ioo
      have hBsub : B ⊆ U := fun z hz ↦ hVU ⟨hz.1, hab_sub hz.2⟩
      refine ⟨block_m007 B F, isRegularOpen_block_of_infinite_diff hBo hF ?_,
        ⟨⟨hxD, hab_mem⟩, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hBsub) subset_rfl).trans hblk⟩
      intro y hyB O hOo hyO
      by_cases hyIoo : IndiscreteExtension.toReal y ∈ Ioo a b
      · have hyNotD : IndiscreteExtension.toReal y ∉ D := fun h ↦ hyB ⟨h, hyIoo⟩
        have hnhd : O ∈ @nhds IndiscreteIrrationalExtension
            (induced IndiscreteExtension.toReal inferInstance) y := by
          have h1 : O ∈ 𝓝 y := hOo.mem_nhds hyO
          have h2 : 𝓝 y = @nhds IndiscreteIrrationalExtension
              (induced IndiscreteExtension.toReal inferInstance) y ⊓
              @nhds IndiscreteIrrationalExtension
                (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) y :=
            nhds_inf (t₁ := induced IndiscreteExtension.toReal inferInstance)
              (t₂ := generateFrom {IndiscreteExtension.toReal ⁻¹' D})
          have h3 : @nhds IndiscreteIrrationalExtension
              (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) y = ⊤ := by
            rw [nhds_generateFrom]
            refine iInf₂_eq_top.mpr fun s ⟨hys, hs⟩ ↦ ?_
            rw [mem_singleton_iff.mp hs] at hys
            exact (hyNotD hys).elim
          rw [h2, h3, inf_top_eq] at h1
          exact h1
        rw [nhds_induced] at hnhd
        obtain ⟨V', hV'nhd, hV'O⟩ := mem_comap.mp hnhd
        obtain ⟨c, d, hcd_mem, hcd_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV'nhd
        have hcd : c < d := lt_trans hcd_mem.1 hcd_mem.2
        have hsub : IndiscreteExtension.toReal ⁻¹' (Dᶜ ∩ Ioo c d) ⊆ O \ B := by
          intro z ⟨hzDc, hzIoo⟩
          exact ⟨hV'O (hcd_sub hzIoo), fun hzB ↦ hzDc hzB.1⟩
        exact (hpre_inf (hinf_dense hDcdense hcd)).mono hsub
      · obtain ⟨V', hV'nhd, hV'O⟩ :=
          IndiscreteExtension.exists_subset_of_mem_nhds (hOo.mem_nhds hyO)
        obtain ⟨c, d, hcd_mem, hcd_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV'nhd
        have hle : IndiscreteExtension.toReal y ≤ a ∨ b ≤ IndiscreteExtension.toReal y := by
          simp only [mem_Ioo, not_and_or, not_lt] at hyIoo
          exact hyIoo
        rcases hle with hya | hby
        · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo c (IndiscreteExtension.toReal y)) ⊆
              O \ B := by
            intro z ⟨hzD, hzIoo⟩
            exact ⟨hV'O ⟨hzD, hcd_sub ⟨hzIoo.1, lt_trans hzIoo.2 hcd_mem.2⟩⟩,
              fun hzB ↦ not_lt.mpr hya (lt_trans hzB.2.1 hzIoo.2)⟩
          exact (hpre_inf (hinf_dense hDdense hcd_mem.1)).mono hsub
        · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo (IndiscreteExtension.toReal y) d) ⊆
              O \ B := by
            intro z ⟨hzD, hzIoo⟩
            exact ⟨hV'O ⟨hzD, hcd_sub ⟨lt_trans hcd_mem.1 hzIoo.1, hzIoo.2⟩⟩,
              fun hzB ↦ not_lt.mpr hby (lt_trans hzIoo.1 hzB.2.2)⟩
          exact (hpre_inf (hinf_dense hDdense hcd_mem.2)).mono hsub
    · have hnhd : U ∈ @nhds IndiscreteIrrationalExtension
          (induced IndiscreteExtension.toReal inferInstance) x := by
        have h1 : U ∈ 𝓝 x := hUo.mem_nhds hxU
        have h2 : 𝓝 x = @nhds IndiscreteIrrationalExtension
            (induced IndiscreteExtension.toReal inferInstance) x ⊓
            @nhds IndiscreteIrrationalExtension
              (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) x :=
          nhds_inf (t₁ := induced IndiscreteExtension.toReal inferInstance)
            (t₂ := generateFrom {IndiscreteExtension.toReal ⁻¹' D})
        have h3 : @nhds IndiscreteIrrationalExtension
            (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) x = ⊤ := by
          rw [nhds_generateFrom]
          refine iInf₂_eq_top.mpr fun s ⟨hxs, hs⟩ ↦ ?_
          rw [mem_singleton_iff.mp hs] at hxs
          exact (hxD hxs).elim
        rw [h2, h3, inf_top_eq] at h1
        exact h1
      rw [nhds_induced] at hnhd
      obtain ⟨V, hVnhd, hVU⟩ := mem_comap.mp hnhd
      obtain ⟨a, b, hab_mem, hab_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hVnhd
      let B : Set IndiscreteIrrationalExtension := IndiscreteExtension.toReal ⁻¹' Ioo a b
      have hBo : IsOpen B := isOpen_Ioo.preimage IndiscreteExtension.continuous_toReal
      have hBsub : B ⊆ U := fun z hz ↦ hVU (hab_sub hz)
      refine ⟨block_m007 B F, isRegularOpen_block_of_infinite_diff hBo hF ?_,
        ⟨hab_mem, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hBsub) subset_rfl).trans hblk⟩
      intro y hyB O hOo hyO
      obtain ⟨V', hV'nhd, hV'O⟩ :=
        IndiscreteExtension.exists_subset_of_mem_nhds (hOo.mem_nhds hyO)
      obtain ⟨c, d, hcd_mem, hcd_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV'nhd
      have hle : IndiscreteExtension.toReal y ≤ a ∨ b ≤ IndiscreteExtension.toReal y := by
        simp only [B, mem_preimage, mem_Ioo, not_and_or, not_lt] at hyB
        exact hyB
      rcases hle with hya | hby
      · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo c (IndiscreteExtension.toReal y)) ⊆
            O \ B := by
          intro z ⟨hzD, hzIoo⟩
          exact ⟨hV'O ⟨hzD, hcd_sub ⟨hzIoo.1, lt_trans hzIoo.2 hcd_mem.2⟩⟩,
            fun hzB ↦ not_lt.mpr hya (lt_trans hzB.1 hzIoo.2)⟩
        exact (hpre_inf (hinf_dense hDdense hcd_mem.1)).mono hsub
      · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo (IndiscreteExtension.toReal y) d) ⊆
            O \ B := by
          intro z ⟨hzD, hzIoo⟩
          exact ⟨hV'O ⟨hzD, hcd_sub ⟨lt_trans hcd_mem.1 hzIoo.1, hzIoo.2⟩⟩,
            fun hzB ↦ not_lt.mpr hby (lt_trans hzIoo.1 hzB.2)⟩
        exact (hpre_inf (hinf_dense hDdense hcd_mem.2)).mono hsub

end TopologyByExample.AlexandroffDuplicate

end

end _Consolidated_007
