/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Reinterpret
public import TopologyByExample.Forcing.Logic.Relations

/-!
# Changing membership by an involution

An involution exchanges columns of the membership relation. We require
definability in both structures, and images of sets in the original
structure. A transposition is one example. Infinitely many disjoint
transpositions may also satisfy these conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- A reversible, definable change of the container of each object. -/
structure Switch (M : MembershipModel.{u}) where
  /-- The new elements of a are the original elements of turn a. -/
  turn : M.Domain → M.Domain
  /-- The same operation reverses the change. -/
  twice : ∀ a, turn (turn a) = a
  /-- The forward change is definable with parameters. -/
  definable : M.MapDef turn
  /-- Recover old membership in the new language. -/
  old_mem : (M.twist turn).RelDef M.mem
  /-- Images are sets, including for a switch with unbounded support. -/
  image : ∀ [M.Has .pairing] [M.Has .union] [M.Has .separation] (a : M.Domain),
    M.Rep (fun x => M.mem (turn x) a)

namespace Switch

variable (s : Switch M)

theorem injective {x y : M.Domain} (h : s.turn x = s.turn y) : x = y :=
  (s.twice x).symm.trans ((congrArg s.turn h).trans (s.twice y))

/-- The changed membership structure. -/
abbrev model : MembershipModel.{u} := M.twist s.turn

theorem mem (x a : M.Domain) : s.model.mem x a ↔ M.mem x (s.turn a) := Iff.rfl

theorem mem_turn (x a : M.Domain) : s.model.mem x (s.turn a) ↔ M.mem x a := by
  rw [s.mem, s.twice]

theorem new_mem : M.RelDef s.model.mem :=
  (RelDef.mem M).post s.definable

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

/-- Quantifying over all objects is invariant under the involution. -/
theorem all_turn {P : M.Domain → Prop} : (∀ x, P (s.turn x)) ↔ ∀ x, P x :=
  ⟨fun h x => s.twice x ▸ h (s.turn x), fun h x => h (s.turn x)⟩

end Switch

end TopologyByExample.Forcing.MembershipModel
