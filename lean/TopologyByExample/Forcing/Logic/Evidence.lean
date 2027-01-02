/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingSets

/-!
# What counts as evidence at a condition

A positive answer can be used as it stands. To use a negative answer
one usually wants names for a counterexample. The two directions can
have very different costs. Finding a counterexample may involve
constructing objects, while checking one may only need uniqueness.
The name for the natural numbers is a shared parameter.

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

open Internal Topology

/-- A presentation of a forced sentence by local witnesses. -/
structure Evidence (S : NameModel P) (φ : ZFFormula) where
  /-- Data available at a condition, given a name for ω. -/
  atName : P.Condition → S.Name → Prop
  /-- Assumptions for obtaining the data. -/
  findWith : List SetAxiom := []
  /-- Assumptions for checking the data. -/
  checkWith : List SetAxiom := []
  /-- Keep the witnesses while strengthening. -/
  mono : ∀ {p q w}, atName p w → P.le q p → atName q w
  /-- A forced answer supplies the witnesses densely. -/
  find : ∀ {p w}, S.Forces p φ → Naturals.forcing S p w →
    S.ForcesTheory p (AxiomSystem.named findWith).theory →
    P.DenseBelow p fun q => atName q w
  /-- The witnesses imply the answer at this condition. -/
  verify : ∀ {p w}, atName p w → Naturals.forcing S p w →
    S.ForcesTheory p (AxiomSystem.named checkWith).theory → S.Forces p φ

/-- A positive assertion is itself persistent evidence. -/
def Evidence.positive (S : NameModel P) (φ : ZFFormula) : S.Evidence φ where
  atName p _ := S.Forces p φ
  mono h hq := h.mono hq
  find h _ _ q hq := ⟨q, P.refl q, h.mono hq⟩
  verify h _ _ := h

/-- Most topology principles have counterexamples consisting of one
space. Finding this space requires no extra axioms once ω is given. -/
def Evidence.space (S : NameModel P) (φ : ZFFormula)
    (C : P.Condition → S.Name → S.Name → S.Name → Prop)
    (mono : ∀ {p q w X τ}, C p w X τ → P.le q p → C q w X τ)
    (find : ∀ {p w}, S.Forces p φ.not → Naturals.forcing S p w →
      P.DenseBelow p fun q => ∃ X τ, C q w X τ)
    (verify : ∀ {p w X τ}, C p w X τ → Naturals.forcing S p w →
      S.ForcesTheory p (AxiomSystem.named [.extensionality]).theory → S.Forces p φ.not) :
    S.Evidence φ.not where
  atName p w := ∃ X τ, C p w X τ
  checkWith := [.extensionality]
  mono := fun ⟨X, τ, h⟩ hq => ⟨X, τ, mono h hq⟩
  find h hw _ := find h hw
  verify := fun ⟨_, _, h⟩ => verify h

end NameModel

end TopologyByExample.Forcing
