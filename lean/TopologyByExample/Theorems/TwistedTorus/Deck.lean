/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Lattice

/-!
# The semidirect product for a torus bundle

A permutation representation acts by automorphisms of the augmentation
lattice. The resulting semidirect product will act on the universal
cover of the bundle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open SemidirectProduct Multiplicative

variable {Γ ι : Type*} [Group Γ] [Fintype ι] (ρ : Γ →* Equiv.Perm ι)

/-- The split extension by the augmentation lattice. -/
abbrev Deck := Multiplicative (Lattice ι) ⋊[(latticeAction ι).comp ρ] Γ

/-- Embedding a lattice translation. -/
def shift (v : Lattice ι) : Deck ρ := inl (ofAdd v)

theorem shift_add (v w : Lattice ι) : shift ρ (v + w) = shift ρ v * shift ρ w :=
  map_mul inl (ofAdd v) (ofAdd w)

theorem lift_shift (g : Γ) (v : Lattice ι) :
    inr g * shift ρ v = shift ρ (permute (ρ g) v) * inr g := by
  change _ = inl (((latticeAction ι).comp ρ) g (ofAdd v)) * _
  rw [inl_aut, map_inv, inv_mul_cancel_right]
  rfl

theorem mul_translation (g h : Deck ρ) :
    (g * h).left.toAdd = g.left.toAdd + permute (ρ g.right) h.left.toAdd := rfl

/-- The split projection to permutations. -/
def permutation : Deck ρ →* Equiv.Perm ι := ρ.comp rightHom

theorem permutation_shift (v : Lattice ι) : permutation ρ (shift ρ v) = 1 := map_one ρ

theorem shift_comm (v w : Lattice ι) : shift ρ v * shift ρ w = shift ρ w * shift ρ v := by
  rw [← shift_add, ← shift_add, add_comm]

variable [DecidableEq ι]

theorem lift_shift_root (g : Γ) (i j : ι) :
    inr g * shift ρ (root i j) = shift ρ (root (ρ g i) (ρ g j)) * inr g := by
  rw [lift_shift, permute_root]

end TopologyByExample.TwistedTorus
