/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Alpha
public import TopologyByExample.Forcing.Logic.Alternatives
public import TopologyByExample.Forcing.Logic.Expansions
public import TopologyByExample.Forcing.Logic.Menger
public import TopologyByExample.Forcing.Logic.ModFinite
public import TopologyByExample.Forcing.Logic.Paracompact

/-!
# The fourteen principles in any membership structure

Each table entry comes with a reading, a concrete formula, and a theorem
identifying them. The same holds for a signed entry and a finite row.
A row can be added to any axiom system, including one without Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

/-- The names from the universe table. -/
inductive Principle where
  | L | N | K | T | A | B | J | V | I | Hp | F | Mp | Al | Tr
  deriving DecidableEq, Repr

namespace Principle

/-- The model supplies all sets, including its own opens and sequences. -/
def read : Principle → MembershipModel.{u} → Prop
  | .L => MembershipModel.Topology.L
  | .N => MembershipModel.Topology.N
  | .K => MembershipModel.Topology.K
  | .T => MembershipModel.Topology.T
  | .A => MembershipModel.Topology.A
  | .B => MembershipModel.Topology.B
  | .J => MembershipModel.Topology.J
  | .V => MembershipModel.Topology.V
  | .I => MembershipModel.Topology.I
  | .Hp => MembershipModel.Topology.Hp
  | .F => MembershipModel.Topology.F
  | .Mp => MembershipModel.Topology.Mp
  | .Al => MembershipModel.Topology.Al
  | .Tr => MembershipModel.Topology.Tr

/-- The actual syntax is independent of the model and its universe. -/
def formula : Principle → ZFFormula
  | .L => MembershipModel.Topology.L.formula
  | .N => MembershipModel.Topology.N.formula
  | .K => MembershipModel.Topology.K.formula
  | .T => MembershipModel.Topology.T.formula
  | .A => MembershipModel.Topology.A.formula
  | .B => MembershipModel.Topology.B.formula
  | .J => MembershipModel.Topology.J.formula
  | .V => MembershipModel.Topology.V.formula
  | .I => MembershipModel.Topology.I.formula
  | .Hp => MembershipModel.Topology.Hp.formula
  | .F => MembershipModel.Topology.F.formula
  | .Mp => MembershipModel.Topology.Mp.formula
  | .Al => MembershipModel.Topology.Al.formula
  | .Tr => MembershipModel.Topology.Tr.formula

theorem closed (c : Principle) : c.formula.IsSentence := by cases c <;> rfl

theorem meaning (c : Principle) (M : MembershipModel.{u}) : M.Holds c.formula ↔ c.read M := by
  cases c with
  | L => exact MembershipModel.Topology.L.holds M
  | N => exact MembershipModel.Topology.N.holds M
  | K => exact MembershipModel.Topology.K.holds M
  | T => exact MembershipModel.Topology.T.holds M
  | A => exact MembershipModel.Topology.A.holds M
  | B => exact MembershipModel.Topology.B.holds M
  | J => exact MembershipModel.Topology.J.holds M
  | V => exact MembershipModel.Topology.V.holds M
  | I => exact MembershipModel.Topology.I.holds M
  | Hp => exact MembershipModel.Topology.Hp.holds M
  | F => exact MembershipModel.Topology.F.holds M
  | Mp => exact MembershipModel.Topology.Mp.holds M
  | Al => exact MembershipModel.Topology.Al.holds M
  | Tr => exact MembershipModel.Topology.Tr.holds M

end Principle

/-- A requirement that a specified assertion hold or fail. -/
inductive Test where
  | yes (c : Principle)
  | no (c : Principle)
  deriving DecidableEq, Repr

namespace Test

/-- Require one value of a truth assignment. -/
def matchesAt (v : Principle → Prop) : Test → Prop
  | .yes c => v c
  | .no c => ¬ v c

/-- Evaluate a signed answer in a membership structure. -/
def read (t : Test) (M : MembershipModel.{u}) : Prop := t.matchesAt fun c => c.read M

/-- Keep the sign as an explicit first-order connective. -/
def formula : Test → ZFFormula
  | .yes c => c.formula
  | .no c => c.formula.not

theorem closed : ∀ t : Test, t.formula.IsSentence
  | .yes c | .no c => c.closed

theorem meaning (t : Test) (M : MembershipModel.{u}) : M.Holds t.formula ↔ t.read M := by
  cases t with
  | yes c => exact c.meaning M
  | no c => exact (M.holds_not c.closed).trans (not_congr (c.meaning M))

end Test

/-- A finite list of requirements imposed simultaneously. -/
abbrev Row := List Test

namespace Row

/-- All signed entries hold in this one structure. -/
def read (r : Row) (M : MembershipModel.{u}) : Prop := ∀ t ∈ r, t.read M

/-- Conjoin the entries, with a valid sentence for the empty row. -/
def formula : Row → ZFFormula
  | [] => .all (.eq 0 0)
  | t :: r => .and t.formula (formula r)

theorem closed (r : Row) : (formula r).IsSentence := by
  induction r with
  | nil => rfl
  | cons t r ih =>
    change max t.formula.freeBound (formula r).freeBound = 0
    rw [t.closed, ih]
    rfl

theorem meaning (r : Row) (M : MembershipModel.{u}) : M.Holds (formula r) ↔ read r M := by
  induction r with
  | nil =>
    exact ⟨fun _ _ h => False.elim (List.not_mem_nil h),
      fun _ ρ => (M.eval_all _ ρ).mpr fun _ => rfl⟩
  | cons t r ih =>
    exact (M.holds_and t.formula (formula r)).trans
      ((and_congr (t.meaning M) ih).trans (by simp [read]))

/-- Require the entire row in a single model of the chosen theory. -/
def assuming (r : Row) (T : AxiomSystem) := T.assuming (formula r) (closed r)

theorem models (r : Row) (T : AxiomSystem) (M : MembershipModel.{u}) :
    M.Models (assuming r T).theory ↔ M.Models T.theory ∧ read r M :=
  (M.models_assuming T (closed r)).trans (and_congr_right fun _ => meaning r M)

end Row

end TopologyByExample.Forcing.Internal
