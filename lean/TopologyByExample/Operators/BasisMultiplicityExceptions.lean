/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BasisMultiplicityCompactPoint
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.LindelofExtension
import Mathlib.Tactic.TypeStar

/-!
# Point-finite bases in extensions with small exceptions

When the old space is T₀ with a point-finite basis, every point
has finite closure. In both extensions each such closure can be
deleted, so the least open neighbourhood at the new point is a singleton
whenever it exists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CofinitePoint

/-- The exceptional point of the cofinite extension is isolated precisely
when the old space is finite. -/
theorem open_point_iff : IsOpen ({point} : Set (CofinitePoint X)) ↔ Finite X := by
  constructor
  · intro h
    have hf := (h.2 (mem_singleton _)).union (finite_singleton point)
    rw [compl_union_self] at hf
    exact finite_iff.mp (finite_univ_iff.mp hf)
  intro h
  have := finite_iff.mpr h
  have he : base ⁻¹' ({point} : Set (CofinitePoint X)) = ∅ := by
    ext x
    exact iff_of_false (fun h ↦ nomatch h) id
  refine ⟨?_, fun _ ↦ toFinite _⟩
  rw [he]
  exact isOpen_empty

/-- Over a T₀ space the cofinite-point extension admits a point-finite
basis only when the space is finite. -/
theorem finite_of_pointFinite [T0Space X] (h : HasPointFiniteBase (CofinitePoint X)) :
    Finite X := by
  have := h.alexandrov
  have hb := BasisMultiplicity.pointFinite.mpr
    ((BasisMultiplicity.pointFinite.mp h).of_isInducing openEmbedding.isInducing)
  have he : (range (base : X → CofinitePoint X))ᶜ = {point} := by
    ext y
    cases y with
    | point => exact iff_of_true (fun ⟨_, h⟩ ↦ nomatch h) rfl
    | base x => exact iff_of_false (fun hn ↦ hn (mem_range_self x)) (fun h ↦ nomatch h)
  apply open_point_iff.mp
  refine HasPointFiniteBase.isolated_of_omitting he fun x ↦
    ⟨(base '' closure {x})ᶜ, ⟨?_, ?_⟩, (fun ⟨_, _, h⟩ ↦ nomatch h), ?_⟩
  · rw [preimage_compl, base_injective.preimage_image]
    exact isClosed_closure.isOpen_compl
  · rw [compl_compl]
    exact fun _ ↦ (hb.finite_closure x).image _
  · exact fun hn ↦ hn (mem_image_of_mem _ (subset_closure (mem_singleton _)))

end CofinitePoint

namespace LindelofExtension

/-- The one-point Lindelöf extension can retain a point-finite basis over
a T₀ space only if that space is countable. -/
theorem countable_of_pointFinite [T0Space X] (h : HasPointFiniteBase (LindelofExtension X)) :
    Countable X := by
  have := h.alexandrov
  have hb := BasisMultiplicity.pointFinite.mpr
    ((BasisMultiplicity.pointFinite.mp h).of_isInducing isOpenEmbedding_point.isInducing)
  have he : (range (point : X → LindelofExtension X))ᶜ = {top} := by
    rw [range_point, compl_compl]
  apply open_top_iff.mp
  refine HasPointFiniteBase.isolated_of_omitting he fun x ↦
    ⟨(point '' closure {x})ᶜ, ⟨?_, ?_⟩, (fun ⟨_, _, h⟩ ↦ nomatch h), ?_⟩
  · rw [preimage_compl, point_injective.preimage_image]
    exact isClosed_closure.isOpen_compl
  · rw [compl_compl]
    exact fun _ ↦ ((hb.finite_closure x).image _).countable
  · exact fun hn ↦ hn (mem_image_of_mem _ (subset_closure (mem_singleton _)))

/-- Countability of the old space lets us add a singleton to the basis. -/
theorem pointFinite [Countable X] (h : HasPointFiniteBase X) :
    HasPointFiniteBase (LindelofExtension X) := by
  apply h.extend_isolated isOpenEmbedding_point
  intro p hp
  rw [range_point, notMem_compl_iff] at hp
  rw [show p = top from hp]
  exact open_top_iff.mpr inferInstance

/-- Countability of the old space ensures the added point is first countable. -/
theorem firstCountable [Countable X] [FirstCountableTopology X] :
    FirstCountableTopology (LindelofExtension X) where
  nhds_generated_countable
    | point x => by
      rw [← isOpenEmbedding_point.map_nhds_eq]
      infer_instance
    | top => by
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (open_top_iff.mpr inferInstance)]
      infer_instance

/-- First countability is inherited from the extension. -/
theorem reflectFirstCountable [FirstCountableTopology (LindelofExtension X)] :
    FirstCountableTopology X :=
  isOpenEmbedding_point.isEmbedding.firstCountableTopology

end LindelofExtension

end TopologyByExample
