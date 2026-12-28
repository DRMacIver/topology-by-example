/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Data.List.GetD

/-!
# Infinitary relations with finitely many arguments

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

/-- Names available as constants throughout the hierarchy. -/
abbrev Label := ℕ → Bool

/-- Queries are interpreted on finite lists. Substitution selects, permutes or
repeats arguments. Disjunctions are countable, and each quantifier prepends
one new argument. -/
inductive Query where
  | relation (i : ℕ)
  | less
  | equal
  | name (c : Label)
  | subst (l : List ℕ) (q : Query)
  | neg (q : Query)
  | conj (p q : Query)
  | any (p : ℕ → Query)
  | ex (q : Query)

/-- The variable part of a structure, with a common ambient ordered set. -/
structure Frame (T : Type) where
  /-- The domain of quantification. -/
  carrier : Set T
  /-- The atomic relations on finite assignments. -/
  rel : ℕ → List T → Prop
  /-- The interpretations of the names. -/
  label : Label → T

variable {T U : Type}

/-- Restriction keeps the interpretations of all atomic predicates. -/
def Frame.on (M : Frame T) (H : Set T) : Frame T := { M with carrier := H }

/-- All the entries of this assignment belong to the indicated set. -/
def Inside (s : Set T) (v : List T) : Prop := ∀ x ∈ v, x ∈ s

@[simp] theorem inside_nil (s : Set T) : Inside s [] := by simp [Inside]

@[simp] theorem inside_cons {s : Set T} {x : T} {v : List T} :
    Inside s (x :: v) ↔ x ∈ s ∧ Inside s v := by simp [Inside]

@[simp] theorem inside_append {s : Set T} {v w : List T} :
    Inside s (v ++ w) ↔ Inside s v ∧ Inside s w := by
  simp [Inside, or_imp, forall_and]

theorem Inside.mono {s t : Set T} {v : List T} (h : Inside s v) (hs : s ⊆ t) :
    Inside t v := fun _ hx ↦ hs (h _ hx)

/-- Ignore indices outside the assignment. -/
def select (l : List ℕ) (v : List T) : List T := l.filterMap (fun i ↦ v[i]?)

theorem Inside.select {s : Set T} {v : List T} (h : Inside s v) (l : List ℕ) :
    Inside s (select l v) := by
  intro x hx
  obtain ⟨_, _, he⟩ := List.mem_filterMap.mp hx
  exact h _ (List.mem_of_getElem? he)

theorem select_map (f : T → U) (l : List ℕ) (v : List T) :
    select l (v.map f) = (select l v).map f := by
  simp [select, List.map_filterMap]

variable [LinearOrder T]

/-- Truth of a query over a frame. -/
def Query.eval (M : Frame T) : Query → List T → Prop
  | .relation i, v => M.rel i v
  | .less, v => ∃ x y, v = [x, y] ∧ x < y
  | .equal, v => ∃ x, v = [x, x]
  | .name c, v => v = [M.label c]
  | .subst l q, v => q.eval M (select l v)
  | .neg q, v => ¬ q.eval M v
  | .conj p q, v => p.eval M v ∧ q.eval M v
  | .any p, v => ∃ i, (p i).eval M v
  | .ex q, v => ∃ x ∈ M.carrier, q.eval M (x :: v)

@[simp] theorem Query.eval_less (M : Frame T) (x y : T) :
    less.eval M [x, y] ↔ x < y := by simp [eval]

@[simp] theorem Query.eval_equal (M : Frame T) (x y : T) :
    equal.eval M [x, y] ↔ x = y := by simp [eval, eq_comm]

end TopologyByExample.Approachability
