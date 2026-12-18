/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.Refinements
import all TopologyByExample.Theorems.LeafBundle026

/-!
# Closed and open sets in Scott spaces and C-spaces

A set whose membership is constant along specialisations is clopen in the Scott topology
and in any C-space.
This applies to open sets under R₀ and to classes of points with a common specialisation
under subparacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Two specialisations of one point must have a common specialisation. Otherwise the
complements of their closures would cover the space, with neither covering both points. -/
theorem SubparacompactSpace.common_specialization [SubparacompactSpace X] {x a b : X}
    (ha : x ⤳ a) (hb : x ⤳ b) : ∃ z, a ⤳ z ∧ b ⤳ z := by
  by_contra hn
  have hc : ⋃₀ {(closure {a})ᶜ, (closure {b})ᶜ} = (univ : Set X) := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ closure {a}
    · exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_singleton _), fun h ↦
        hn ⟨z, specializes_iff_mem_closure.mpr hz, specializes_iff_mem_closure.mpr h⟩⟩
    · exact mem_sUnion.mpr ⟨_, mem_insert _ _, hz⟩
  obtain ⟨U, hU, hu⟩ := Refinements.closure_in_member (by
    rintro _ (rfl | rfl) <;> exact isClosed_closure.isOpen_compl) hc x
  rcases hU with rfl | rfl
  · exact hu a ha (subset_closure rfl)
  · exact hu b hb (subset_closure rfl)

private theorem ScottTopologySpace.open_of_specializes_iff [ScottTopologySpace X] {S : Set X}
    (h : ∀ x y : X, x ⤳ y → (x ∈ S ↔ y ∈ S)) : IsOpen S := by
  rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦
    (h b a (specLE_iff_specializes.mp hab)).mpr ha, ?_⟩
  intro D ⟨d, hd⟩ _ s hs hS
  exact ⟨d, hd, (h s d (specLE_iff_specializes.mp (hs.1 d hd))).mp hS⟩

private theorem CSpace.open_of_specializes_iff [CSpace X] {S : Set X}
    (h : ∀ x y : X, x ⤳ y → (x ∈ S ↔ y ∈ S)) : IsOpen S := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨y, _, hy⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x (mem_univ x)
  have hxy {z : X} (hz : z ∈ interior (saturation {y})) : z ⤳ y := by
    apply specLE_iff_specializes.mp
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using interior_subset hz
  exact ⟨_, fun z hz ↦ (h z y (hxy hz)).mpr ((h x y (hxy hy)).mp hx), isOpen_interior, hy⟩

section

variable (hop : ∀ {S : Set X}, (∀ x y : X, x ⤳ y → (x ∈ S ↔ y ∈ S)) → IsOpen S)

include hop

private theorem clopen_of_specializes_iff {S : Set X}
    (h : ∀ x y : X, x ⤳ y → (x ∈ S ↔ y ∈ S)) : IsClopen S :=
  ⟨isOpen_compl_iff.mp (hop fun x y hxy ↦ not_congr (h x y hxy)), hop h⟩

private theorem partition_of_r0_of_order_components [R0Space X] : PartitionTopologySpace X := by
  refine ⟨fun S ho ↦ (clopen_of_specializes_iff (S := S) hop ?_).1⟩
  exact fun _ _ h ↦ ⟨h.symm.mem_open ho, h.mem_open ho⟩

private theorem ultraconnected_of_order_components [PreconnectedSpace X]
    [SubparacompactSpace X] : UltraconnectedSpace X := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun a b ↦ ?_
  let S := {x : X | ∃ z, a ⤳ z ∧ x ⤳ z}
  have h : IsClopen S := by
    apply clopen_of_specializes_iff hop
    intro x y hxy
    constructor
    · rintro ⟨p, hap, hxp⟩
      obtain ⟨z, hpz, hyz⟩ := SubparacompactSpace.common_specialization hxp hxy
      exact ⟨z, hap.trans hpz, hyz⟩
    · rintro ⟨p, hap, hyp⟩
      exact ⟨p, hap, hxy.trans hyp⟩
  have he := h.eq_univ ⟨a, a, specializes_refl _, specializes_refl _⟩
  exact show b ∈ S from he.symm ▸ mem_univ b

end

/-- Every open set is closed in an R₀ Scott space. -/
theorem ScottTopologySpace.partition_of_r0 [ScottTopologySpace X] [R0Space X] :
    PartitionTopologySpace X :=
  partition_of_r0_of_order_components ScottTopologySpace.open_of_specializes_iff

/-- Every open set is closed in an R₀ C-space. -/
theorem CSpace.partition_of_r0 [CSpace X] [R0Space X] : PartitionTopologySpace X :=
  partition_of_r0_of_order_components CSpace.open_of_specializes_iff

/-- Common specialisation classes in a subparacompact Scott space are clopen.
Connectedness forces any two points to belong to the same class. -/
theorem ScottTopologySpace.ultraconnected_of_connected_subparacompact [ScottTopologySpace X]
    [PreconnectedSpace X] [SubparacompactSpace X] : UltraconnectedSpace X :=
  ultraconnected_of_order_components ScottTopologySpace.open_of_specializes_iff

/-- Every connected subparacompact C-space is ultraconnected. -/
theorem CSpace.ultraconnected_of_connected_subparacompact [CSpace X]
    [PreconnectedSpace X] [SubparacompactSpace X] : UltraconnectedSpace X :=
  ultraconnected_of_order_components CSpace.open_of_specializes_iff

end TopologyByExample
