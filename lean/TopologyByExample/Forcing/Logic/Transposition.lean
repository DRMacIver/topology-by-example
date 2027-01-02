/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Switch

/-!
# Interchanging two membership columns

For the transposition of two labels the old relation remains
definable with the same parameters. Taking images only requires a
finite change to the original set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- A pair of objects whose roles as containers will be exchanged. -/
structure Transposition (M : MembershipModel.{u}) where
  /-- First container of the transposition. -/
  left : M.Domain
  /-- Second container of the transposition. -/
  right : M.Domain

namespace Transposition

variable (s : Transposition M)

/-- The transposition, also allowed to be trivial. -/
def turn (x : M.Domain) : M.Domain := by
  classical
  exact if x = s.left then s.right else if x = s.right then s.left else x

theorem turn_left : s.turn s.left = s.right := by simp [turn]

theorem turn_right : s.turn s.right = s.left := by
  by_cases h : s.right = s.left <;> simp [turn, h]

theorem fixed {x : M.Domain} (ha : x ≠ s.left) (hb : x ≠ s.right) : s.turn x = x := by
  simp [turn, ha, hb]

theorem twice (x : M.Domain) : s.turn (s.turn x) = x := by
  by_cases h : x = s.left
  · rw [h, turn_left, turn_right]
  by_cases k : x = s.right
  · rw [k, turn_right, turn_left]
  rw [s.fixed h k, s.fixed h k]

/-- The changed membership structure. -/
abbrev model : MembershipModel.{u} := M.twist s.turn

theorem mem (x a : M.Domain) : s.model.mem x a ↔ M.mem x (s.turn a) := Iff.rfl

theorem mem_turn (x a : M.Domain) : s.model.mem x (s.turn a) ↔ M.mem x a := by
  rw [s.mem, s.twice]

theorem definable : M.RelDef fun x y => s.turn x = y := by
  have hd : M.RelDef fun x y =>
      (x = s.left ∧ s.right = y) ∨ (x = s.right ∧ s.left = y) ∨
      (¬ x = s.left ∧ ¬ x = s.right ∧ x = y) :=
    ((Form.eq .fst (.param s.left)).and (Form.eq (.param s.right) .snd)).or
      (((Form.eq .fst (.param s.right)).and (Form.eq (.param s.left) .snd)).or
        ((Form.eq .fst (.param s.left)).not.and
          ((Form.eq .fst (.param s.right)).not.and (Form.eq .fst .snd))))
  refine hd.congr fun x y => ?_
  constructor
  · rintro (⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨h, k, rfl⟩)
    · exact s.turn_left.trans h
    · exact s.turn_right.trans h
    · exact s.fixed h k
  · rintro rfl
    by_cases h : x = s.left
    · exact .inl ⟨h, h ▸ s.turn_left.symm⟩
    by_cases k : x = s.right
    · exact .inr (.inl ⟨k, k ▸ s.turn_right.symm⟩)
    exact .inr (.inr ⟨h, k, (s.fixed h k).symm⟩)

theorem old_mem : s.model.RelDef M.mem := by
  let t : Transposition s.model := ⟨s.left, s.right⟩
  exact ((RelDef.mem s.model).post t.definable).congr fun x y => s.mem_turn x y

variable [M.Has .pairing] [M.Has .union] [M.Has .separation]

/-- Finite changes of a set are sets. No Replacement is required. -/
theorem image (a : M.Domain) : M.Rep (fun x => M.mem (s.turn x) a) := by
  obtain ⟨b, hb⟩ := binary_union a (M.upair s.left s.right)
  have hd := ((RelDef.mem M).pre s.definable).right a
  refine (separate b hd).congr fun x => ⟨And.right, fun h => ⟨(hb x).mpr ?_, h⟩⟩
  by_cases hp : x = s.left ∨ x = s.right
  · exact .inr ((mem_upair _ _ x).mpr hp)
  rw [s.fixed (fun e => hp (.inl e)) (fun e => hp (.inr e))] at h
  exact .inl h

/-- The reversible change associated with a transposition. -/
def asSwitch : Switch M :=
  ⟨s.turn, s.twice, s.definable, s.old_mem, fun {_ _ _} => s.image⟩

end Transposition

end TopologyByExample.Forcing.MembershipModel
