/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Answers
public import TopologyByExample.Forcing.Logic.TheoryMaps

/-!
# Transport of sentences under the nonregular switch

A stable sentence keeps its truth value in a particular
construction that destroys Foundation. This can transfer a model
or refute derivability. It does not justify removing Foundation
from an arbitrary proof of that sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open MembershipModel Internal

/-- A sentence invariant under the nonregular relabeling in this universe. -/
structure SwitchInvariant (φ : ZFFormula) : Prop where
  /-- There are no parameters. -/
  closed : φ.IsSentence
  /-- The particular switch must preserve the assertion in both directions. -/
  transfer : ∀ {M : MembershipModel.{u}} [M.Has .extensionality] [M.Has .pairing]
    [M.Has .union] [M.Has .powerset] [M.Has .separation] [M.Has .infinity]
    {s : Switch M} {w : M.Domain}, s.Nonregular w → (s.model.Holds φ ↔ M.Holds φ)

namespace SwitchInvariant

variable {p q : ZFFormula}

theorem neg (h : SwitchInvariant.{u} p) : SwitchInvariant.{u} p.not := by
  refine ⟨h.closed, ?_⟩
  intro M _ _ _ _ _ _ s w hs
  rw [holds_not _ h.closed, holds_not _ h.closed, h.transfer hs]

theorem conj (h : SwitchInvariant.{u} p) (k : SwitchInvariant.{u} q) :
    SwitchInvariant.{u} (p.and q) := by
  refine ⟨?_, ?_⟩
  · change max p.freeBound q.freeBound = 0
    rw [show p.freeBound = 0 from h.closed, show q.freeBound = 0 from k.closed]
    rfl
  intro M _ _ _ _ _ _ s w hs
  rw [holds_and, holds_and, h.transfer hs, k.transfer hs]

theorem principle (c : Principle) : SwitchInvariant.{u} c.formula :=
  ⟨c.closed, fun h => h.sameProfile.sentence c⟩

theorem choice (c : ChoiceQuestion) : SwitchInvariant.{u} c.formula :=
  ⟨c.closed, fun h => c.agrees h.sameProfile.axioms⟩

/-- Preserve an extra question in addition to all fourteen properties. -/
theorem model (h : SwitchInvariant.{u} p) {M : MembershipModel.{u}}
    (hm : M.Models AxiomSystem.zf.theory) (b : Bool) :
    ∃ N : MembershipModel.{u}, N.Models (AxiomSystem.regularity b).theory ∧
      N.SameProfile M ∧ (N.Holds p ↔ M.Holds p) := by
  obtain ⟨N, hn, _, he⟩ := hm.regularity_preserving b
    (P := fun N => N.SameProfile M ∧ (N.Holds p ↔ M.Holds p)) ⟨.refl M, Iff.rfl⟩ (by
      intro _ _ _ _ _ _ s w hs
      exact ⟨hs.sameProfile, h.transfer hs⟩)
  exact ⟨N, hn, he⟩

/-- A proof under a failure of Foundation also holds in ZF for
this particular class of sentences. -/
theorem recover (h : SwitchInvariant.{0} p) (b : Bool)
    (hp : Provable (AxiomSystem.regularity b).theory p) :
    Provable AxiomSystem.zf.theory p := by
  apply AxiomSystem.prove
  intro M hm
  obtain ⟨N, hn, _, he⟩ := h.model hm b
  exact he.mp (hn.sound hp)

theorem independent (h : SwitchInvariant.{0} p) (b : Bool)
    (hp : AxiomSystem.zf.Independent p) :
    (AxiomSystem.regularity b).Independent p :=
  ⟨fun e => hp.1 (h.recover b e), fun e => hp.2 (h.neg.recover b e)⟩

end SwitchInvariant

end TopologyByExample.Forcing
