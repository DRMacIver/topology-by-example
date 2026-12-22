/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TowerHomotopy
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Spaces.CircleTower
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LeafBundle002
import Mathlib.Topology.Compactness.NhdsKer

/-!
# Local structure of the two-sided circle tower

Open sets on individual circles give a basis after saturation. Each such
saturation retracts onto the original open set by iterated squaring, and
the retraction is a homotopy equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CircleTower

private def translate (i : ℤ) : Space ≃ₜ Space := move i (fun _ ↦ 1) fun _ ↦ by simp

private theorem translate_zero (i : ℤ) (x : Circle) :
    translate i (level 0 x) = level i x := by
  change Space.mk (0 + i) (1 * x) = _
  rw [zero_add, one_mul]
  rfl

private def sat (i : ℤ) (U : Set Circle) : Set Space := nhdsKer (level i '' U)

private theorem translated_open (i : ℤ) {U : Set Circle} (ho : IsOpen U) :
    IsOpen (translate i '' (Subtype.val '' (retract 0 ⁻¹' U))) :=
  (translate i).isOpenMap _ ((open_stage 0).isOpenMap_subtypeVal _
    (ho.preimage (retract 0).continuous))

private theorem sat_eq (i : ℤ) {U : Set Circle} (ho : IsOpen U) :
    sat i U = translate i '' (Subtype.val '' (retract 0 ⁻¹' U)) := by
  apply Subset.antisymm
  · apply nhdsKer_minimal
    · rintro _ ⟨x, hx, rfl⟩
      refine ⟨level 0 x, ⟨top 0 x, ?_, rfl⟩, translate_zero i x⟩
      change push 0 ⟨↑(0 : ℕ), x⟩ ∈ U
      rwa [push_top]
    · exact translated_open i ho
  · rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
    apply mem_nhdsKer_iff_specializes.mpr
    refine ⟨_, ?_, (specializes_push 0 z).map (translate i).continuous⟩
    rw [Nat.cast_zero, translate_zero]
    exact mem_image_of_mem _ hz

private theorem sat_open (i : ℤ) {U : Set Circle} (ho : IsOpen U) :
    IsOpen (sat i U) := by
  rw [sat_eq i ho]
  exact translated_open i ho

private theorem sat_nhds (i : ℤ) {x : Circle} {U : Set Circle} (h : U ∈ 𝓝 x) :
    sat i U ∈ 𝓝 (level i x) := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
  exact mem_nhds_iff.mpr ⟨sat i V, nhdsKer_mono (image_mono hv), sat_open i ho,
    subset_nhdsKer (mem_image_of_mem _ hx)⟩

private theorem sat_sub {i : ℤ} {V : Set Circle} {U : Set Space}
    (h : V ⊆ level i ⁻¹' U) (ho : IsOpen U) : sat i V ⊆ U :=
  nhdsKer_minimal (image_subset_iff.mpr h) ho

/-- Saturate a countable basis on each circle. -/
theorem secondCountable : SecondCountableTopology Space := by
  let B := ⋃ i : ℤ, sat i '' countableBasis Circle
  have hc : B.Countable := countable_iUnion fun _ ↦ (countable_countableBasis _).image _
  refine IsTopologicalBasis.secondCountableTopology ?_ hc
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro U hu
    obtain ⟨i, V, hv, rfl⟩ := mem_iUnion.mp hu
    exact sat_open i ((isBasis_countableBasis _).isOpen hv)
  rintro ⟨i, x⟩ U hx ho
  obtain ⟨V, hv, hm, hs⟩ := (isBasis_countableBasis Circle).exists_subset_of_mem_open
    (show x ∈ level i ⁻¹' U from hx) (ho.preimage (level i).continuous)
  exact ⟨sat i V, mem_iUnion.mpr ⟨i, mem_image_of_mem _ hv⟩,
    subset_nhdsKer (mem_image_of_mem (level i) hm), sat_sub hs ho⟩

/-- Compact neighbourhoods on a circle have compact saturations. -/
theorem locallyCompact : LocallyCompactSpace Space := by
  constructor
  rintro ⟨i, x⟩ W hw
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds
    ((ho.preimage (level i).continuous).mem_nhds (show x ∈ level i ⁻¹' U from hx))
  exact ⟨sat i K, sat_nhds i hk, (sat_sub hs ho).trans hu,
    (hc.image (level i).continuous).nhdsKer⟩

private theorem pullback_contractible {V : Set Circle} (hc : ContractibleSpace V) :
    ContractibleSpace (retract 0 ⁻¹' V) := by
  let P := retract 0 ⁻¹' V
  let r : C(P, V) := ⟨fun z ↦ ⟨retract 0 z.val, z.property⟩,
    ((retract 0).continuous.comp continuous_subtypeVal).subtype_mk _⟩
  have hm (x : V) : top 0 x.val ∈ P := by
    change push 0 ⟨↑(0 : ℕ), x.val⟩ ∈ V
    rw [push_top]
    exact x.property
  let t : C(V, P) := ⟨fun x ↦ ⟨top 0 x.val, hm x⟩,
    ((top 0).continuous.comp continuous_subtypeVal).subtype_mk _⟩
  have e : ContinuousMap.HomotopyEquiv P V := by
    refine ⟨r, t, ?_, ?_⟩
    · apply ContinuousMap.Homotopic.symm
      apply SpecializationContractions.homotopic_of_specializes
      exact fun z ↦ (subtype_specializes_iff _ _).mpr
        ((subtype_specializes_iff _ _).mpr (specializes_push 0 z.val))
    · rw [show r.comp t = ContinuousMap.id V from
        ContinuousMap.ext fun x ↦ Subtype.ext (push_top 0 x.val)]
  exact e.contractibleSpace_iff.mpr hc

/-- The saturations of contractible open arcs give contractible open neighbourhoods. -/
theorem localContractible : LocalHomotopy.LocalContractible Space := by
  rintro ⟨i, x⟩ W hw
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨V, hv, hvo, hs, hc⟩ := SatV3.circle_localContractible x _
    ((ho.preimage (level i).continuous).mem_nhds (show x ∈ level i ⁻¹' U from hx))
  refine ⟨sat i V, sat_nhds i hv, sat_open i hvo, (sat_sub hs ho).trans hu, ?_⟩
  rw [sat_eq i hvo]
  exact ((translate i).isEmbedding.homeomorphImage _).contractibleSpace_iff.mp
    ((IsEmbedding.subtypeVal.homeomorphImage _).contractibleSpace_iff.mp
      (pullback_contractible hc))

end TopologyByExample.CircleTower
