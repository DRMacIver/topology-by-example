/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.BasisBlock
public import TopologyByExample.Theorems.ConnectedCuts.LargeSubgroup

/-!
# Many infinite subspaces beyond a given finite prefix

Impose the even and odd coordinate mask on a tail of the basis. Every
choice allows infinitely many even vectors and can be recovered by
inspecting the odd vectors in the same tail.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- Vectors vanishing on the first n coordinates. -/
def tailSpace (n : ℕ) : Flat where
  carrier := {x | ∀ i < n, x i = 0}
  zero_mem' := fun _ _ ↦ rfl
  add_mem' := by
    intro x y hx hy i hi
    simp [hx i hi, hy i hi]
  smul_mem' := by
    intro c x hx i hi
    simp [Finsupp.smul_apply, hx i hi]

theorem tail_basis {n i : ℕ} (h : n ≤ i) : (basisPoint i).val ∈ tailSpace n :=
  fun _ _ ↦ Finsupp.single_eq_of_ne (by omega)

theorem tail_ne {n : ℕ} {W : Window} (hW : W.val ≤ (initial n).val) {a : V}
    (ha : a ∈ tailSpace n) (h : a ≠ 0) : a ∉ W.val :=
  fun hm ↦ h (eq_zero_of_early_late (hW hm) ha)

theorem tail_sum {n : ℕ} {a w : V} (ha : a ∈ tailSpace n)
    (hw : w ∈ (initial n).val) (h : a + w ∈ tailSpace n) : w = 0 := by
  have hm := (tailSpace n).add_mem ha h
  rw [← add_assoc, ZModModule.add_self, zero_add] at hm
  exact eq_zero_of_early_late hw hm

/-- Restrict the choice of odd basis vectors to the tail. -/
def lateMask (n : ℕ) (S : Set ℕ) : Flat :=
  tailSpace n ⊓ masked ((n + ·) '' S)

theorem lateMask_infinite (n : ℕ) (S : Set ℕ) : (lateMask n S : Set V).Infinite := by
  let f := fun i ↦ (basisPoint (2 * (n + i))).val
  have hf : Injective f := fun i j h ↦ by
    have he := @basisPoint_injective (2 * (n + i)) (2 * (n + j)) (Subtype.ext h)
    omega
  refine (Set.infinite_range_of_injective hf).mono ?_
  rintro _ ⟨i, rfl⟩
  exact ⟨tail_basis (by omega), fun _ _ ↦ Finsupp.single_eq_of_ne (by omega)⟩

theorem lateMask_odd (n : ℕ) (S : Set ℕ) (i : ℕ) :
    (basisPoint (2 * (n + i) + 1)).val ∈ lateMask n S ↔ i ∈ S := by
  change _ ∈ tailSpace n ∧ _ ∈ masked _ ↔ _
  rw [and_iff_right (tail_basis (by omega)), odd_mem]
  exact (add_right_injective n).mem_set_image

end TopologyByExample.ConnectedCuts.Boolean
