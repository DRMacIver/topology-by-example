/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.AtomColumns

/-!
# Recognizing original labels in the changed structure

The empty code marker stays fixed. Among self-members, the only
container of the code of x is the record for x. It has exactly one
other self-member, the atom for x. This identifies a class of new
atoms and recovers their indices in the changed language.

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


/-- These definitions use only the new membership relation, with
the empty label and the two fixed tags as parameters. -/
abbrev CodeAt (N : MembershipModel.{u}) (e x c : N.Domain) : Prop :=
  ∀ y, N.mem y c ↔ y = e ∨ y = x

/-- The self-member r carries a code for x. -/
abbrev RecordAt (N : MembershipModel.{u}) (e x r : N.Domain) : Prop :=
  N.mem r r ∧ ∃ c, CodeAt N e x c ∧ N.mem c r

/-- Recover the atom for x using its accompanying record. -/
abbrev AtomAt (N : MembershipModel.{u}) (e x a : N.Domain) : Prop :=
  N.mem a a ∧ ∃ r, RecordAt N e x r ∧ a ≠ r ∧ N.mem a r

/-- An unordered pair of a tag and a code for x. -/
abbrev Tagged (N : MembershipModel.{u}) (e t x p : N.Domain) : Prop :=
  ∃ c, CodeAt N e x c ∧ ∀ y, N.mem y p ↔ y = t ∨ y = c

/-- Recognize the original tagged column of an atom or a record. -/
abbrev Recovered (N : MembershipModel.{u}) (e a b p q : N.Domain) : Prop :=
  (∃ x, AtomAt N e x p ∧ Tagged N e a x q) ∨ (∃ x, RecordAt N e x p ∧ Tagged N e b x q)

theorem eq_turn {z : M.Domain} : turn p = z ↔ p = turn z := by
  constructor <;> rintro rfl <;> first | exact matching.twice _ | exact (matching.twice _).symm

variable [M.Has .extensionality]

theorem code_iff : CodeAt (world M) M.empty x p ↔ p = code x := by
  have e : CodeAt (world M) M.empty x p ↔ turn p = code x := by
    refine ⟨fun h => ext fun y => (h y).trans (mem_upair _ _ _).symm, ?_⟩
    intro h y
    rw [mem, h]
    exact mem_upair _ _ _
  rw [e, eq_turn, code_turn]

theorem tagged_iff {t : M.Domain} :
    Tagged (world M) M.empty t x p ↔ p = turn (M.upair t (code x)) := by
  rw [← eq_turn]
  constructor
  · rintro ⟨c, hc, e⟩
    obtain rfl := code_iff.mp hc
    exact ext fun y => (e y).trans (mem_upair _ _ _).symm
  intro h
  refine ⟨_, code_iff.mpr rfl, fun y => ?_⟩
  rw [mem, h]
  exact mem_upair _ _ _

variable [M.Has .foundation]

theorem record_iff : RecordAt (world M) M.empty x p ↔ p = record x := by
  constructor
  · rintro ⟨h, c, hc, he⟩
    obtain rfl := code_iff.mp hc
    rcases self_cases (M := M) h with ⟨y, rfl⟩ | ⟨y, rfl⟩
    · exact (code_ne_atom ((self y _).mp he)).elim
    have eq := (((mem_record y _).mp he).resolve_left code_ne_record).resolve_left code_ne_atom
    exact congrArg record (code_inj eq).symm
  rintro rfl
  exact ⟨(mem_record _ _).mpr (.inl rfl), _, code_iff.mpr rfl,
    (mem_record _ _).mpr (.inr (.inr rfl))⟩

theorem atom_iff : AtomAt (world M) M.empty x p ↔ p = atom x := by
  constructor
  · rintro ⟨h, r, hr, ne, e⟩
    obtain rfl := record_iff.mp hr
    rcases ((mem_record x _).mp e).resolve_left ne with a | a
    · exact a
    rcases self_cases (M := M) h with ⟨_, k⟩ | ⟨_, k⟩
    · exact (code_ne_atom (a.symm.trans k)).elim
    · exact (code_ne_record (a.symm.trans k)).elim
  rintro rfl
  exact ⟨(self _ _).mpr rfl, _, record_iff.mpr rfl, atom_ne_record,
    (mem_record _ _).mpr (.inr (.inl rfl))⟩

theorem recovered : (world M).RelDef (links (M := M)) := by
  have hd (N : MembershipModel.{u}) (e a b : N.Domain) :
      N.RelDef (Recovered N e a b) := by set_definable
  refine (hd (world M) M.empty (tagA M) (tagR M)).congr fun p q => ?_
  have ha (x y : M.Domain) : Tagged (world M) M.empty (tagA M) x y ↔ y = former x := by
    rw [tagged_iff]
    exact iff_of_eq (congrArg (y = ·) (atom_turn x))
  have hr (x y : M.Domain) : Tagged (world M) M.empty (tagR M) x y ↔ y = entry x := by
    rw [tagged_iff]
    exact iff_of_eq (congrArg (y = ·) (record_turn x))
  simp only [Recovered, links, atom_iff, record_iff, ha, hr]

end AtomCoding

end TopologyByExample.Forcing.MembershipModel
