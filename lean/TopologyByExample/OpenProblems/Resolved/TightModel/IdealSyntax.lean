/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Constructible.DiamondStat.Sentence
public import TopologyByExample.OpenProblems.Resolved.TightModel.DiamondSyntax
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.CohenSymmetry.Syntax
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# A sentence for the stationary-domain P-ideal dichotomy

The domain S occurs in the hypothesis and in both alternatives of P₂₂.
In particular the statement applies when both S and its complement are
stationary, as in the corrected version of the Dow–Tall argument.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StationaryIdeal

open PureDelta0 SparseAgreementIn

/-- Finiteness with ω supplied as a parameter. -/
def FiniteAt (T : Set ZFSet.{u}) (w a : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, HasBijectionIn T n a

/-- Finiteness for the distinguished parameter ω. -/
theorem finite_iff (T : Set ZFSet.{u}) (a : ZFSet.{u}) :
    FiniteAt T ZFSet.omega a ↔ IsFiniteIn T a :=
  CohenSymmetry.finite_iff T a

/-- A finite set covers the exceptions to inclusion. -/
def Almost (T : Set ZFSet.{u}) (w A B : ZFSet.{u}) : Prop :=
  ∃ F ∈ T, FiniteAt T w F ∧ ∀ x ∈ A, x ∉ B → x ∈ F

/-- The P-ideal property via graphs enumerating members of the ideal. -/
def Directed (T : Set ZFSet.{u}) (w J : ZFSet.{u}) : Prop :=
  ∀ f ∈ T, ZFSet.IsFunc w J f → ∃ B ∈ J, ∀ n ∈ w, ∀ A ∈ J,
    ZFSet.pair n A ∈ f → Almost T w A B

/-- An ideal of countable subsets of S, directed modulo finite sets. -/
def IdealAt (T : Set ZFSet.{u}) (w S J : ZFSet.{u}) : Prop :=
  (∀ A ∈ J, A ⊆ S ∧ HasInjectionIn T A w) ∧
  (∀ A ∈ T, A ⊆ S → FiniteAt T w A → A ∈ J) ∧
  (∀ A ∈ J, ∀ B ∈ T, B ⊆ A → B ∈ J) ∧
  (∀ A ∈ J, ∀ B ∈ J, ∃ C ∈ J, A ⊆ C ∧ B ⊆ C) ∧ Directed T w J

/-- The two kinds of homogeneous stationary subsets of the actual domain. -/
def Outcome (T : Set ZFSet.{u}) (w κ S J : ZFSet.{u}) : Prop :=
  (∃ E ∈ T, E ⊆ S ∧ IsStationaryInAt T κ E ∧
    ∀ A ∈ T, A ⊆ E → HasInjectionIn T A w → A ∈ J) ∨
  ∃ D ∈ T, D ⊆ S ∧ IsStationaryInAt T κ D ∧
    ∀ A ∈ T, A ⊆ D → A ∈ J → FiniteAt T w A

/-- P₂₂ with explicit ordinal parameters. -/
def Dichotomy (T : Set ZFSet.{u}) (w κ : ZFSet.{u}) : Prop :=
  ∀ S ∈ T, IsStationaryInAt T κ S → ∀ J ∈ T, IdealAt T w S J → Outcome T w κ S J

/-- P₂₂ in a transitive model. -/
def InModel (T : Set ZFSet.{u}) [TransitiveModel T] : Prop :=
  Dichotomy T ZFSet.omega (aleph1In T)

private theorem almost_def (w a b : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ Almost T (ρ w) (ρ a) (ρ b)) :=
  PureFormula.ex ((CohenSymmetry.finite_def (w+1) 0).and
    (ball (a+1) ((mem 0 (b+2)).not.imp (mem 0 1))).toPureFormula)

private theorem directed_def (w j : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ Directed T (ρ w) (ρ j)) :=
  PureFormula.all ((isFunc (w+1) (j+1) 0).toPureFormula.imp
    (PureFormula.bex (j+1) (PureFormula.ball (w+2) (PureFormula.ball (j+3)
      ((pair_mem 1 0 3).toPureFormula.imp (almost_def (w+4) 0 2))))))

private theorem ideal_def (w s j : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ IdealAt T (ρ w) (ρ s) (ρ j)) := by
  have h₁ := PureFormula.ball j ((subset 0 (s+1)).toPureFormula.and
    (PureFormula.hasInjectionIn.{u} 0 (w+1)))
  have h₂ := PureFormula.all ((subset 0 (s+1)).toPureFormula.imp
    ((CohenSymmetry.finite_def.{u} (w+1) 0).imp (mem 0 (j+1)).toPureFormula))
  have h₃ := PureFormula.ball j (PureFormula.all
    ((subset 0 1).imp (mem 0 (j+2))).toPureFormula)
  have h₄ := (ball j (ball (j+1) (bex (j+2) ((subset 2 0).and (subset 1 0))))).toPureFormula
  exact h₁.and (h₂.and (h₃.and (h₄.and (directed_def w j))))

private theorem outcome_def (w k s j : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ Outcome T (ρ w) (ρ k) (ρ s) (ρ j)) := by
  have h := pureFormula_isStationaryInAt.{u} (k+1) 0
  have hp := PureFormula.all ((subset 0 1).toPureFormula.imp
    ((PureFormula.hasInjectionIn.{u} 0 (w+2)).imp (mem 0 (j+2)).toPureFormula))
  have hn := PureFormula.all ((subset 0 1).toPureFormula.imp
    ((mem 0 (j+2)).toPureFormula.imp (CohenSymmetry.finite_def.{u} (w+2) 0)))
  exact (PureFormula.ex ((subset 0 (s+1)).toPureFormula.and (h.and hp))).or
    (PureFormula.ex ((subset 0 (s+1)).toPureFormula.and (h.and hn)))

/-- The first-order sentence for the stationary-domain dichotomy. -/
theorem sentence_exists : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Satisfies T σ ↔ InModel T :=
  MillerSyntax.closed (E := fun T w κ _ _ _ _ ↦ Dichotomy T w κ)
    (PureFormula.all ((pureFormula_isStationaryInAt 5 0).imp
      (PureFormula.all ((ideal_def 7 1 0).imp (outcome_def 7 6 1 0)))))
    InModel fun _ ↦ Iff.rfl

end TopologyByExample.Forcing.StationaryIdeal
