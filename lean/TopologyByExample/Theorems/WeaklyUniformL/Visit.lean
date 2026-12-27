/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Plan

/-!
# One step of the incidence construction

At a visit include a whole answer if possible. A second visit to the
same cut can never add another answer after the first success.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

namespace Agenda

variable {b : Stage} (l : Agenda b) (u : Rules) (r : Rows)

/-- A proposed extension must also respect every current prohibition. -/
def Legal (n : ℕ) (s t : Set Label) : Prop :=
  u.Candidate r (l.visit n) s t ∧ Disjoint (t \ s) (l.ban u r n)

/-- A step either does nothing or makes a legal extension, in which case
the visit succeeds for the first time. -/
def Moves (n : ℕ) (s t : Set Label) : Prop :=
  (t = s ∨ (¬u.Hit (l.visit n) s ∧ ∃ p, l.Legal u r n s p ∧ t = s ∪ p)) ∧
    ∀ p, l.Legal u r n s p → u.Hit (l.visit n) t

theorem can_move (n : ℕ) (s : Set Label) : ∃ t, l.Moves u r n s t := by
  by_cases h : u.Hit (l.visit n) s
  · exact ⟨s, Or.inl rfl, fun _ _ ↦ h⟩
  by_cases he : ∃ p, l.Legal u r n s p
  · obtain ⟨p, hp⟩ := he
    exact ⟨s ∪ p, Or.inr ⟨h, p, hp, rfl⟩, fun _ _ ↦
      ⟨p, hp.1.answer, hp.1.nonempty, subset_union_right⟩⟩
  exact ⟨s, Or.inl rfl, fun p hp ↦ (he ⟨p, hp⟩).elim⟩

/-- The finite sets obtained by carrying out these visits in order. -/
def state : ℕ → Set Label
  | 0 => ∅
  | n + 1 => (l.can_move u r n (state n)).choose

theorem moves (n : ℕ) :
    l.Moves u r n (l.state u r n) (l.state u r (n + 1)) := by
  rw [state]
  exact (l.can_move u r n _).choose_spec

theorem increases : Monotone (l.state u r) := by
  apply monotone_nat_of_le_succ
  intro n
  rcases (l.moves u r n).1 with he | ⟨_, p, _, he⟩
  · exact le_of_eq he.symm
  rw [he]
  exact subset_union_left

theorem state_spec (n : ℕ) :
    (l.state u r n).Finite ∧ l.state u r n ⊆ below b ∧ u.Valid r (l.state u r n) := by
  induction n with
  | zero =>
    rw [state]
    exact ⟨finite_empty, empty_subset _, Valid.empty⟩
  | succ n ih =>
    rcases (l.moves u r n).1 with he | ⟨_, p, hp, he⟩
    · exact he.symm ▸ ih
    rw [he]
    exact ⟨ih.1.union hp.1.finite, union_subset ih.2.1
      (hp.1.small.trans (below_mono (l.bound n))), hp.1.valid⟩

theorem new_mem {n : ℕ} {p : Label} (h : p ∈ l.state u r (n + 1))
    (h' : p ∉ l.state u r n) :
    p ∉ l.ban u r n ∧ ¬u.Hit (l.visit n) (l.state u r n) ∧
      u.Hit (l.visit n) (l.state u r (n + 1)) := by
  rcases (l.moves u r n).1 with he | ⟨hno, t, ht, he⟩
  · exact (h' (he ▸ h)).elim
  rw [he] at h
  exact ⟨Set.disjoint_left.mp ht.2 ⟨h.resolve_left h', h'⟩, hno,
    (l.moves u r n).2 t ht⟩

end Agenda

end Rules

end TopologyByExample.WeaklyUniformL
