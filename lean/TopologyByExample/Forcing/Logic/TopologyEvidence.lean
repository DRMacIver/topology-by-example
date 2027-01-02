/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Evidence
public import TopologyByExample.Forcing.Logic.SequenceRules
public import TopologyByExample.Forcing.Logic.SeparationRules
public import TopologyByExample.Forcing.Logic.OtherSpaceRules
public import TopologyByExample.Forcing.Logic.ExpansionRules
public import TopologyByExample.Forcing.Logic.ModFiniteRules
public import TopologyByExample.Forcing.Logic.MengerRules

/-!
# Uniform witnesses for the fourteen topology questions

The evidence for F includes Hartogs' ordinal, for Tr a relation on
the powerset, and for Mp the actual open sets of both subspaces.
These objects are computed in the extension.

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

/-- Use the internal first uncountable ordinal to bound the discrete set. -/
def Evidence.expansion (S : NameModel P) : S.Evidence F.formula.not where
  atName p w := ∃ κ X τ D, Hartogs.forcing S p w κ ∧ F.Counterexample.forcing S p w κ X τ D
  findWith := F.witnessAt.assumptions
  checkWith := F.Counterexample.refute.assumptions
  mono := fun ⟨κ, X, τ, D, hκ, h⟩ hq => ⟨κ, X, τ, D, hκ.mono hq, h.mono hq⟩
  find := F.forcing.witnessAt
  verify := fun ⟨_, _, _, _, hκ, h⟩ hw => h.refute hw hκ

/-- Display a relation on the internal powerset of ω. -/
def Evidence.modFinite (S : NameModel P) : S.Evidence Tr.formula.not where
  atName p w := ∃ R f, Power.forcing S p w R ∧ Tr.Counterexample.forcing S p w R f
  findWith := Tr.witnessAt.assumptions
  checkWith := Tr.Counterexample.refute.assumptions
  mono := fun ⟨R, f, hR, h⟩ hq => ⟨R, f, hR.mono hq, h.mono hq⟩
  find := Tr.forcing.witnessAt
  verify := fun ⟨_, _, hR, h⟩ hw => h.refute hw hR

/-- Both Menger factors use the same copy of Cantor space. -/
def Evidence.menger (S : NameModel P) : S.Evidence Mp.formula.not where
  atName p w := ∃ b R X τ Y σ, Two.forcing S p b ∧ FunctionSpace.forcing S p w b R ∧
    Mp.Counterexample.forcing S p w b R X τ Y σ
  findWith := Mp.witnessAt.assumptions
  checkWith := Mp.Counterexample.refute.assumptions
  mono := fun ⟨b, R, X, τ, Y, σ, hb, hR, h⟩ hq =>
    ⟨b, R, X, τ, Y, σ, hb.mono hq, hR.mono hq, h.mono hq⟩
  find := Mp.forcing.witnessAt
  verify := fun ⟨_, _, _, _, _, _, hb, hR, h⟩ hw => h.refute hw hb hR

/-- The form of counterexamples for each negative answer. -/
def counterexamples (S : NameModel P) : (c : Principle) → S.Evidence c.formula.not
  | .L => .space S L.formula (L.Counterexample.forcing S)
      L.Counterexample.forcing.mono L.forcing.find L.Counterexample.forcing.refute
  | .N => .space S N.formula (N.Counterexample.forcing S)
      N.Counterexample.forcing.mono N.forcing.find N.Counterexample.forcing.refute
  | .K => .space S K.formula (K.Counterexample.forcing S)
      K.Counterexample.forcing.mono K.forcing.find K.Counterexample.forcing.refute
  | .T => .space S T.formula (T.Counterexample.forcing S)
      T.Counterexample.forcing.mono T.forcing.find T.Counterexample.forcing.refute
  | .A => .space S A.formula (A.Counterexample.forcing S)
      A.Counterexample.forcing.mono A.forcing.find A.Counterexample.forcing.refute
  | .B => .space S B.formula (B.Counterexample.forcing S)
      B.Counterexample.forcing.mono B.forcing.find B.Counterexample.forcing.refute
  | .J => .space S J.formula (J.Counterexample.forcing S)
      J.Counterexample.forcing.mono J.forcing.find J.Counterexample.forcing.refute
  | .V => .space S V.formula (V.Counterexample.forcing S)
      V.Counterexample.forcing.mono V.forcing.find V.Counterexample.forcing.refute
  | .I => .space S I.formula (I.Counterexample.forcing S)
      I.Counterexample.forcing.mono I.forcing.find I.Counterexample.forcing.refute
  | .Hp => .space S Hp.formula (Hp.Counterexample.forcing S)
      Hp.Counterexample.forcing.mono Hp.forcing.find Hp.Counterexample.forcing.refute
  | .Al => .space S Al.formula (Al.Counterexample.forcing S)
      Al.Counterexample.forcing.mono Al.forcing.find Al.Counterexample.forcing.refute
  | .F => .expansion S
  | .Tr => .modFinite S
  | .Mp => .menger S

/-- The data to be extracted from an answer of either sign. -/
def evidence (S : NameModel P) : (t : Test) → S.Evidence t.formula
  | .yes c => .positive S c.formula
  | .no c => S.counterexamples c

/-- A positive assertion or explicit local witnesses to a negative one. -/
def Shows (S : NameModel P) (p : P.Condition) (w : S.Name) (t : Test) : Prop :=
  (S.evidence t).atName p w

theorem Shows.mono {w : S.Name} {t : Test} (h : S.Shows p w t) (hq : P.le q p) :
    S.Shows q w t := (S.evidence t).mono h hq

end NameModel

end TopologyByExample.Forcing
