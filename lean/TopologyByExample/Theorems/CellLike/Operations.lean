/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.UniversalClass

/-!
# The graded spaces of mod two operations

Take the span of the values of valid words on the universal class,
degree by degree. This realizes operations as elements of a small
vector space. Evaluation and composition will respect precisely the
relations seen on the universal class.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset
open scoped symmDiff

variable {p q r : ℕ}

/-- Iterated lower squares taking input degree p to output degree q. -/
structure SqWord (p q : ℕ) where
  /-- Outer operations come first. -/
  word : List ℕ
  valid : Iterated.Valid p word
  degree : Iterated.degree p word = q

namespace SqWord

/-- Value of an operation word on the universal class. -/
def value (w : SqWord p q) : H (Space p) :=
  Iterated.eval w.word (Space.fundamental p)

theorem pure (w : SqWord p q) : Pure q w.value.val := by
  have h := Iterated.pure w.word (Space.pure_fundamental p)
  rw [w.degree] at h
  exact h

theorem primitive (w : SqWord p q) : Primitive (Space.plus p) w.value :=
  (Space.fundamental_primitive p).iterated w.word

theorem le (w : SqWord p q) : p ≤ q := w.valid.lower.trans_eq w.degree

/-- Empty word. -/
def id (p : ℕ) : SqWord p p := ⟨[], trivial, rfl⟩

/-- Concatenation represents composition. -/
def comp (v : SqWord q r) (w : SqWord p q) : SqWord p r where
  word := v.word ++ w.word
  valid := w.valid.append (by rw [w.degree]; exact v.valid)
  degree := by
    have h (u : List ℕ) : Iterated.degree p (u ++ w.word) = Iterated.degree q u := by
      induction u with
      | nil => exact w.degree
      | cons i u ih => simp only [List.cons_append, Iterated.degree, ih]
    exact (h v.word).trans v.degree

/-- Shift the indices, and both degrees, up by one. -/
def shift (w : SqWord p q) : SqWord (p + 1) (q + 1) :=
  ⟨Iterated.shift w.word, w.valid.shifted, w.valid.degree_shift.trans (congrArg Nat.succ w.degree)⟩

end SqWord

/-- Span of the word operations, expressed as finite sums over the two-element field. -/
def generated (p q : ℕ) : Submodule F (H (Space p)) where
  carrier := {x | ∃ s : Finset (SqWord p q), ∑ w ∈ s, w.value = x}
  zero_mem' := ⟨∅, sum_empty⟩
  add_mem' := by
    classical
    rintro a b ⟨s, rfl⟩ ⟨t, rfl⟩
    exact ⟨s ∆ t, sum_symmDiff s t _⟩
  smul_mem' := by
    intro x y h
    rcases F_cases x with e | e
    · rw [e, zero_smul]
      exact ⟨∅, sum_empty⟩
    · rwa [e, one_smul]

/-- The space of additive square operations in the indicated bidegree. -/
abbrev SqOp (p q : ℕ) := ↥(generated p q)

namespace SqOp

/-- A single word as an operation. -/
def ofWord (w : SqWord p q) : SqOp p q := ⟨w.value, {w}, sum_singleton _ _⟩

theorem value_ofWord (w : SqWord p q) : (ofWord w).val = w.value := rfl

theorem word_sum (a : SqOp p q) : ∃ s : Finset (SqWord p q), ∑ w ∈ s, ofWord w = a := by
  obtain ⟨s, hs⟩ := a.property
  refine ⟨s, Subtype.ext ?_⟩
  rw [Submodule.coe_sum]
  exact hs

@[elab_as_elim] theorem induction_on {motive : SqOp p q → Prop} (a : SqOp p q)
    (zero : motive 0) (word : ∀ w, motive (ofWord w))
    (add : ∀ a b, motive a → motive b → motive (a + b)) : motive a := by
  classical
  obtain ⟨s, rfl⟩ := word_sum a
  induction s using Finset.induction_on with
  | empty => rw [sum_empty]; exact zero
  | @insert i s hi ih => rw [sum_insert hi]; exact add _ _ (word _) ih

theorem pure (a : SqOp p q) : Pure q a.val.val := by
  obtain ⟨s, rfl⟩ := word_sum a
  rw [Submodule.coe_sum]
  exact H.pure_sum fun i _ ↦ i.pure

theorem primitive (a : SqOp p q) : Primitive (Space.plus p) a.val := by
  obtain ⟨s, rfl⟩ := word_sum a
  rw [Submodule.coe_sum]
  exact Primitive.sum fun i _ ↦ i.primitive

theorem zero_of_lt (a : SqOp p q) (h : q < p) : a = 0 := by
  obtain ⟨s, rfl⟩ := word_sum a
  exact sum_eq_zero fun i _ ↦ False.elim (h.not_ge i.le)

end SqOp

end TopologyByExample.CellLike
