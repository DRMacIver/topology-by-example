/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Lattice.Fold
public import TopologyByExample.Forcing.Cichon.Category.Simple

/-!
# Encoding and searching countable choices

At each stage of the agreement construction we will request a finite table
or a finite batch of proposals. We fix natural-number encodings and select
the first code satisfying a given predicate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.BooleanCategory

open Point

variable {B : Type u} [CompleteBooleanAlgebra B]
variable {α : Type v} [Countable α] [Nonempty α]

/-- A fixed enumeration of a countable nonempty type. -/
def unpack (α : Type v) [Countable α] [Nonempty α] : ℕ → α :=
  (exists_surjective_nat α).choose

/-- One code for each member of the enumeration. -/
def pack (x : α) : ℕ := ((exists_surjective_nat α).choose_spec x).choose

theorem unpack_pack (x : α) : unpack α (pack x) = x :=
  ((exists_surjective_nat α).choose_spec x).choose_spec

/-- Select the least code passing the test, with default code zero. -/
def select (p : α → Prop) : α := unpack α (first fun i => p (unpack α i))

theorem select_spec {p : α → Prop} (hp : ∃ a, p a) : p (select p) := by
  obtain ⟨a, ha⟩ := hp
  exact first_spec (p := fun i => p (unpack α i)) ⟨pack a, by rw [unpack_pack]; exact ha⟩

theorem readable_select {p : Point B → α → Prop}
    (h : ∀ a, Represented fun w => p w a) : Readable (fun w => select (p w)) :=
  (Readable.first (p := fun w i => p w (unpack α i)) fun _ => h _).map (unpack α)

theorem readable_sup {f : Point B → ℕ → ℕ}
    (h : ∀ i, Readable fun w => f w i) (s : Finset ℕ) :
    Readable (fun w => s.sup (f w)) := by
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sup_empty]
    exact Readable.const _
  | insert i s hi ih =>
    simp only [Finset.sup_insert]
    exact (h i).map₂ ih (· ⊔ ·)

end TopologyByExample.Forcing.BooleanCategory
