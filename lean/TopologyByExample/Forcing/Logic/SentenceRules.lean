/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Structure

/-!
# Combining closed membership statements

Use truth of the individual sentences to prove an implication or
equivalence in the membership language. The closedness conditions
keep the two directions valid for arbitrary structures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


theorem holds_imp (M : MembershipModel.{u}) (p q : ZFFormula)
    (hp : p.IsSentence := by rfl) :
    M.Holds (p.imp q) ↔ (M.Holds p → M.Holds q) := by
  constructor
  · exact fun h t ρ => (M.eval_imp _ _ ρ).mp (h ρ) (t ρ)
  · intro h ρ
    exact (M.eval_imp _ _ ρ).mpr fun t => h ((M.holds_iff hp ρ).mpr t) ρ

theorem holds_equiv (M : MembershipModel.{u}) (p q : ZFFormula)
    (hp : p.IsSentence := by rfl) (hq : q.IsSentence := by rfl) :
    M.Holds (p.iff q) ↔ (M.Holds p ↔ M.Holds q) := by
  rw [ZFFormula.iff, M.holds_and, M.holds_imp p q hp, M.holds_imp q p hq]
  exact ⟨fun h => ⟨h.1, h.2⟩, fun h => ⟨h.mp, h.mpr⟩⟩

end TopologyByExample.Forcing.MembershipModel
