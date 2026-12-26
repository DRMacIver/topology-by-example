/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LCEmbedding.Group
public import Mathlib.Data.Fintype.Card

/-!
# Three-cycles within a block

The quotient of two three-cycles sharing two letters is another three-cycle. Using
two more three-cycles we can replace the other letters by any prescribed pair. This
gives a bounded expression independent of the size of the block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Set

namespace TopologyByExample.LCEmbedding

/-- The block at height `n`. -/
def block (n : ℕ) : Finset X :=
  Finset.univ.map ⟨Sigma.mk n, fun _ _ h ↦ eq_of_heq (Sigma.mk.inj h).2⟩

theorem card_block (n : ℕ) : (block n).card = n := by
  rw [block, Finset.card_map, Finset.card_univ, Fintype.card_fin]

theorem mem_block {n : ℕ} {x : X} : x ∈ block n ↔ x.1 = n := by
  constructor
  · intro hx
    obtain ⟨i, -, rfl⟩ := Finset.mem_map.mp hx
    rfl
  · obtain ⟨m, x⟩ := x
    rintro (rfl : m = n)
    exact Finset.mem_map.mpr ⟨x, Finset.mem_univ _, rfl⟩

/-- Transpose two letters. -/
def flip (x y : X) : S :=
  ⟨swap x y, max x.1 y.1, fun z ↦ by
    unfold level
    by_cases hx : z = x
    · rw [hx, swap_apply_left]
      omega
    by_cases hy : z = y
    · rw [hy, swap_apply_right]
      omega
    rw [swap_apply_of_ne_of_ne hx hy]⟩

/-- This product is a three-cycle for distinct `x,y,z`. -/
def cycle (x y z : X) : S := flip x y * flip x z

theorem flip_tail {m n : ℕ} (hm : m < n) {x y : X} (hx : x ∈ block n) (hy : y ∈ block n) :
    flip x y ∈ tail m := by
  intro z
  change (swap x y z).1 = z.1 ∧ (z.1 ≤ m → swap x y z = z)
  rw [mem_block] at hx hy
  by_cases hz : z = x
  · subst z
    rw [swap_apply_left]
    exact ⟨hy.trans hx.symm, fun h ↦ by omega⟩
  by_cases hz' : z = y
  · subst z
    rw [swap_apply_right]
    exact ⟨hx.trans hy.symm, fun h ↦ by omega⟩
  rw [swap_apply_of_ne_of_ne hz hz']
  exact ⟨rfl, fun _ ↦ rfl⟩

theorem cycle_quotient (x i j y : X) :
    cycle x i y * (cycle x j y)⁻¹ = cycle x i j := by
  have he : (flip x j)⁻¹ = flip x j := rfl
  rw [cycle, cycle, cycle, mul_inv_rev, ← mul_assoc, mul_inv_cancel_right, he]

theorem conj_cycle (p : S) (x i j : X) :
    p * cycle x i j * p⁻¹ = cycle (p.val x) (p.val i) (p.val j) := by
  apply Subtype.ext
  change p.val * (swap x i * swap x j) * p.val⁻¹ =
    swap (p.val x) (p.val i) * swap (p.val x) (p.val j)
  rw [swap_apply_apply p.val x i, swap_apply_apply p.val x j]
  simp only [mul_assoc, inv_mul_cancel_left]

theorem cycle_replace (x y z i j : X) (hxy : x ≠ y) (hxz : x ≠ z)
    (hix : i ≠ x) (hiz : i ≠ z) (hjx : j ≠ x) (hyz : y ≠ z) (hij : i ≠ j) :
    let b := cycle y i j * cycle j y z
    b * cycle x i j * b⁻¹ = cycle x y z := by
  intro b
  have hb : b.val = swap y i * swap j z := by
    change swap y i * swap y j * (swap j y * swap j z) = _
    rw [swap_comm j y, mul_assoc, swap_mul_self_mul]
  rw [conj_cycle, hb]
  simp only [Perm.mul_apply, swap_apply_of_ne_of_ne hjx.symm hxz,
    swap_apply_of_ne_of_ne hxy hix.symm, swap_apply_of_ne_of_ne hij hiz,
    swap_apply_right, swap_apply_left, swap_apply_of_ne_of_ne hyz.symm hiz.symm]

end TopologyByExample.LCEmbedding
