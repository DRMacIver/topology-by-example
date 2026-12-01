/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Closure
public import Mathlib.Tactic.FinCases

/-!
# The fourteen closure–complement words

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set
namespace TopologyByExample.ClosureComplementWords
variable {X : Type*} [TopologicalSpace X]

/-- The seven words without a final complement. -/
def positive (A : Set X) : Fin 7 → Set X
  | 0 => A
  | 1 => closure A
  | 2 => interior A
  | 3 => closure (interior A)
  | 4 => interior (closure A)
  | 5 => closure (interior (closure A))
  | 6 => interior (closure (interior A))

/-- Adding an optional final complement gives fourteen candidate words. -/
def word (A : Set X) (p : Fin 7 × Bool) : Set X :=
  if p.2 then (positive A p.1)ᶜ else positive A p.1

/-- Index transition for closure. -/
def closeIndex : Fin 7 → Fin 7
  | 0 => 1 | 1 => 1 | 2 => 3 | 3 => 3 | 4 => 5 | 5 => 5 | 6 => 3

/-- Index transition for interior. -/
def interiorIndex : Fin 7 → Fin 7
  | 0 => 2 | 1 => 4 | 2 => 2 | 3 => 6 | 4 => 4 | 5 => 4 | 6 => 6

/-- Closure preserves the seven positive words. -/
theorem closure_positive (A : Set X) (i : Fin 7) :
    closure (positive A i) = positive A (closeIndex i) := by
  fin_cases i <;> simp [positive, closeIndex]

/-- Interior preserves the seven positive words. -/
theorem interior_positive (A : Set X) (i : Fin 7) :
    interior (positive A i) = positive A (interiorIndex i) := by
  fin_cases i <;> simp [positive, interiorIndex]

/-- Sets obtainable by finitely many closures and complements. -/
inductive Reachable (A : Set X) : Set X → Prop
  | base : Reachable A A
  | close {B} : Reachable A B → Reachable A (closure B)
  | compl {B} : Reachable A B → Reachable A Bᶜ

/-- Interior is expressible using complement, closure, and complement. -/
theorem Reachable.interior {A B : Set X} (h : Reachable A B) : Reachable A (interior B) := by
  simpa only [closure_compl, compl_compl] using h.compl.close.compl

/-- Every positive word is reachable. -/
theorem reachable_positive (A : Set X) (i : Fin 7) : Reachable A (positive A i) := by
  have h := Reachable.base (A := A)
  fin_cases i
  · exact h
  · exact h.close
  · exact h.interior
  · exact h.interior.close
  · exact h.close.interior
  · exact h.close.interior.close
  · exact h.interior.close.interior

/-- Every one of the fourteen words is reachable. -/
theorem reachable_word (A : Set X) (p : Fin 7 × Bool) : Reachable A (word A p) := by
  rcases p with ⟨i, b⟩
  cases b
  · exact reachable_positive A i
  · exact (reachable_positive A i).compl

/-- Complement stays within the fourteen-word family. -/
theorem compl_word (A : Set X) (i : Fin 7) (b : Bool) :
    (word A (i, b))ᶜ = word A (i, !b) := by
  cases b <;> simp [word]

/-- Closure stays within the fourteen-word family. -/
theorem closure_word (A : Set X) (i : Fin 7) (b : Bool) :
    closure (word A (i, b)) = word A (if b then interiorIndex i else closeIndex i, b) := by
  cases b <;> simp [word, closure_positive, closure_compl, interior_positive]

/-- These fourteen words exhaust all iterated closures and complements. -/
theorem reachable_iff (A B : Set X) : Reachable A B ↔ B ∈ range (word A) := by
  constructor
  · intro h
    induction h with
    | base => exact ⟨(0, false), rfl⟩
    | @close B h ih =>
      obtain ⟨⟨i, b⟩, rfl⟩ := ih
      exact ⟨(if b then interiorIndex i else closeIndex i, b), (closure_word A i b).symm⟩
    | @compl B h ih =>
      obtain ⟨⟨i, b⟩, rfl⟩ := ih
      exact ⟨(i, !b), (compl_word A i b).symm⟩
  · rintro ⟨p, rfl⟩
    exact reachable_word A p

end TopologyByExample.ClosureComplementWords
