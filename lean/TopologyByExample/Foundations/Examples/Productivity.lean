/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Productivity

/-!
# One-step and two-step proofs at a forcing condition

The direct proof is useful when no forcing-specific step intervenes.
The staged proof preserves the first pair of factors while producing a cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations.Examples.MengerProduct

open MembershipModel.Topology Productivity

example : obstruction.assumptions =
    [.extensionality, .pairing, .union, .powerset, .separation] := rfl
example : refute.assumptions = [.extensionality] := rfl
example : counterexample.assumptions =
    [.extensionality, .pairing, .union, .powerset, .separation, .infinity] := rfl

variable {P : ForcingOrder} {S : NameModel P} {p : P.Condition}

/-- All names use one domain and all statements refer to the same condition. -/
def Witnesses (S : NameModel P) (q : P.Condition) : Prop :=
  ∃ w b R X τ Y σ Z T f,
    Naturals.forcing S q w ∧ Two.forcing S q b ∧ FunctionSpace.forcing S q w b R ∧
    Mp.Counterexample.forcing S q w b R X τ Y σ ∧ Product.forcing S q X Y Z ∧
    ProductOpens.forcing S q Z τ σ T ∧ Obstruction.forcing S q w Z T f

theorem direct (h : S.ForcesTheory p AxiomSystem.zermeloWithoutFoundation.theory)
    (hn : S.Forces p Mp.formula.not) : P.DenseBelow p (Witnesses S) :=
  dense_counterexample hn h.named

/-- When intervening forcing work is needed, the two stages can be separated. -/
theorem staged (h : S.ForcesTheory p AxiomSystem.zf.theory) (hn : S.Forces p Mp.formula.not) :
    P.DenseBelow p (Witnesses S) := by
  dense_bind (Mp.forcing.witness hn h.from_zf) with q hq ⟨w, b, R, X, τ, Y, σ, hw, hb, hR, bad⟩
  carry_forcing hq with [h]
  dense_map (forced_obstruction bad h.named) with r hr ⟨Z, T, f, hp, ht, hf⟩
  carry_forcing hr with [hw, hb, hR, bad]
  exact ⟨w, b, R, X, τ, Y, σ, Z, T, f, hw, hb, hR, bad, hp, ht, hf⟩

end TopologyByExample.Foundations.Examples.MengerProduct
