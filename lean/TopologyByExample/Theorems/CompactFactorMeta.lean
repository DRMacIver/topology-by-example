/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.TypeStar

/-!
# Metacompactness and products with compact spaces

Each finite part of a cover of the product covers all the fibres over an open
subset of the base. A point-finite refinement of these open sets lets us use
only finitely many of the original cover members above each point of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Products with a compact second factor preserve metacompactness. -/
theorem metacompactSpace_prod_compact [MetacompactSpace X] [CompactSpace Y] :
    MetacompactSpace (X × Y) := by
  constructor
  intro U ho hu
  let T (s : Finset U) : Set X := (Prod.fst '' (⋃ u ∈ s, u.val)ᶜ)ᶜ
  have hto (s : Finset U) : IsOpen (T s) := by
    have h : IsOpen (⋃ u ∈ s, u.val) :=
      isOpen_iUnion fun u ↦ isOpen_iUnion fun _ ↦ ho u u.property
    exact (isClosedMap_fst_of_compactSpace _ h.isClosed_compl).isOpen_compl
  have ht : ⋃₀ range T = univ := by
    apply eq_univ_of_forall
    intro x
    let f (y : Y) := (x, y)
    have hf : Continuous f := continuous_const.prodMk continuous_id
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun u : U ↦ f ⁻¹' u.val)
      (fun u ↦ (ho u u.property).preimage hf) (by
        intro y _
        obtain ⟨u, h, hy⟩ := mem_sUnion.mp (show f y ∈ ⋃₀ U by rw [hu]; trivial)
        exact mem_iUnion.mpr ⟨⟨u, h⟩, hy⟩)
    refine mem_sUnion.mpr ⟨T s, mem_range_self s, ?_⟩
    rintro ⟨⟨z, y⟩, h, rfl⟩
    obtain ⟨u, hsu, hy⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    exact h (mem_iUnion₂.mpr ⟨u, hsu, hy⟩)
  obtain ⟨V, hvo, hv, hvf, href⟩ := MetacompactSpace.pointFinite_refinement (range T)
    (forall_mem_range.mpr hto) ht
  have hparts (v : V) : ∃ s, v.val ⊆ T s := by
    obtain ⟨_, ⟨s, rfl⟩, h⟩ := href v v.property
    exact ⟨s, h⟩
  choose F hF using hparts
  let P (v : V) (u : U) := Prod.fst ⁻¹' v.val ∩ u.val
  let W := ⋃ v : V, P v '' (F v : Set U)
  refine ⟨W, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · intro w hw
    obtain ⟨v, u, _, rfl⟩ := mem_iUnion.mp hw
    exact ((hvo v v.property).preimage continuous_fst).inter (ho u u.property)
  · rintro ⟨x, y⟩
    obtain ⟨a, ha, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [hv]; trivial)
    let v : V := ⟨a, ha⟩
    have hm : (x, y) ∈ ⋃ u ∈ F v, u.val := by
      by_contra hn
      exact hF v hx ⟨(x, y), hn, rfl⟩
    obtain ⟨u, hsu, hy⟩ := mem_iUnion₂.mp hm
    exact mem_sUnion.mpr ⟨P v u, mem_iUnion.mpr ⟨v, u, hsu, rfl⟩, hx, hy⟩
  · intro z
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hvf z.1).biUnion fun v _ ↦ (F v).finite_toSet.image (P v)).subset
    rintro _ ⟨⟨w, hw⟩, hz, rfl⟩
    obtain ⟨v, u, hsu, rfl⟩ := mem_iUnion.mp hw
    exact mem_iUnion₂.mpr ⟨v, hz.1, u, hsu, rfl⟩
  · intro w hw
    obtain ⟨v, u, _, rfl⟩ := mem_iUnion.mp hw
    exact ⟨u, u.property, inter_subset_right⟩

/-- Products with a compact first factor preserve metacompactness. -/
theorem metacompactSpace_compact_prod [CompactSpace X] [MetacompactSpace Y] :
    MetacompactSpace (X × Y) :=
  (Homeomorph.metacompactSpace_iff (Homeomorph.prodComm Y X)).mp metacompactSpace_prod_compact

end TopologyByExample
