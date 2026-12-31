/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SwappedPair.Cocycle
public import TopologyByExample.Theorems.TwistedTorus.Deck
public import TopologyByExample.Theorems.SignedLattice.Signs

/-!
# The two distinguished lattice translations

The coordinate differences based at zero commute. If a permutation
interchanges their other ends and fixes zero, the signs in the two
products differ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open SemidirectProduct SignedLattice

variable {Γ ι : Type*} [Group Γ] [Fintype ι] (ρ : Γ →* Equiv.Perm ι)

/-- The mod-two translation vector of an element. -/
def residues (g : Deck ρ) : ι → ZMod 2 := fun i ↦ (g.left.toAdd.val i : ZMod 2)

theorem residues_one : residues ρ 1 = 0 := by
  funext i
  change ((0 : ℤ) : ZMod 2) = 0
  rw [Int.cast_zero]

theorem residues_mul (g h : Deck ρ) :
    residues ρ (g * h) = residues ρ g + residues ρ h ∘ (permutation ρ g).symm := by
  funext i
  change (((g.left.toAdd.val i + h.left.toAdd.val ((ρ g.right).symm i) : ℤ) : ZMod 2)) =
    (g.left.toAdd.val i : ZMod 2) + (h.left.toAdd.val ((ρ g.right).symm i) : ZMod 2)
  rw [Int.cast_add]

private theorem distinguishes :
    let u (i : Fin 7) := ((root (1 : Fin 7) 0).val i : ZMod 2)
    let v (i : Fin 7) := ((root (2 : Fin 7) 0).val i : ZMod 2)
    pairs u v ≠ pairs v u := by decide +kernel

/-- The swapped pair of translations and its sign detector. -/
def witness (σ : Γ →* Equiv.Perm (Fin 7)) (t : Γ)
    (ht : σ t 0 = 0 ∧ σ t 1 = 2 ∧ σ t 2 = 1) : SwappedPair (Deck σ) where
  x := shift σ (root 1 0)
  y := shift σ (root 2 0)
  t := inr t
  commute := shift_comm _ _ _
  swapLeft := by rw [lift_shift_root, ht.1, ht.2.1]
  swapRight := by rw [lift_shift_root, ht.1, ht.2.2]
  c := sign (permutation σ) (residues σ)
  unit := sign_one_right _ _ (residues_one σ)
  cocycle := sign_cocycle _ _ (residues_mul σ)
  detect := by
    rw [sign_of_trivial _ _ (permutation_shift σ _), sign_of_trivial _ _ (permutation_shift σ _)]
    exact distinguishes

end TopologyByExample.TwistedTorus
