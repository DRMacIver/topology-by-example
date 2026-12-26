/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Connectives

/-!
# Signed questions about one generic extension

Each question has its own formula, a ground environment of names and
a requested sign. Negative requests are represented by the Boolean
complement, so the forcing condition must force the negation. Every
question is evaluated in the same extension by the same generic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
  {p : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A signed question in the original forcing language. The parameter
environment can differ from one question to the next. -/
structure Request (P : ForcingPoset M) where
  /-- The requested truth value. -/
  sign : Bool
  /-- The formula before taking account of its sign. -/
  formula : ZFFormula
  /-- A separate name for each variable. -/
  env : ℕ → ZFSet.{u}
  /-- Each name belongs to the common ground. -/
  mem : ∀ n, env n ∈ M
  /-- The names use the common poset. -/
  name : ∀ n, IsName P.P (env n)

namespace Request

variable (r : Request P)

/-- A negative answer asks to force a negation. -/
def signed : ZFFormula := if r.sign then r.formula else .not r.formula

/-- Ask for the opposite answer on the very same parameters. -/
def flip : Request P := {r with sign := !r.sign}

/-- Evaluate the requested sign at one particular filter. -/
def Holds (G : Set ZFSet.{u}) : Prop :=
  if r.sign then Realize (genericExtension M P.P G) r.formula (val G ∘ r.env)
  else ¬ Realize (genericExtension M P.P G) r.formula (val G ∘ r.env)

theorem holds_iff :
    r.Holds G ↔ Realize (genericExtension M P.P G) r.signed (val G ∘ r.env) := by
  unfold Holds signed
  split <;> rfl

theorem flip_holds : r.flip.Holds G ↔ ¬ r.Holds G := by
  cases hs : r.sign <;> simp [Holds, flip, hs]

/-- Boolean truth value of the signed formula. -/
def value : P.completion := P.truthValue r.signed r.mem

theorem value_eq :
    r.value = if r.sign then P.truthValue r.formula r.mem
      else (P.truthValue r.formula r.mem)ᶜ := by
  unfold value signed
  split
  · rfl
  exact P.truthValue_not r.formula r.mem

theorem flip_value : r.flip.value = r.valueᶜ := by
  rw [value_eq, value_eq]
  cases hs : r.sign <;> simp [flip, hs]

theorem le_value_iff (hp : p ∈ P.P) :
    P.atCondition hp ≤ r.value ↔ Forces P r.signed p r.env :=
  P.atCondition_le_truthValue r.signed r.mem hp

theorem point_value (hg : IsGeneric P G) : hg.point r.value ↔ r.Holds G :=
  (P.point_truthValue r.signed r.mem r.name hg).trans r.holds_iff.symm

end Request

end TopologyByExample.Forcing.Joint
