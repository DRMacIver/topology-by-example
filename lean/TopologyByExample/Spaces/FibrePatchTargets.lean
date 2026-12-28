/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchSchedule
public import TopologyByExample.Spaces.FibrePatchAnnuli

/-!
# Branches at scheduled points

Every target carries one branch, and every label at the auxiliary
code carries a branch with children on the fixed dense sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Function TopologicalSpace BernsteinRecursion

/-- An active target, either one of the two sides or a specified
label in the extra fibre of the stage. -/
abbrev Address (Y : Type) := Index × (Bool ⊕ Y)

/-- Position occupied by the target of an address. -/
def position {Y : Type} (s : Bool ⊕ Y) : Place :=
  Sum.elim Sum.inl (fun _ ↦ .inr false) s

variable (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] [Countable Y] [Nontrivial Y]

/-- The point at an address. -/
def active (z : Address Y) : Point Y :=
  (placed Y z.1 (position z.2), Sum.elim (listing Y z.1).label id z.2)

theorem active_inj : Injective (active Y) := by
  rintro ⟨d, i⟩ ⟨e, j⟩ h
  obtain rfl : d = e := same_stage Y (congrArg Prod.fst h)
  have he := congrArg Prod.fst h
  have hp := (schedule Y d).1
  cases i with
  | inl b =>
    cases j with
    | inl c =>
      cases b <;> cases c
      · rfl
      · exact (hp.distinct h).elim
      · exact (hp.distinct h.symm).elim
      · rfl
    | inr => exact (hp.apart b false he).elim
  | inr y =>
    cases j with
    | inl b => exact (hp.apart b false he.symm).elim
    | inr z =>
      obtain rfl : y = z := congrArg Prod.snd h
      rfl

theorem fresh (d : Index) (n i : ℕ) (b : Bool) :
    ((listing Y d).row n i b).1 ≠ placed Y d (.inl b) :=
  fun h ↦ (lt_irrefl d) (earlier Y n i b h)

theorem at_targets (d : Index) :
    ∃ (i : ℕ → ℕ) (q : Bool → Branch Y),
      ∀ b, (q b).At (active Y (d, .inl b)) ∧ ∀ n, (q b).child n = (listing Y d).row n (i n) b :=
  branches (listing Y d).near (schedule Y d).1.target (fresh Y d)

/-- The attached branch at each address. -/
def selected (z : Address Y) : Branch Y :=
  Sum.elim (at_targets Y z.1).choose_spec.choose
    (fun y ↦ (auxiliary (missed Y z.1 (.inr false)) y).choose) z.2

theorem selected_target (d : Index) (b : Bool) :
    (selected Y (d, .inl b)).At (active Y (d, .inl b)) ∧ ∀ n,
      (selected Y (d, .inl b)).child n = (listing Y d).row n ((at_targets Y d).choose n) b :=
  (at_targets Y d).choose_spec.choose_spec b

theorem selected_aux (d : Index) (y : Y) :
    (selected Y (d, .inr y)).At (active Y (d, .inr y)) ∧
      ∀ n, ∃ i, (selected Y (d, .inr y)).child n = (dense i, y) :=
  (auxiliary (missed Y d (.inr false)) y).choose_spec

theorem selected_valid (z : Address Y) : (selected Y z).At (active Y z) := by
  rcases z with ⟨d, b | y⟩
  · exact (selected_target Y d b).1
  exact (selected_aux Y d y).1

end TopologyByExample.FibrePatches
