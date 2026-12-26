/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureIteration.Terms

/-!
# Definability of predicates with several parameters

The uniform forcing predicate takes the order as two set arguments
in addition to a condition and the names. To substitute terms into
such predicates we extend the definability calculus to arities four
and five.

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
  have h' : DefinablePred V fun ρ ↦ ∃ w ∈ V, w = a ρ ∧ ∃ x ∈ V, x = b ρ ∧
      ∃ y ∈ V, y = c ρ ∧ ∃ z ∈ V, z = d ρ ∧ P w x y z := by
    refine DefinablePred.ex' (ha.graph.and (DefinablePred.ex' (hb.shift.graph.and
      (DefinablePred.ex' (hc.shift.shift.graph.and (DefinablePred.ex'
        (hd.shift.shift.shift.graph.and ?_)))))))
    exact (h.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  refine h'.of_iff fun ρ hρ ↦ ⟨?_, fun hp ↦ ⟨_, ha.mem ρ hρ, rfl, _, hb.mem ρ hρ, rfl,
    _, hc.mem ρ hρ, rfl, _, hd.mem ρ hρ, rfl, hp⟩⟩
  rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, hp⟩
  exact hp

/-- Substitute definable terms into a relation with five arguments. -/
theorem Def5.app {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Def5 V P) (ha : DefTerm V a) (hb : DefTerm V b) (hc : DefTerm V c) (hd : DefTerm V d)
    (he : DefTerm V e) : DefinablePred V fun ρ ↦ P (a ρ) (b ρ) (c ρ) (d ρ) (e ρ) := by
  unfold Def5 at h
  have h' : DefinablePred V fun ρ ↦ ∃ v ∈ V, v = a ρ ∧ ∃ w ∈ V, w = b ρ ∧ ∃ x ∈ V, x = c ρ ∧
      ∃ y ∈ V, y = d ρ ∧ ∃ z ∈ V, z = e ρ ∧ P v w x y z := by
    refine DefinablePred.ex' (ha.graph.and (DefinablePred.ex' (hb.shift.graph.and
      (DefinablePred.ex' (hc.shift.shift.graph.and (DefinablePred.ex'
        (hd.shift.shift.shift.graph.and (DefinablePred.ex'
          (he.shift.shift.shift.shift.graph.and ?_)))))))))
    exact (h.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  refine h'.of_iff fun ρ hρ ↦ ⟨?_, fun hp ↦ ⟨_, ha.mem ρ hρ, rfl, _, hb.mem ρ hρ, rfl,
    _, hc.mem ρ hρ, rfl, _, hd.mem ρ hρ, rfl, _, he.mem ρ hρ, rfl, hp⟩⟩
  rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, hp⟩
  exact hp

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
