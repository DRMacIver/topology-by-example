/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Data.Set.Countable

/-!
# Counting point-finite indexed families

On the subspace of points of multiplicity m, the m-fold intersections cover. A countable
subcover detects all indices that occur there. Pulling back families extends the assertion
to dense countable unions of continuous images.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.PengWuPowers

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem countable_pointFinite [HereditarilyLindelofSpace X] (V : ι → Set X)
    (ho : ∀ i, IsOpen (V i)) (hf : ∀ x, {i | x ∈ V i}.Finite) :
    {i | (V i).Nonempty}.Countable := by
  classical
  let P (x : X) : Finset ι := (hf x).toFinset
  have hp (x i) : i ∈ P x ↔ x ∈ V i := Set.Finite.mem_toFinset _
  let A (m : ℕ) := {x | (P x).card = m}
  have step (m : ℕ) : {i | ∃ x ∈ A m, x ∈ V i}.Countable := by
    let W (x : A m) := ⋂ i ∈ P x.val, V i
    have hw (x) : IsOpen (W x) := isOpen_biInter_finset fun i _ ↦ ho i
    have hc : A m ⊆ ⋃ x, W x := by
      intro y hy
      exact mem_iUnion.mpr ⟨⟨y, hy⟩, mem_iInter₂.mpr fun i hi ↦ (hp y i).mp hi⟩
    obtain ⟨S, hS, hu⟩ := (HereditarilyLindelofSpace.isLindelof _).elim_countable_subcover
      W hw hc
    refine (hS.biUnion fun x _ ↦ (P x.val).finite_toSet.countable).mono ?_
    rintro i ⟨y, hy, hi⟩
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hu hy)
    have hsub : P x.val ⊆ P y := fun j hj ↦ (hp y j).mpr (mem_iInter₂.mp hxy j hj)
    have he := Finset.eq_of_subset_of_card_le hsub
      ((show (P y).card = m from hy).trans x.property.symm).le
    exact mem_iUnion₂.mpr ⟨x, hx, show i ∈ P x.val by rw [he]; exact (hp y i).mpr hi⟩
  refine (countable_iUnion step).mono ?_
  rintro i ⟨x, hx⟩
  exact mem_iUnion.mpr ⟨_, x, rfl, hx⟩

theorem countable_pointFinite_of_dense [HereditarilyLindelofSpace X]
    {κ : Type*} [Countable κ] (f : κ → X → Y) (hc : ∀ k, Continuous (f k))
    (hd : ∀ U : Set Y, IsOpen U → U.Nonempty → ∃ k x, f k x ∈ U)
    (V : ι → Set Y) (ho : ∀ i, IsOpen (V i)) (hf : ∀ y, {i | y ∈ V i}.Finite) :
    {i | (V i).Nonempty}.Countable := by
  have step (k) : {i | (f k ⁻¹' V i).Nonempty}.Countable :=
    countable_pointFinite _ (fun i ↦ (ho i).preimage (hc k)) (fun x ↦ hf (f k x))
  refine (countable_iUnion step).mono fun i hi ↦ ?_
  obtain ⟨k, x, hx⟩ := hd _ (ho i) hi
  exact mem_iUnion.mpr ⟨k, x, hx⟩

end TopologyByExample.PengWuPowers
