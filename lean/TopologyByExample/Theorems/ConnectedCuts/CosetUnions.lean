/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Periodic
public import TopologyByExample.Theorems.ConnectedCuts.Unions
public import TopologyByExample.Theorems.ConnectedCuts.NoUnions

/-!
# A family of disjoint sets with all unions in the norm hull

Take cosets of the subspace spanned by the even basis vectors. The
prescribed odd coordinates distinguish the cosets and membership in
any of their unions is invariant under the same infinite subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open scoped Function

/-- The coset whose only nonzero odd coordinate is the one indexed by i. -/
def oddCoset (i : ℕ) : Set V :=
  {v | ∀ j, v (2 * j + 1) = if j = i then 1 else 0}

/-- Restrict the coset to nonzero vectors. -/
def oddPiece (i : ℕ) : Set Coordinate := Subtype.val ⁻¹' oddCoset i

theorem oddPiece_nonempty (i : ℕ) : (oddPiece i).Nonempty := by
  refine ⟨basisPoint (2 * i + 1), fun j ↦ ?_⟩
  by_cases h : j = i
  · subst j
    simp [basisPoint]
  · rw [ite_eq_right h]
    exact Finsupp.single_eq_of_ne (by omega)

theorem oddPiece_disjoint : Pairwise (Disjoint on oddPiece) := by
  intro i j h
  refine Set.disjoint_left.mpr fun v hv hv' ↦ ?_
  have he := (hv i).symm.trans (hv' i)
  simp [h] at he

theorem oddCoset_invariant {u : V} (hu : u ∈ masked ∅) (v : V) (i : ℕ) :
    v + u ∈ oddCoset i ↔ v ∈ oddCoset i := by
  have h : ∀ j, u (2 * j + 1) = 0 := fun j ↦ hu j (notMem_empty _)
  simp only [oddCoset, Set.mem_ofPred_eq, Finsupp.add_apply, h, add_zero]

theorem oddPiece_union (J : Set ℕ) : mark (⋃ i ∈ J, oddPiece i) ∈ hull := by
  classical
  let f : Full := fun x ↦ if x ∈ ⋃ i ∈ J, oddCoset i then 1 else 0
  refine ⟨f, periodic_mem (masked_infinite ∅) ?_, ?_⟩
  · intro x u hu
    simp only [f, mem_iUnion, oddCoset_invariant hu]
  · funext x
    change f x.val = _
    simp only [f, mark_apply, oddPiece, mem_iUnion, mem_preimage]

theorem hull_not_subset_ring : ¬ (hull : Set Bits) ⊆ ring := by
  obtain ⟨J, hJ⟩ := exists_union_notMem_ring oddPiece_disjoint oddPiece_nonempty
  exact fun h ↦ hJ (h (oddPiece_union J))

end TopologyByExample.ConnectedCuts.Boolean
