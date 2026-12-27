/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.FormulaMeta.Substitution

/-!
# Definability of predicates with several parameters

The uniform forcing predicate takes the order as two set arguments
in addition to a condition and the names. The four- and five-argument rules below
specialize simultaneous substitution to the recurring shapes in a book.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

/-- A definable relation of four arguments. -/
def Def4 (V : Set ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  DefinablePred V fun ρ ↦ P (ρ 0) (ρ 1) (ρ 2) (ρ 3)

/-- A definable relation of five arguments. -/
def Def5 (V : Set ZFSet.{u})
    (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  DefinablePred V fun ρ ↦ P (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)

variable {V : Set ZFSet.{u}} {a b c d e : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Substitute definable terms into a relation with four arguments. -/
theorem Def4.app {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Def4 V P) (ha : DefTerm V a) (hb : DefTerm V b) (hc : DefTerm V c) (hd : DefTerm V d) :
    DefinablePred V fun ρ ↦ P (a ρ) (b ρ) (c ρ) (d ρ) := by
  unfold Def4 at h
  exact h.substitute (.cons ha (.cons hb (.cons hc (.last hd))))

/-- Substitute definable terms into a relation with five arguments. -/
theorem Def5.app {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Def5 V P) (ha : DefTerm V a) (hb : DefTerm V b) (hc : DefTerm V c) (hd : DefTerm V d)
    (he : DefTerm V e) : DefinablePred V fun ρ ↦ P (a ρ) (b ρ) (c ρ) (d ρ) (e ρ) := by
  unfold Def5 at h
  exact h.substitute (.cons ha (.cons hb (.cons hc (.cons hd (.last he)))))

/-- Apply the definability calculus with additional hints of arity four and five. -/
syntax "bookdef" "[" term,* "]" : tactic

open Lean in
macro_rules
| `(tactic| bookdef [$hs,*]) => do
  let alts ← hs.getElems.mapM fun h ↦ `(tactic| first
    | with_reducible apply Def4.app $h
    | with_reducible apply Def5.app $h)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| (
    try unfold Def4
    try unfold Def5
    zfdef [$hs,*]
    repeat' (($user:tactic) <;> zfdef [$hs,*])))

end TopologyByExample.Forcing.CaptureIteration
