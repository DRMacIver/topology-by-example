/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealSyntax
import TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.CohenSymmetry.Syntax

/-!
# Formulas for a small basis and its covers

Encode the basis by a set of subsets of the point set. Separation and
regularity are bounded formulas. Spread and compactness also quantify
over the subsets in the model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallCompact

open PureDelta0 SparseAgreementIn StationaryIdeal

/-- A cover of X. -/
def CoversAt (X B : ZFSet.{u}) : Prop := ∀ x ∈ X, ∃ U ∈ B, x ∈ U

/-- A basis of subsets of X. -/
def BaseAt (X B : ZFSet.{u}) : Prop :=
  (∀ U ∈ B, U ⊆ X) ∧ CoversAt X B ∧ ∀ U ∈ B, ∀ V ∈ B, ∀ x ∈ U, x ∈ V →
    ∃ W ∈ B, x ∈ W ∧ W ⊆ U ∧ W ⊆ V

/-- Hausdorff separation on the basis. -/
def SeparatedAt (X B : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, x ≠ y →
    ∃ U ∈ B, x ∈ U ∧ ∃ V ∈ B, y ∈ V ∧ ∀ z ∈ U, z ∉ V

/-- Basic neighbourhoods with closure in a prescribed basic set. -/
def RegularAt (X B : ZFSet.{u}) : Prop :=
  ∀ U ∈ B, ∀ x ∈ U, ∃ V ∈ B, x ∈ V ∧
    ∀ y ∈ X, y ∉ U → ∃ W ∈ B, y ∈ W ∧ ∀ z ∈ V, z ∉ W

/-- Countable spread. -/
def ThinAt (T : Set ZFSet.{u}) (w X B : ZFSet.{u}) : Prop :=
  ∀ A ∈ T, A ⊆ X → (∀ x ∈ A, ∃ U ∈ B, x ∈ U ∧ ∀ y ∈ A, y ∈ U → y = x) →
    HasInjectionIn T A w

/-- The finite subcover assertion for basic covers. -/
def CompactAt (T : Set ZFSet.{u}) (w X B : ZFSet.{u}) : Prop :=
  ∀ F ∈ T, F ⊆ B → CoversAt X F →
    ∃ D ∈ T, D ⊆ F ∧ FiniteAt T w D ∧ CoversAt X D

private theorem covers_def (x b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CoversAt (ρ x) (ρ b)) :=
  ball x (bex (b+1) (mem 1 0))

/-- Being a regular Hausdorff basis is expressible by a bounded formula. -/
theorem tests_def (x b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ BaseAt (ρ x) (ρ b) ∧
      SeparatedAt (ρ x) (ρ b) ∧ RegularAt (ρ x) (ρ b)) := by
  have hB := (ball b (subset 0 (x+1))).and ((covers_def.{u} x b).and
    (ball b (ball (b+1) (ball 1 ((mem 0 1).imp (bex (b+3)
      ((mem 1 0).and ((subset 0 3).and (subset 0 2)))))))))
  have hH := ball.{u} x (ball (x+1) ((eq 1 0).not.imp (bex (b+2) ((mem 2 0).and
    (bex (b+3) ((mem 2 0).and (ball 1 (mem 0 1).not)))))))
  have hR := ball.{u} b (ball 0 (bex (b+2) ((mem 1 0).and
    (ball (x+3) ((mem 0 3).not.imp (bex (b+4) ((mem 1 0).and (ball 2 (mem 0 1).not))))))))
  exact hB.and (hH.and hR)

/-- Definability of the countable spread test. -/
theorem thin_def (w x b : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ ThinAt T (ρ w) (ρ x) (ρ b)) :=
  PureFormula.all ((subset 0 (x+1)).toPureFormula.imp
    ((ball 0 (bex (b+2) ((mem 1 0).and (ball 2 ((mem 0 1).imp (eq 0 2)))))).toPureFormula.imp
      (PureFormula.hasInjectionIn 0 (w+1))))

/-- Definability of compactness for a basis. -/
theorem compact_def (w x b : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ CompactAt T (ρ w) (ρ x) (ρ b)) :=
  PureFormula.all ((subset 0 (b+1)).toPureFormula.imp ((covers_def (x+1) 0).toPureFormula.imp
    (PureFormula.ex ((subset 0 1).toPureFormula.and ((CohenSymmetry.finite_def (w+2) 0).and
      (covers_def (x+2) 0).toPureFormula)))))

end TopologyByExample.Forcing.SmallCompact
