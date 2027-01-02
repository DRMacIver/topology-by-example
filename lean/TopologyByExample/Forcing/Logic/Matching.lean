/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Switch
public import TopologyByExample.Forcing.Logic.SetDefinable

/-!
# Reversible changes indexed by a definable matching

A definable matching need not have set-sized support. To recover the old
membership relation it is enough that the same matching be definable
in the new structure. This is a genuine requirement when the support
is a proper class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- An oriented partial matching with disjoint sources and targets. -/
structure Matching {α : Type u} (R : α → α → Prop) : Prop where
  forward : ∀ {x y z}, R x y → R x z → y = z
  backward : ∀ {x y z}, R y x → R z x → y = z
  disjoint : ∀ {x y z}, R x y → R y z → False

namespace Matching

variable {α : Type u} {R : α → α → Prop} {x y z : α}

/-- Either orientation of the matching. -/
abbrev Adjacent (R : α → α → Prop) (x y : α) : Prop := R x y ∨ R y x

/-- Exchange matched points and leave unmatched points fixed. -/
def move (R : α → α → Prop) (x : α) : α := by
  classical
  exact if h : ∃ y, Adjacent R x y then h.choose else x

theorem unique (h : Matching R) (a : Adjacent R x y) (b : Adjacent R x z) : y = z := by
  rcases a with a | a <;> rcases b with b | b
  · exact h.forward a b
  · exact (h.disjoint b a).elim
  · exact (h.disjoint a b).elim
  · exact h.backward a b

theorem moved (h : Matching R) (a : Adjacent R x y) : move R x = y := by
  have k : ∃ y, Adjacent R x y := ⟨_, a⟩
  exact (dite_eq_left k).trans (h.unique k.choose_spec a)

theorem fixed (e : ¬ ∃ y, Adjacent R x y) : move R x = x := dite_eq_right e

theorem twice (h : Matching R) (x : α) : move R (move R x) = x := by
  by_cases e : ∃ y, Adjacent R x y
  · obtain ⟨y, a⟩ := e
    rw [h.moved a, h.moved a.symm]
  rw [fixed e, fixed e]

theorem cases (h : Matching R) (x : α) : move R x = x ∨ Adjacent R x (move R x) := by
  by_cases e : ∃ y, Adjacent R x y
  · obtain ⟨y, a⟩ := e
    exact .inr ((h.moved a).symm ▸ a)
  exact .inl (fixed e)

variable {L : M.Domain → M.Domain → Prop}

theorem definable (h : Matching L) (hd : M.RelDef L) : M.MapDef (move L) := by
  have he : M.RelDef fun x y => Adjacent L x y ∨ ((¬ ∃ z, Adjacent L x z) ∧ x = y) := by
    set_definable
  refine he.congr fun x y => ⟨?_, ?_⟩
  · exact fun k => k.elim h.moved (fun e => (fixed e.1).trans e.2)
  rintro rfl
  by_cases a : ∃ y, Adjacent L x y
  · obtain ⟨y, e⟩ := a
    rw [h.moved e]
    exact .inl e
  exact .inr ⟨a, (fixed a).symm⟩

/-- If the matching can still be described after exchanging the
columns, every formula can be translated in both directions. -/
def switch [M.Has .replacement] (h : Matching L) (hd : M.RelDef L)
    (recover : (M.twist (move L)).RelDef L) : Switch M where
  turn := move L
  twice := h.twice
  definable := h.definable hd
  old_mem := by
    let N := M.twist (move L)
    have hn : N.MapDef (move L) := h.definable (M := N) recover
    refine ((RelDef.mem N).post hn).congr fun x y => ?_
    change M.mem x (move L (move L y)) ↔ M.mem x y
    rw [h.twice]
  image := by
    intro _ _ _ A
    refine ((h.definable hd).image A).congr fun x => ⟨?_, ?_⟩
    · rintro ⟨y, hy, rfl⟩
      rwa [h.twice]
    exact fun hx => ⟨_, hx, h.twice x⟩

end Matching

end TopologyByExample.Forcing.MembershipModel
