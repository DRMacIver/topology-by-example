/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ExpandedZF
public import TopologyByExample.Forcing.Logic.ForcingTheorem

/-!
# Applying a law under a larger forced theory

A proof at a condition can use a theorem verified over a
smaller list of assumptions. Literal inclusions between standard
fragments can usually be discharged by reduction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

theorem empty_background (S : NameModel P) (p : P.Condition) :
    S.ForcesTheory p (AxiomSystem.named []).theory := by
  rintro ψ (⟨a, ha, _⟩ | ha)
  · exact (List.not_mem_nil ha).elim
  exact ha.elim

theorem ForcesTheory.named {T : AxiomSystem} {L : List SetAxiom}
    (h : S.ForcesTheory p T.theory) (hs : ∀ a ∈ L, T.uses a := by
      intro a ha
      cases a <;> first | exact trivial | apply absurd ha; decide) :
    S.ForcesTheory p (AxiomSystem.named L).theory :=
  h.implies (AxiomSystem.extends_named hs).implies

/-- A proof using e.g. functional Replacement or inductive Infinity
can be used with TBE's presentation of ZF as well. -/
theorem ForcesTheory.from_zf {L : List SetAxiom}
    (h : S.ForcesTheory p AxiomSystem.zf.theory)
    (hs : ∀ a ∈ L, AxiomSystem.expandedZF.uses a := by
      intro a ha
      cases a <;> first | exact trivial | apply absurd ha; decide) :
    S.ForcesTheory p (AxiomSystem.named L).theory :=
  (h.implies AxiomSystem.zf_implies_expanded).named hs

end NameModel

end TopologyByExample.Forcing
