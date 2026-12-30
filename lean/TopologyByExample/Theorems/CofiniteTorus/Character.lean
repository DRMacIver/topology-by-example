/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable character and compactness along proper surjections

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {q : X → Y}

/-- For a closed continuous surjection the point downstairs has countable
character exactly when its fibre has countable outer character. -/
theorem character_iff (ho : IsClosedMap q) (hc : Continuous q) (hs : Surjective q) (y : Y) :
    (𝓝 y).IsCountablyGenerated ↔ (𝓝ˢ (q ⁻¹' {y})).IsCountablyGenerated := by
  rw [← ho.comap_nhds_eq hc y]
  constructor
  · intro
    infer_instance
  · intro
    have h : (map q (comap q (𝓝 y))).IsCountablyGenerated := inferInstance
    rwa [map_comap_of_surjective hs] at h

/-- First countability descends under finite-to-one closed continuous surjections. -/
theorem firstCountable_of_finite [FirstCountableTopology X]
    (ho : IsClosedMap q) (hc : Continuous q) (hs : Surjective q)
    (hf : ∀ y, (q ⁻¹' {y}).Finite) : FirstCountableTopology Y := by
  refine ⟨fun y ↦ (character_iff ho hc hs y).mpr ?_⟩
  induction q ⁻¹' {y}, hf y using Set.Finite.induction_on with
  | empty =>
    rw [nhdsSet_empty]
    infer_instance
  | @insert x s _ _ ih =>
    rw [nhdsSet_insert]
    infer_instance

/-- A proper surjection takes a nowhere locally compact space to another one. -/
theorem nowhere_image [NowhereLocallyCompactSpace X] (hq : IsProperMap q) (hs : Surjective q) :
    NowhereLocallyCompactSpace Y := by
  refine ⟨fun K hk ↦ eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  have h : x ∈ interior (q ⁻¹' K) :=
    mem_interior_iff_mem_nhds.mpr ((hq.continuous.tendsto x)
      (mem_interior_iff_mem_nhds.mp hy))
  rwa [NowhereLocallyCompactSpace.out _ (hq.isCompact_preimage hk)] at h

/-- An open continuous map to a nowhere locally compact space has nowhere locally
compact domain. -/
theorem nowhere_source [NowhereLocallyCompactSpace Y] (ho : IsOpenMap q) (hc : Continuous q) :
    NowhereLocallyCompactSpace X := by
  refine ⟨fun K hk ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  have h : q x ∈ interior (q '' K) :=
    interior_maximal (image_mono interior_subset) (ho _ isOpen_interior) (mem_image_of_mem q hx)
  rwa [NowhereLocallyCompactSpace.out _ (hk.image hc)] at h

/-- Countable character along a closed continuous surjection, and first
countability when its fibres are finite. -/
theorem closed_character (ho : IsClosedMap q) (hc : Continuous q) (hs : Surjective q) :
    (∀ y, (𝓝 y).IsCountablyGenerated ↔ (𝓝ˢ (q ⁻¹' {y})).IsCountablyGenerated) ∧
      ((∀ y, (q ⁻¹' {y}).Finite) → FirstCountableTopology X → FirstCountableTopology Y) :=
  ⟨character_iff ho hc hs, fun hf _ ↦ firstCountable_of_finite ho hc hs hf⟩

/-- Nowhere local compactness passes to proper images and to domains of open maps. -/
theorem nowhere_transfer (hc : Continuous q) :
    (IsProperMap q → Surjective q →
      NowhereLocallyCompactSpace X → NowhereLocallyCompactSpace Y) ∧
    (IsOpenMap q → NowhereLocallyCompactSpace Y → NowhereLocallyCompactSpace X) :=
  ⟨fun hq hs _ ↦ nowhere_image hq hs, fun ho _ ↦ nowhere_source ho hc⟩

end TopologyByExample.CofiniteTorus
