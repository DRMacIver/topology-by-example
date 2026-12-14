/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.BranchCard
public import Mathlib.Order.Sum.Order
public import Mathlib.Order.Prod.Lex.Basic

/-!
# Ordering the children on either side of a vertex

The key for a vertex is between two copies of the same lexicographic product.
On each side, increasing the rank of a child moves it closer to the vertex.
A second coordinate distinguishes the children of equal rank and ensures
that each side has the full size of the alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Spaces.LotKey

open Cardinal BranchCard

/-- Each entry specifies a side and a child on that side. -/
abbrev J := Bool × I

/-- A copy of the alphabet used to break ties within each rank. -/
def Tie := I

open Classical in
instance : LinearOrder Tie := linearOrderOfSTO WellOrderingRel

variable (A : List J → Type)

/-- Within a side, compare by rank first. -/
abbrev L (x : List J) := A x ×ₗ Tie

/-- The order of the left children, the vertex and the right children. -/
abbrev D (x : List J) := L A x ⊕ₗ (Unit ⊕ₗ (L A x)ᵒᵈ)

variable [∀ x, Nonempty (A x)] [Fact (∀ x, #(A x) ≤ #I)] (x : List J)

/-- Identify each side of the alphabet with the ordered set of children. -/
def code : I ≃ L A x := by
  apply Classical.choice
  apply Cardinal.eq.mp
  change #I = #(A x × I)
  rw [mk_prod, lift_id, lift_id, Cardinal.mul_eq_right (aleph0_le_mk I)
    ((Fact.out : ∀ z, #(A z) ≤ #I) x) (mk_ne_zero_iff.mpr inferInstance)]

/-- The key of a vertex or of a child, in the order at that vertex. -/
def key : Option J → D A x
  | none => toLex (.inr (toLex (.inl ())))
  | some (true, i) => toLex (.inl (code A x i))
  | some (false, i) => toLex (.inr (toLex (.inr (OrderDual.toDual (code A x i)))))

theorem key_injective : Function.Injective (key A x) := by
  rintro (_ | ⟨(_ | _), i⟩) (_ | ⟨(_ | _), j⟩) <;> simp [key, (code A x).injective.eq_iff]

/-- The rank of a child, independent of its side. -/
def rank (j : J) : A x := (ofLex (code A x j.2)).1

/-- Fix the same tie-breaker coordinate for every rank. -/
def representative (a : A x) : I :=
  (code A x).symm (toLex (a, (Classical.arbitrary I : Tie)))

/-- A distinguished left child of the given rank. -/
def left (a : A x) : J := (true, representative A x a)

/-- A distinguished right child of the given rank. -/
def right (a : A x) : J := (false, representative A x a)

@[simp] theorem rank_left (a : A x) : rank A x (left A x a) = a := by
  simp [rank, left, representative]

@[simp] theorem rank_right (a : A x) : rank A x (right A x a) = a := by
  simp [rank, right, representative]

variable [∀ z, LinearOrder (A z)]

theorem before (a : A x) : key A x (some (left A x a)) < key A x none :=
  Sum.Lex.inl_lt_inr _ _

theorem after (a : A x) : key A x none < key A x (some (right A x a)) :=
  Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inl_lt_inr _ _)

/-- Higher ranks lie strictly between the distinguished children. -/
theorem sandwich (a : A x) (j : J) (h : a < rank A x j) :
    key A x (some (left A x a)) < key A x (some j) ∧
      key A x (some j) < key A x (some (right A x a)) := by
  have lt : code A x (representative A x a) < code A x j.2 :=
    Prod.Lex.lt_iff.mpr (Or.inl ((rank_left A x a).trans_lt h))
  rcases j with ⟨(_ | _), i⟩
  · exact ⟨Sum.Lex.inl_lt_inr _ _, Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inr_lt_inr_iff.mpr lt)⟩
  exact ⟨Sum.Lex.inl_lt_inl_iff.mpr lt, Sum.Lex.inl_lt_inr _ _⟩

/-- Lower ranks lie strictly outside the interval between the distinguished children. -/
theorem «exclude» (a : A x) (j : J) (h : rank A x j < a) :
    key A x (some j) < key A x (some (left A x a)) ∨
      key A x (some (right A x a)) < key A x (some j) := by
  have lt : code A x j.2 < code A x (representative A x a) :=
    Prod.Lex.lt_iff.mpr (Or.inl (h.trans_eq (rank_left A x a).symm))
  rcases j with ⟨(_ | _), i⟩
  · exact Or.inr (Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inr_lt_inr_iff.mpr lt))
  exact Or.inl (Sum.Lex.inl_lt_inl_iff.mpr lt)

theorem left_lt {a b : A x} (h : a < b) :
    key A x (some (left A x a)) < key A x (some (left A x b)) :=
  (sandwich A x a _ (h.trans_eq (rank_left A x b).symm)).1

end TopologyByExample.Spaces.LotKey
