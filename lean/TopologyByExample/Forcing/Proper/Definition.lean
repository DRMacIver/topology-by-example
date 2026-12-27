/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Submodels.Elementary

/-!
# Proper forcing and Axiom A

Definitions of generic conditions over a submodel, of proper posets and of Axiom A inside a model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section

/-- A set `A` is predense below `q` in `poset` if every `r ≤ q` is compatible with some `a ∈ A`.
-/
def IsPredenseBelow (poset : ForcingPoset M) (A q : ZFSet.{u}) : Prop :=
  ∀ r, poset.Le r q → ∃ a ∈ A, poset.Compat r a

/-- A condition `q ∈ poset.P` is `(N, poset)`-generic if for every dense `D ∈ N` with `D ⊆
poset.P`, `D ∩ N` is predense below `q`. -/
def IsNGenericIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (N q : ZFSet.{u}) : Prop :=
  q ∈ poset.P ∧ ∀ D ∈ N, D ⊆ poset.P → poset.IsDense D → IsPredenseBelow poset (D ∩ N) q

/-- A forcing poset `poset` in `M` is proper (`IsProperIn M poset`) if for every regular cardinal
`θ ∈ M` with `ω₁^M ∈ θ` and `𝒫^M(poset.P) ∈ H(θ)^M`, every countable elementary submodel `N ≺
H(θ)^M` with `poset.P, poset.le ∈ N`, and every `p ∈ poset.P ∩ N`, there exists an `(N,
poset)`-generic condition `q ≤ p`. -/
def IsProperIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ θ ∈ M, IsRegularCardinalIn M θ → aleph1In M ∈ θ →
    TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ →
    ∀ N, IsCountableElemSubmodel M N (heredCardLtIn M θ) →
      poset.P ∈ N → poset.le ∈ N →
      ∀ p ∈ poset.P, p ∈ N →
        ∃ q ∈ poset.P, poset.Le q p ∧ IsNGenericIn M poset N q

/-- A sequence `leSeq ∈ M` of relations `≤_n = apply leSeq n ⊆ poset.P × poset.P` (`n ∈ ω`)
witnesses Baumgartner's Axiom A for `poset` inside `M`. -/
def IsAxiomAWitnessIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (leSeq : ZFSet.{u}) : Prop :=
  IsFunction leSeq ∧ dom leSeq = ZFSet.omega.{u} ∧
  (∀ n ∈ ZFSet.omega.{u},
    apply leSeq n ⊆ ZFSet.prod poset.P poset.P ∧
    (∀ p ∈ poset.P, ZFSet.pair p p ∈ apply leSeq n) ∧
    (∀ p q r, ZFSet.pair p q ∈ apply leSeq n → ZFSet.pair q r ∈ apply leSeq n →
      ZFSet.pair p r ∈ apply leSeq n) ∧
    (∀ p q, ZFSet.pair p q ∈ apply leSeq n → poset.Le p q) ∧
    (∀ p q, ZFSet.pair p q ∈ apply leSeq (insert n n) → ZFSet.pair p q ∈ apply leSeq n)) ∧
  (∀ s ∈ M, ZFSet.IsFunc ZFSet.omega.{u} poset.P s →
    (∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (apply s (insert n n)) (apply s n) ∈ apply leSeq n) →
    ∃ q ∈ poset.P, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair q (apply s n) ∈ apply leSeq n) ∧
  (∀ p ∈ poset.P, ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ M, poset.IsAntichain A →
    ∃ q ∈ poset.P, ZFSet.pair q p ∈ apply leSeq n ∧
      IsCountableIn M (ZFSet.sep (fun a => poset.Compat q a) A))

/-- Baumgartner's Axiom A inside `M`: there exists a sequence `leSeq ∈ M` witnessing Axiom A for
`poset`. -/
def IsAxiomAIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∃ leSeq ∈ M, IsAxiomAWitnessIn M poset leSeq

/-- Predensity below a condition is definable. -/
theorem definable1_isPredenseBelow (P : ForcingPoset M) {D : ZFSet.{u}} (hD : D ∈ M) :
    Definable1 M (IsPredenseBelow P D) := by
  have ht := TransitiveModel.trans (M := M)
  refine (Delta0Pred.ball_const ht P.P_mem
    ((P.delta0_le 0 1).imp
      (Delta0Pred.bex_const ht hD (P.delta0_compat 1 0)))).toDefinable.of_iff fun ρ _ ↦ ?_
  exact ⟨fun h r hr ↦ h r hr.mem_left hr, fun h r _ hr ↦ h r hr⟩

end

end TopologyByExample.Forcing
