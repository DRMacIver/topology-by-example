/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Constructions
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Hereditary Lindelöfness of countable products

For each finite set of coordinates, combine all cylinders on those
coordinates inside a given open set. A countable subfamily gives exactly
the same union over any family of open sets. Only countably many finite
sets of coordinates need be considered.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

variable {I : Type*} {X : I → Type*} [∀ i, TopologicalSpace (X i)]

private def projection (J : Finset I) (x : ∀ i, X i) : ∀ j : J, X j := fun j ↦ x j

private def trace (J : Finset I) (U : Set (∀ i, X i)) : Set (∀ j : J, X j) :=
  ⋃₀ {V | IsOpen V ∧ projection J ⁻¹' V ⊆ U}

private theorem isOpen_trace (J : Finset I) (U : Set (∀ i, X i)) : IsOpen (trace J U) :=
  isOpen_sUnion fun _ hv ↦ hv.1

private theorem mem_of_mem_trace {x : ∀ i, X i} {J : Finset I} {U : Set (∀ i, X i)}
    (h : projection J x ∈ trace J U) : x ∈ U := by
  obtain ⟨_, ⟨-, hs⟩, hx⟩ := mem_sUnion.mp h
  exact hs hx

private theorem mem_trace {x : ∀ i, X i} {U : Set (∀ i, X i)} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ J : Finset I, projection J x ∈ trace J U := by
  obtain ⟨J, u, hu, hs⟩ := isOpen_pi_iff.mp ho _ hx
  let V := ⋂ j : J, (fun y : ∀ j : J, X j ↦ y j) ⁻¹' u j
  have hv : IsOpen V := isOpen_iInter_of_finite fun j ↦
    (hu j j.property).1.preimage (continuous_apply (A := fun i : J ↦ X i) j)
  have hsub : projection J ⁻¹' V ⊆ U :=
    fun _ hy ↦ hs fun i hi ↦ mem_iInter.mp hy ⟨i, hi⟩
  exact ⟨J, mem_sUnion.mpr ⟨V, ⟨hv, hsub⟩, mem_iInter.mpr fun j ↦ (hu j j.property).2⟩⟩

/-- A countable product is hereditarily Lindelöf as soon as all its finite
subproducts are hereditarily Lindelöf. -/
theorem hereditarilyLindelof_pi [Countable I]
    (h : ∀ J : Finset I, HereditarilyLindelofSpace (∀ j : J, X j)) :
    HereditarilyLindelofSpace (∀ i, X i) := by
  refine ⟨fun A _ ↦ isLindelof_iff_countable_subcover.mpr ?_⟩
  intro K U ho hc
  have aux (J : Finset I) := by
    have := h J
    exact eq_open_union_countable (fun i ↦ trace J (U i)) (fun _ ↦ isOpen_trace _ _)
  choose F hf he using aux
  refine ⟨_, countable_iUnion hf, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨J, hj⟩ := mem_trace (ho i) hi
  have ht : projection J x ∈ ⋃ i ∈ F J, trace J (U i) := by
    rw [he]
    exact mem_iUnion.mpr ⟨i, hj⟩
  obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp ht
  exact mem_iUnion₂.mpr ⟨k, mem_iUnion.mpr ⟨J, hk⟩, mem_of_mem_trace hm⟩

/-- In particular the countable power is hereditarily Lindelöf if every
finite power has this property. -/
theorem hereditarilyLindelof_power {Y : Type*} [TopologicalSpace Y]
    (h : ∀ n : ℕ, HereditarilyLindelofSpace (Fin n → Y)) :
    HereditarilyLindelofSpace (ℕ → Y) := by
  apply hereditarilyLindelof_pi
  intro J
  let e := Homeomorph.piCongrLeft (Y := fun _ ↦ Y) (Fintype.equivFin J)
  have := h (Fintype.card J)
  exact ⟨fun _ _ ↦ e.isEmbedding.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩

end TopologyByExample.LuzinBoolean
