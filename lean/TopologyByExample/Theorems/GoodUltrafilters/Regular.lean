/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Sizes
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Regularizing families and uniformity

A point-finite family of members of the ultrafilter, indexed by the
ground itself, witnesses regularity. Covering the ground by finite sets
then proves uniformity even at singular cardinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

variable {X : Type} {p : Ultrafilter X}

/-- An ultrafilter on `X` has a regularizing family if it contains
a family indexed by `X` whose members cover any given point only finitely
many times. At each point `x` we record the finite set of indices `j x`. -/
def Regularizing (p : Ultrafilter X) : Prop :=
  ∃ j : X → Finset X, ∀ a, {x | a ∈ j x} ∈ p

/-- Every set in a regular ultrafilter has full cardinality. -/
theorem Regularizing.uniform [Infinite X] (h : Regularizing p) (S : Set X) (hs : S ∈ p) :
    #S = #X := by
  obtain ⟨j, hj⟩ := h
  let D (x : S) : Set X := j x.val
  have hc : (univ : Set X) ⊆ ⋃ x, D x := by
    intro a _
    obtain ⟨x, hx, ha⟩ := nonempty_of_mem (f := (p : Filter X)) (inter_mem hs (hj a))
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, ha⟩
  have hf (x : S) : (D x).Finite := (j x.val).finite_toSet
  have : Infinite S := by
    refine ⟨fun h ↦ ?_⟩
    exact Set.infinite_univ ((Set.finite_iUnion hf).subset hc)
  refine (mk_set_le _).antisymm ?_
  have hm := (mk_le_mk_of_subset hc).trans (mk_iUnion_le D)
  rw [mk_univ] at hm
  exact hm.trans (mul_le_of_le (aleph0_le_mk _) le_rfl (ciSup_le' fun x ↦
    (lt_aleph0_iff_set_finite.mpr (hf x)).le.trans (aleph0_le_mk _)))

end TopologyByExample.WeakPPoints
