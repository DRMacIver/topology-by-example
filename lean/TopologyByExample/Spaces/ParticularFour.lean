/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileTables
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Four points of covering dimension greater than one

The three two-point basic neighbourhoods of the ordinary points force
a triple intersection at the particular point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ClosedExtension

/-- No open shrinking of the three basic pairs has order at most two. -/
theorem four_not_dimAtMostOne : ¬DimAtMostOneSpace (ClosedExtension (Fin 3)) := by
  intro hd
  let U (i : Fin 3) : Set (ClosedExtension (Fin 3)) := insert point (some '' {i})
  have ho (i) : IsOpen (U i) := isOpen_insert_point_image (isOpen_discrete _)
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    cases x with
    | point => exact ⟨0, mem_insert _ _⟩
    | coe i => exact ⟨i, mem_insert_of_mem _ ⟨i, rfl, rfl⟩⟩
  obtain ⟨V, hv, hs, he, hn⟩ := hd.out 3 U ho hc
  have hall : {i | point ∈ V i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.symm ▸ mem_univ (some i) : some i ∈ ⋃ j, V j)
    have hij : i = j := by
      rcases hs j hj with h | ⟨k, hk, h⟩
      · exact (some_ne_point i h).elim
      exact (some_injective h).symm.trans hk
    subst j
    exact point_mem_of_isOpen (hv i) ⟨_, hj⟩
  have h := hn point
  rw [hall, ncard_univ, Nat.card_fin] at h
  omega

end TopologyByExample.ClosedExtension

namespace TopologyByExample.Cardinals.Unfloored.Examples

/-- The particular point is dense and the three ordinary points form a closed discrete set. -/
theorem particularPointFour : Profile (ClosedExtension (Fin 3)) 4 4 1 3 3 3 :=
  (Table.discrete (Fin 3)).closedExtension.profile_t0 ![none] some some
    (fun i ↦ i.getD 0) (by decide +kernel)

/-- The extension has four points. -/
theorem particularPointFour_size : Cardinal.mk (ClosedExtension (Fin 3)) = 4 := by
  simpa using particularPointFour.size

end TopologyByExample.Cardinals.Unfloored.Examples
