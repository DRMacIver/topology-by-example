/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NamedAxioms
public import TopologyByExample.Forcing.Logic.TheoryMaps

/-!
# Using alternate presentations of Infinity and Collection

ZF is presented with functional Replacement and the existence of the set of
natural numbers. An equivalent list includes inductive Infinity
and Collection. This lets extracted proofs request
the exact axioms their constructions use.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


namespace AxiomSystem

/-- All standard named ZF assumptions, including the two derived forms. -/
def expandedZF : AxiomSystem where
  uses
    | .extensionality | .foundation | .pairing | .union | .powerset | .omegaInfinity
    | .infinity | .separation | .collection | .replacement => True
    | _ => False

theorem expandedZF_extends : expandedZF.Extends zf := by
  rintro φ (⟨a, ha, k⟩ | h)
  · exact .inl ⟨a, by cases a <;> first | exact trivial | exact ha.elim, k⟩
  · exact h.elim

theorem zf_implies_expanded : zf.Implies expandedZF := by
  rintro φ (⟨a, ha, k⟩ | h)
  · have sub : zf.uses a ∨ withCollection.uses a := by
      cases a <;> first | exact .inl trivial | exact .inr (.inl rfl) |
        exact .inr (.inr trivial) | exact ha.elim
    rcases sub with hz | hf
    · exact .ax (.inl ⟨a, hz, k⟩)
    · exact zf_implies_withCollection _ (.inl ⟨a, hf, k⟩)
  exact h.elim

end AxiomSystem

theorem Provable.over_zf {L : List SetAxiom} {φ : ZFFormula}
    (h : Provable (AxiomSystem.named L).theory φ)
    (hs : ∀ a ∈ L, AxiomSystem.expandedZF.uses a := by
      intro a ha
      cases a <;> first | exact trivial | apply absurd ha; decide) :
    Provable AxiomSystem.zf.theory φ :=
  AxiomSystem.zf_implies_expanded.replay (h.over _ hs)

end TopologyByExample.Forcing
