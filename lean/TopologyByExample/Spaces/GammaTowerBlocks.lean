/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerChain
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Blocks of length ω among countable ordinals

Indexing by the lexicographic product preserves order type. In each
block, moving to the next natural number gives the ordinal successor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Blocks

open Set Ordinal Order


/-- Indexing countable ordinals by blocks of length ω. -/
def order : (OmegaOne ×ₗ ℕ) ≃o OmegaOne := by
  have he : typeLT (OmegaOne ×ₗ ℕ) = typeLT OmegaOne := by
    rw [type_lt_prod_lex, type_nat_lt]
    have ht : typeLT OmegaOne = ω₁ := type_toType _
    rw [ht]
    exact isPrincipal_mul_iff_mul_left_eq.mp (isPrincipal_mul_omega 1)
      _ omega0_pos omega0_lt_omega_one
  exact OrderIso.ofRelIsoLT (type_eq.mp he).some

/-- The m-th ordinal of the i-th block. -/
def place (i : OmegaOne) (m : ℕ) := order (toLex (i, m))

theorem occurs (a : OmegaOne) : ∃ i m, place i m = a := by
  obtain ⟨x, rfl⟩ := order.surjective a
  exact ⟨(ofLex x).1, (ofLex x).2, rfl⟩

theorem place_lt {i j : OmegaOne} {m n : ℕ} :
    place i m < place j n ↔ i < j ∨ i = j ∧ m < n :=
  order.lt_iff_lt.trans Prod.Lex.toLex_lt_toLex

theorem place_le {i j : OmegaOne} {m n : ℕ} :
    place i m ≤ place j n ↔ i < j ∨ i = j ∧ m ≤ n :=
  order.le_iff_le.trans Prod.Lex.toLex_le_toLex

theorem place_succ (i : OmegaOne) (m : ℕ) : succ (place i m) = place i (m + 1) := by
  refine le_antisymm (succ_le_of_lt (place_lt.mpr (Or.inr ⟨rfl, Nat.lt_succ_self _⟩))) ?_
  obtain ⟨j, n, he⟩ := occurs (succ (place i m))
  rw [← he]
  rcases place_lt.mp ((lt_succ _).trans_eq he.symm) with h | ⟨rfl, h⟩
  · exact place_le.mpr (Or.inl h)
  exact place_le.mpr (Or.inr ⟨rfl, h⟩)

theorem starts : StrictMono (fun i ↦ place i 0) :=
  fun _ _ h ↦ place_lt.mpr (Or.inl h)

end TopologyByExample.GammaTowers.Blocks
