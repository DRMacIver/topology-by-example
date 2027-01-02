/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.AtomMatching
public import TopologyByExample.Forcing.Logic.WellFoundedSets

/-!
# What membership looks like after exchanging the labels

An untouched column has the old elements. The labels of the two
sources are exactly the new self-members if the original model had
none. This observation will let us recover the whole matching.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace AtomCoding

variable [M.Has .pairing] [M.Has .separation]
variable {x y z p q r : M.Domain}
variable [M.Has .union]


/-- Exchange endpoints of the matching and fix all other columns. -/
abbrev turn (x : M.Domain) := Matching.move links x

/-- The membership structure obtained by permuting those columns. -/
abbrev world (M : MembershipModel.{u}) [M.Has .pairing] [M.Has .separation] [M.Has .union] :=
  M.twist (turn (M := M))

theorem mem (p q : M.Domain) : (world M).mem p q ↔ p ∈ turn q := Iff.rfl

theorem atom_turn (x : M.Domain) : turn (atom x) = former x :=
  matching.moved (.inl (.inl ⟨x, rfl, rfl⟩))

theorem record_turn (x : M.Domain) : turn (record x) = entry x :=
  matching.moved (.inl (.inr ⟨x, rfl, rfl⟩))

theorem former_turn (x : M.Domain) : turn (former x) = atom x :=
  matching.moved (.inr (.inl ⟨x, rfl, rfl⟩))

theorem entry_turn (x : M.Domain) : turn (entry x) = record x :=
  matching.moved (.inr (.inr ⟨x, rfl, rfl⟩))

theorem self (x p : M.Domain) : (world M).mem p (atom (M := M) x) ↔ p = atom x := by
  rw [mem, atom_turn]
  exact mem_single _ _

theorem mem_record (x p : M.Domain) :
    (world M).mem p (record (M := M) x) ↔ p = record x ∨ p = atom x ∨ p = code x := by
  rw [mem, record_turn]
  exact mem_entry

theorem support (h : turn p ≠ p) :
    (∃ x, p = atom x) ∨ (∃ x, p = record x) ∨ (∃ x, p = former x) ∨ (∃ x, p = entry x) := by
  rcases (matching.cases p).resolve_left h with
    (⟨x, e, _⟩ | ⟨x, e, _⟩) | (⟨x, _, e⟩ | ⟨x, _, e⟩)
  · exact .inl ⟨x, e⟩
  · exact .inr (.inl ⟨x, e⟩)
  · exact .inr (.inr (.inl ⟨x, e⟩))
  · exact .inr (.inr (.inr ⟨x, e⟩))

theorem code_turn (x : M.Domain) : turn (code x) = code x := by
  apply Classical.byContradiction
  intro h
  have e := empty_code x
  rcases support h with ⟨_, he⟩ | ⟨_, he⟩ | ⟨_, he⟩ | ⟨_, he⟩ <;> rw [he] at e
  · exact empty_not_atom e
  · exact empty_not_record e
  · exact empty_not_former e
  · exact empty_not_entry e

omit [M.Has .union] [M.Has .separation] in
theorem irreflexive [M.Has .foundation] (x : M.Domain) : x ∉ x := by
  have e : x ∈ M.single x := (mem_single _ _).mpr rfl
  obtain ⟨y, hy, hn⟩ := wellFoundedOn_of_foundation (M.single x)
    _ (subset_refl _) ⟨x, e⟩
  obtain rfl := (mem_single _ _).mp hy
  exact hn _ e

theorem self_cases [M.Has .foundation] (h : (world M).mem p p) :
    (∃ x, p = atom x) ∨ (∃ x, p = record x) := by
  rw [mem] at h
  have ne : turn p ≠ p := by
    intro e
    rw [e] at h
    exact irreflexive p h
  rcases support ne with ha | hr | ⟨x, rfl⟩ | ⟨x, rfl⟩
  · exact .inl ha
  · exact .inr hr
  · rw [former_turn] at h
    rcases (mem_upair _ _ _).mp h with e | e
    · exact (atom_ne_single (single_injective e)).elim
    · exact (empty_not_former (e.symm ▸ empty_code x)).elim
  · rw [entry_turn] at h
    rcases (mem_upair _ _ _).mp h with e | e
    · exact (entry_ne_single e).elim
    · exact (empty_not_entry (e.symm ▸ empty_code x)).elim

end AtomCoding

end TopologyByExample.Forcing.MembershipModel
