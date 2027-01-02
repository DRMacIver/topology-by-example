/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Reinterpret
public import TopologyByExample.Forcing.Logic.Relations

/-!
# Interchanging two membership columns

The operation leaves the objects in place and exchanges the elements
of two of them. The old and new membership relations are mutually
definable with parameters. They therefore admit exactly the same
definable subsets and relations on the common domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- A pair of objects whose roles as containers will be exchanged. -/
structure Switch (M : MembershipModel.{u}) where
  left : M.Domain
  right : M.Domain

namespace Switch

variable (s : Switch M)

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

theorem injective {x y : M.Domain} (h : s.turn x = s.turn y) : x = y :=
  (s.twice x).symm.trans ((congrArg s.turn h).trans (s.twice y))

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

theorem new_mem : M.RelDef s.model.mem :=
  (RelDef.mem M).post s.definable

theorem old_mem : s.model.RelDef M.mem := by
  let t : Switch s.model := ⟨s.left, s.right⟩
  exact ((RelDef.mem s.model).post t.definable).congr fun x y => s.mem_turn x y

theorem class_iff {P : M.Domain → Prop} : s.model.ClassDef P ↔ M.ClassDef P :=
  ⟨ClassDef.interpret s.new_mem, ClassDef.interpret s.old_mem⟩

theorem rel_iff {R : M.Domain → M.Domain → Prop} : s.model.RelDef R ↔ M.RelDef R :=
  ⟨RelDef.interpret s.new_mem, RelDef.interpret s.old_mem⟩

theorem rep_iff {P : M.Domain → Prop} : s.model.Rep P ↔ M.Rep P := by
  constructor
  · rintro ⟨a, ha⟩
    exact ⟨s.turn a, ha⟩
  · rintro ⟨a, ha⟩
    exact ⟨s.turn a, fun x => (s.mem_turn x a).trans (ha x)⟩

theorem function_iff {a : M.Domain} {F : M.Domain → M.Domain → Prop} :
    s.model.FunctionOn a F ↔ M.FunctionOn (s.turn a) F :=
  ⟨fun h => ⟨s.rel_iff.mp h.definable, h.total, h.unique⟩,
    fun h => ⟨s.rel_iff.mpr h.definable, h.total, h.unique⟩⟩

/-- Quantifying over all objects is invariant under the transposition. -/
theorem all_turn {P : M.Domain → Prop} : (∀ x, P (s.turn x)) ↔ ∀ x, P x :=
  ⟨fun h x => s.twice x ▸ h (s.turn x), fun h x => h (s.turn x)⟩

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

end Switch

end TopologyByExample.Forcing.MembershipModel
