/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
import Mathlib.Tactic.TypeStar

/-!
# Closed pseudocharacter

The closed pseudocharacter at a point is measured by intersections of the
closures of open neighbourhoods. Such separating families exist at all
points exactly in Hausdorff spaces. The global degree has an infinite floor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The local closed pseudocharacter before applying the infinite floor. -/
def localClosedPseudocharacter (X : Type u) [TopologicalSpace X] (x : X) : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u ∧ x ∈ u) ∧
    (⋂ u ∈ U, closure u) = {x} ∧ #U = κ}

/-- The closed pseudocharacter of a Hausdorff space. -/
def closedPseudocharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  max ℵ₀ (⨆ x : X, localClosedPseudocharacter X x)

/-- Closed pseudocharacter is always at least countably infinite. -/
theorem aleph0_le_closedPseudocharacter (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ closedPseudocharacter X := le_max_left _ _

/-- A local bound follows from any family isolating the point by closures. -/
theorem localClosedPseudocharacter_le {x : X} {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u ∧ x ∈ u) (he : (⋂ u ∈ U, closure u) = {x}) :
    localClosedPseudocharacter X x ≤ #U :=
  csInf_le (OrderBot.bddBelow _) ⟨U, ho, he, rfl⟩

/-- The local minimum is attained in a Hausdorff space. -/
theorem exists_closed_pseudobase [T2Space X] (x : X) :
    ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u ∧ x ∈ u) ∧
      (⋂ u ∈ U, closure u) = {x} ∧ #U = localClosedPseudocharacter X x := by
  let S := {U : Set X | IsOpen U ∧ x ∈ U}
  have h : (⋂ u ∈ S, closure u) = {x} := by
    refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr ?_)
    · by_contra hne
      obtain ⟨U, V, ho, hp, hx, hv, hd⟩ := t2_separation (Ne.symm (show y ≠ x from hne))
      exact disjoint_left.mp (hd.closure_left hp) (mem_iInter₂.mp hy U ⟨ho, hx⟩) hv
    exact mem_iInter₂.mpr fun _ hu ↦ subset_closure hu.2
  exact csInf_mem (s := {κ : Cardinal.{u} | ∃ U : Set (Set X),
    (∀ u ∈ U, IsOpen u ∧ x ∈ u) ∧ (⋂ u ∈ U, closure u) = {x} ∧ #U = κ})
    ⟨#S, S, fun _ hu ↦ hu, h, rfl⟩

/-- Characterization of a bound on the closed pseudocharacter. -/
theorem closedPseudocharacter_le_iff [T2Space X] {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    closedPseudocharacter X ≤ κ ↔ ∀ x : X, ∃ U : Set (Set X),
      (∀ u ∈ U, IsOpen u ∧ x ∈ u) ∧ (⋂ u ∈ U, closure u) = {x} ∧ #U ≤ κ := by
  rw [closedPseudocharacter, max_le_iff, and_iff_right hκ, ciSup_le_iff' bddAbove_of_small]
  refine forall_congr' fun x ↦ ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨U, ho, he, hm⟩ := exists_closed_pseudobase x
    exact ⟨U, ho, he, hm.trans_le h⟩
  rintro ⟨U, ho, he, hm⟩
  exact (localClosedPseudocharacter_le ho he).trans hm

end TopologyByExample.Cardinals
