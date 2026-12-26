/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Transfer
import all TopologyByExample.Forcing.Constructible.DiamondStat
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# A sentence for higher diamond

Use characteristic predicates on the rows of the guessing relation and
a function graph for a countable sequence approaching a cut. The regularity
and stationarity formulas come from the constructible diamond theorem.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.HighDiamond

open PureDelta0 TransitiveModel SparseAgreementIn

/-- A sequence cofinal strictly below its cut. -/
def Approachable (V : Set ZFSet.{u}) (w a : ZFSet.{u}) : Prop :=
  ∃ f ∈ V, ZFSet.IsFunc w a f ∧ ∀ x ∈ a, ∃ n ∈ w, ∃ y ∈ a, ZFSet.pair n y ∈ f ∧ x ∈ y

/-- The restriction to countable cofinality used by the topology. -/
def Restricted (V : Set ZFSet.{u}) (w θ : ZFSet.{u}) : Prop :=
  ∀ κ ∈ V, IsRegularUncountableIn V κ → θ ∈ κ → ∀ S ∈ V, IsStationaryInAt V κ S →
    (∀ a ∈ S, Approachable V w a) → Guesses V κ S

/-- The internal interpretation of higher diamond. -/
def HigherIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  Restricted V ZFSet.omega (aleph2In V)

/-- Apply unrestricted higher diamond on countable cofinality. -/
theorem AboveTwo.restricted {V : Set ZFSet.{u}} [TransitiveModel V] (h : AboveTwo V) :
    HigherIn V := fun κ hk hr h2 S hs hS _ ↦ h κ hk hr h2 S hs hS

private theorem regular_def :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ IsRegularUncountableIn T (ρ 0)) := by
  refine pureFormula_isRegularUncountable.of_iff fun T _ ρ _ ↦ ?_
  constructor
  · rintro ⟨ho, hc, ⟨_, hw, rfl⟩, hr⟩
    refine ⟨⟨ho, fun b hb ⟨f, hf, hi⟩ ↦ hc b hb f hf hi⟩, hw, fun d hd f hf ht ↦ ?_⟩
    obtain ⟨b, hb, h⟩ := hr d hd f hf ht
    exact ⟨b, hb, fun x hx ↦ h x hx _ (apply_mem_codomain ht hx)
      (pair_apply_mem (isFunction_of_isFunc ht) ((dom_eq_of_isFunc ht).symm ▸ hx))⟩
  rintro ⟨⟨ho, hc⟩, hw, hr⟩
  refine ⟨ho, fun b hb f hf hi ↦ hc b hb ⟨f, hf, hi⟩, ⟨_, hw, rfl⟩, fun d hd f hf ht ↦ ?_⟩
  obtain ⟨b, hb, h⟩ := hr d hd f hf ht
  exact ⟨b, hb, fun x hx y _ he ↦ apply_eq_of_mem (isFunction_of_isFunc ht) he ▸ h x hx⟩

private theorem approach_def (w a : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ Approachable T (ρ w) (ρ a)) :=
  PureFormula.ex ((isFunc (w+1) (a+1) 0).and (ball (a+1) (bex (w+2) (bex (a+3)
    ((pair_mem 1 0 3).and (mem 2 0)))))).toPureFormula

private theorem guesses_def (k s : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ Guesses T (ρ k) (ρ s)) :=
  PureFormula.ex (PureFormula.all ((subset 0 (k+2)).toPureFormula.imp
    (PureFormula.all ((pureDelta0_isClubInAt (k+3) 0).toPureFormula.imp
      (bex (s+3) ((mem 0 1).and (ball 0 ((pair_mem 1 0 4).iff (mem 0 3))))).toPureFormula))))

private theorem restricted_def (w t : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ Restricted T (ρ w) (ρ t)) :=
  PureFormula.all (regular_def.imp ((mem (t+1) 0).toPureFormula.imp
    (PureFormula.all ((pureFormula_isStationaryInAt 1 0).imp
      ((PureFormula.ball 0 (approach_def (w+3) 0)).imp (guesses_def 1 0))))))

/-- A closed first-order sentence, correct in every transitive model. -/
theorem sentence_exists : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V σ ↔ HigherIn V := by
  refine MillerSyntax.closed (E := fun T w a _ _ _ _ ↦
    ∃ b ∈ T, PureFormula.AlephAt T a b ∧ Restricted T w b)
    (PureFormula.ex ((PureFormula.alephAt 5 0).and (restricted_def 6 0))) HigherIn ?_
  intro V _
  constructor
  · rintro ⟨b, _, ⟨ho, hn, hm⟩, h⟩
    have he : b = aleph2In V := eq_cardSuccIn_of_char aleph1In_mem ho hn hm
    subst b
    exact h
  exact fun h ↦ ⟨_, aleph2In_mem, ⟨isOrdinal_aleph2In, not_hasInjectionIn_aleph2In_aleph1In,
    fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hb⟩, h⟩

end TopologyByExample.Forcing.HighDiamond
