/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Completeness
public import TopologyByExample.Forcing.Logic.Fragments

/-!
# Finite lists of named assumptions

This presentation is useful for proofs extracted from
theorems with individual model assumptions. A list may include
an entire schema, even when a proof uses only finitely many
of its instances.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


/-- The theory with the displayed named axioms and no additional sentences. -/
def AxiomSystem.named (L : List SetAxiom) : AxiomSystem where
  uses a := a ∈ L

theorem AxiomSystem.extends_named {S : AxiomSystem} {L : List SetAxiom}
    (h : ∀ a ∈ L, S.uses a) : S.Extends (named L) := by
  rintro φ (⟨a, ha, he⟩ | he)
  · exact .inl ⟨a, h a ha, he⟩
  exact he.elim

/-- Replay an extracted law in any presentation containing its named assumptions. -/
theorem Provable.over {L : List SetAxiom} {φ : ZFFormula}
    (h : Provable (AxiomSystem.named L).theory φ) (T : AxiomSystem)
    (hs : ∀ a ∈ L, T.uses a := by
      intro a ha
      cases a <;> first | exact trivial | exact of_decide_eq_true rfl | apply absurd ha; decide) :
    Provable T.theory φ :=
  h.mono (AxiomSystem.extends_named hs)

theorem MembershipModel.Models.named_has {M : MembershipModel.{u}} {L : List SetAxiom}
    (h : M.Models (AxiomSystem.named L).theory) (a : SetAxiom) (ha : a ∈ L) : M.Has a :=
  h.has a ha

end TopologyByExample.Forcing
