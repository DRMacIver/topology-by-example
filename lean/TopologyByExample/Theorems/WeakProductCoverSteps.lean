/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBoxes
public import Mathlib.Data.Set.Card

/-!
# Approximating a cover on a finite face

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Covers

variable {I : Type} {X : I → Type} {b : ∀ i, X i}

/-- Number of coordinates still to be detected outside a given face. -/
def remaining (F : Finset I) (x : Space b) : ℕ := (supp x \ (F : Set I)).ncard

variable [∀ i, TopologicalSpace (X i)]

/-- A cover of the entire weak product obtained at a finite face.
Each member either covers the point by the assigned open set or
passes to a larger face with strictly smaller remainder. -/
structure Step (b : ∀ i, X i) (U : Set (Set (Space b))) (F : Finset I) where
  /-- Indices of the intermediate cover. -/
  J : Type
  /-- Members of the intermediate cover. -/
  part : J → Set (Space b)
  part_open : ∀ j, IsOpen (part j)
  covers : ∀ x, ∃ j, x ∈ part j
  /-- The element of the original cover assigned to each index. -/
  target : J → Set (Space b)
  member : ∀ j, target j ∈ U
  /-- Coordinates to consider at the next step. -/
  next : J → Finset I
  /-- An open condition justifying passage to the next step. -/
  guard : J → Set (Space b)
  guard_open : ∀ j, IsOpen (guard j)
  misses : ∀ j x, x ∈ part j → x ∉ target j → x ∈ guard j
  drop : ∀ j x, x ∈ guard j → remaining (next j) x < remaining F x

variable {U : Set (Set (Space b))} {F : Finset I}

theorem box_trace (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    (z : Face X (F : Set I)) :
    ∃ u ∈ U, ∃ H : Finset I, F ⊆ H ∧ ∃ W : Set (Face X (F : Set I)),
      IsOpen W ∧ z ∈ W ∧ ∀ x : Space b, project F x ∈ W → x ∉ u →
        ∃ i ∈ H, i ∉ F ∧ i ∈ supp x := by
  classical
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (show fill b F.finite_toSet z ∈ ⋃₀ U by rw [hc]; trivial)
  obtain ⟨D, hd, V, hv, hm, he⟩ := cylinder ((ho _ hu).mem_nhds hx)
  let W := ⋂ i : ↥(F : Set I), (fun y : Face X (F : Set I) ↦ y i) ⁻¹' V i
  refine ⟨u, hu, F ∪ hd.toFinset, Finset.subset_union_left, W,
    isOpen_iInter_of_finite fun i ↦ (hv i).preimage (continuous_apply i), ?_, ?_⟩
  · refine mem_iInter.mpr fun i ↦ ?_
    change z i ∈ V i
    rw [← fill_in (b := b) F.finite_toSet z i.property]
    exact hm i
  intro x hx hn
  by_contra! h
  apply hn
  apply he
  intro i hi
  by_cases hif : i ∈ F
  · exact mem_iInter.mp hx (⟨i, hif⟩ : ↥(F : Set I))
  have hu : x.val i = b i :=
    not_not.mp (h i (Finset.mem_union_right _ (hd.mem_toFinset.mpr hi)) hif)
  rw [hu, ← fill_out (b := b) F.finite_toSet z (show i ∉ (F : Set I) from hif)]
  exact hm i

end Covers

end TopologyByExample.WeakProduct
