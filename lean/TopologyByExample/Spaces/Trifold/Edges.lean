/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Cycles
public import TopologyByExample.Theorems.TriangleGroups.Extension.LiftChain
public import TopologyByExample.Theorems.TriangleGroups.Extension.Sevens

/-!
# A chain on thirteen letters

After changing two entries in each seven-cycle they have one
letter in common. Reading the cycles in order gives a chain of
thirteen letters. Append the same disjoint transposition to each
edge so that all the permutations belong to the alternating group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Equiv.Perm

namespace TopologyByExample.TriangleGroups.Trifold

open Letters Extension Extension.SignedChain

/-- The two cycles occupy the initial and final seven positions. -/
def bead (i : ℕ) : Fin 17 :=
  ![16, 11, 10, 14, 9, 13, 8, 3, 7, 2, 1, 5, 4] (Fin.ofNat 13 i)

/-- The transposition on one edge together with a common padding transposition. -/
def edge (i : ℕ) : Perm (Fin 17) := swap (bead i) (bead (i + 1)) * swap 0 6

private theorem distinct (i : ℕ) (hi : i < 12) : [bead i, bead (i + 1), 0, 6].Nodup :=
  (by decide +kernel : ∀ j : Fin 12, [bead j, bead (j.val + 1), 0, 6].Nodup) ⟨i, hi⟩

theorem edge_mem (i : ℕ) (hi : i < 12) : edge i ∈ G := by
  have h : bead i ≠ bead (i + 1) := by
    have hd := distinct i hi
    simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or] at hd
    exact hd.1.1
  rw [edge, mem_alternatingGroup, map_mul, sign_swap h, sign_swap (by decide)]
  decide

theorem edge_type (i : ℕ) (hi : i < 12) : (edge i).cycleType = {2, 2} :=
  cycleType_swap_mul_swap_of_nodup (distinct i hi)

theorem edge_pair (i j : ℕ) (hi : i < 12) (hj : j < 12) (h : i + 1 < j ∨ j + 1 < i) :
    (edge i * edge j).cycleType = {2, 2} := by
  have he : ∀ i j : Fin 12, i.val + 1 < j.val ∨ j.val + 1 < i.val →
      [bead i, bead (i.val + 1), bead j, bead (j.val + 1)].Nodup := by decide +kernel
  rw [edge, edge, (disjoint_swap_swap (distinct j hj)).commute.eq,
    mul_assoc, ← mul_assoc (swap 0 6), swap_mul_self, one_mul]
  exact cycleType_swap_mul_swap_of_nodup (he ⟨i, hi⟩ ⟨j, hj⟩ h)

theorem edge_adjacent (i : ℕ) (hi : i + 1 < 12) : (edge i * edge (i + 1)) ^ 3 = 1 := by
  have h : ∀ j : Fin 11, (edge j * edge (j.val + 1)) ^ 3 = 1 := by
    intro j
    apply Equiv.ext
    revert j
    decide +kernel
  exact h ⟨i, by omega⟩

theorem initial : front edge 6 = t₁ * b₁ * t₁⁻¹ := by
  apply Equiv.ext
  decide +kernel

theorem final : front (drop edge 6) 6 = t₂ * b₂ * t₂⁻¹ := by
  apply Equiv.ext
  decide +kernel

end TopologyByExample.TriangleGroups.Trifold
