/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.ParticularPointTopologies

/-!
# Metacompactness in spaces with a point in every nonempty open set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- A metacompact space with a point in every nonempty open set is compact. -/
theorem compactSpace_of_metacompact_of_dense_point {X : Type*} [TopologicalSpace X]
    [MetacompactSpace X] (p : X)
    (hp : ∀ U : Set X, IsOpen U → U.Nonempty → p ∈ U) : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement (range U)
    (forall_mem_range.2 hUo) (by rw [sUnion_range]; exact univ_subset_iff.1 hU)
  have hvu : ∀ v : V, ∃ i, (v : Set X) ⊆ U i := by
    intro v
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hVU v v.property
    exact ⟨i, hi⟩
  choose f hf using hvu
  refine ⟨(hVf p).toFinset.image f, fun x _ ↦ ?_⟩
  have hx : x ∈ ⋃₀ V := by rw [hV]; trivial
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 hx
  have hpv : p ∈ v := hp v (hVo v hv) ⟨x, hxv⟩
  exact mem_iUnion₂.2 ⟨f ⟨v, hv⟩,
    Finset.mem_image_of_mem f (by simpa using hpv), hf ⟨v, hv⟩ hxv⟩

/-- A metacompact closed extension is compact. -/
theorem ClosedExtension.compactSpace_of_metacompact {X : Type*} [TopologicalSpace X]
    [MetacompactSpace (ClosedExtension X)] : CompactSpace (ClosedExtension X) :=
  compactSpace_of_metacompact_of_dense_point point
    (fun _ ho hn ↦ point_mem_of_isOpen ho hn)

/-- Infinite particular point spaces are not metacompact. -/
theorem ClosedExtension.not_metacompact_of_infinite {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] [Infinite X] : ¬ MetacompactSpace (ClosedExtension X) := by
  intro h
  let : CompactSpace (ClosedExtension X) := compactSpace_of_metacompact
  let : Finite X := compactSpace_iff_finite.mp inferInstance
  exact _root_.not_finite X


/-- The countable-cover version of the common-point compactness argument. -/
theorem countablyCompactSpace_of_countablyMetacompact_of_dense_point
    {X : Type*} [TopologicalSpace X] [CountablyMetacompactSpace X] (p : X)
    (hp : ∀ U : Set X, IsOpen U → U.Nonempty → p ∈ U) : CountablyCompactSpace X := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range U) (countable_range U) (forall_mem_range.2 hUo)
    (by rw [sUnion_range]; exact univ_subset_iff.1 hU)
  have hvu : ∀ v : V, ∃ i, (v : Set X) ⊆ U i := by
    intro v
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hVU v v.property
    exact ⟨i, hi⟩
  choose f hf using hvu
  refine ⟨f '' {v : V | p ∈ (v : Set X)}, (hVf p).image f, fun x _ ↦ ?_⟩
  have hx : x ∈ ⋃₀ V := by rw [hV]; trivial
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 hx
  have hpv : p ∈ v := hp v (hVo v hv) ⟨x, hxv⟩
  exact mem_iUnion₂.2 ⟨f ⟨v, hv⟩, mem_image_of_mem f hpv, hf ⟨v, hv⟩ hxv⟩

/-- Infinite particular point spaces are not countably metacompact. -/
theorem ClosedExtension.not_countablyMetacompact_of_infinite
    {X : Type*} [TopologicalSpace X] [DiscreteTopology X] [Infinite X] :
    ¬ CountablyMetacompactSpace (ClosedExtension X) := by
  intro h
  let : CountablyCompactSpace (ClosedExtension X) :=
    countablyCompactSpace_of_countablyMetacompact_of_dense_point point
      (fun _ ho hn ↦ point_mem_of_isOpen ho hn)
  exact not_limitPointCompact_of_discreteTopology (X := X)
    (limitPointCompact_of_countablyCompactSpace (X := ClosedExtension X))

end TopologyByExample
