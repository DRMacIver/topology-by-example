/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.AtomCodes
public import TopologyByExample.Forcing.Logic.Matching

/-!
# A matching for every object at once

The two targets of each exchange are the singleton and the three-element
set holding the record. Only source columns contain one of the fixed tags.
The record has a unique member containing the empty set.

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

/-- The record of x contains itself, the atom and a fixed code of x. -/
abbrev entry (x : M.Domain) := M.insert (record x) (M.upair (atom x) (code x))

theorem mem_entry : y ∈ entry x ↔ y = record x ∨ y = atom x ∨ y = code x :=
  mem_insert.trans (or_congr Iff.rfl (mem_upair _ _ _))

theorem entry_ne_single : entry x ≠ M.single y := by
  intro e
  have h (p) := (mem_entry (x := x) (y := p)).symm.trans (e ▸ mem_single y p)
  exact atom_ne_record (((h _).mp (.inr (.inl rfl))).trans ((h _).mp (.inl rfl)).symm)

theorem entry_inj (e : entry x = entry y) : x = y := by
  have h : code x ∈ entry y :=
    e ▸ (show code x ∈ entry x from mem_entry.mpr (.inr (.inr rfl)))
  exact code_inj (((mem_entry.mp h).resolve_left code_ne_record).resolve_left code_ne_atom)

theorem empty_not_entry : M.empty ∉ entry x := by
  intro h
  rcases mem_entry.mp h with e | e | e
  · exact record_ne_empty e.symm
  · exact atom_ne_empty e.symm
  · exact code_ne_empty e.symm

omit [M.Has .union] in
theorem empty_not_former : M.empty ∉ former x :=
  fun h => atom_ne_empty ((mem_single _ _).mp h).symm

/-- The directed pairs of labels to exchange. -/
abbrev links (p q : M.Domain) : Prop :=
  (∃ x, p = atom x ∧ q = former x) ∨ (∃ x, p = record x ∧ q = entry x)

theorem links_source (h : links p q) : tagA M ∈ p ∨ tagR M ∈ p := by
  rcases h with ⟨x, rfl, _⟩ | ⟨x, rfl, _⟩
  · exact .inl ((mem_upair _ _ _).mpr (.inl rfl))
  exact .inr ((mem_upair _ _ _).mpr (.inl rfl))

theorem links_target (h : links p q) : tagA M ∉ q ∧ tagR M ∉ q := by
  rcases h with ⟨x, _, rfl⟩ | ⟨x, _, rfl⟩
  · exact ⟨fun e => atom_ne_single ((mem_single _ _).mp e).symm,
      fun e => atom_ne_single ((mem_single _ _).mp e).symm⟩
  constructor
  · intro e
    rcases mem_entry.mp e with he | he | he
    · exact record_ne_single he.symm
    · exact atom_ne_single he.symm
    · exact code_ne_tagA he.symm
  · intro e
    rcases mem_entry.mp e with he | he | he
    · exact record_ne_single he.symm
    · exact atom_ne_single he.symm
    · exact code_ne_tagR he.symm

theorem matching : Matching (links (M := M)) where
  forward := by
    rintro _ _ _ (⟨x, rfl, rfl⟩ | ⟨x, rfl, rfl⟩) (⟨y, e, rfl⟩ | ⟨y, e, rfl⟩)
    · exact congrArg former (atom_inj e)
    · exact (atom_ne_record e).elim
    · exact (atom_ne_record e.symm).elim
    · exact congrArg entry (record_inj e)
  backward := by
    rintro _ _ _ (⟨x, rfl, rfl⟩ | ⟨x, rfl, rfl⟩) (⟨y, rfl, e⟩ | ⟨y, rfl, e⟩)
    · exact single_injective e
    · exact (entry_ne_single e.symm).elim
    · exact (entry_ne_single e).elim
    · exact congrArg record (entry_inj e)
  disjoint := fun h k => (links_source k).elim (links_target h).1 (links_target h).2

theorem definable [M.Has .extensionality] : M.RelDef links := by set_definable

end AtomCoding

end TopologyByExample.Forcing.MembershipModel
