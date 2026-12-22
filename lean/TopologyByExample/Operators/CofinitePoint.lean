/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.TinyBundle026
public import TopologyByExample.Theorems.TinyBundle048
import Mathlib.Tactic.TypeStar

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

/-- The inclusion of the original space into its cofinite-point extension is injective. -/
theorem base_injective : Function.Injective (base : X → CofinitePoint X) :=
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
