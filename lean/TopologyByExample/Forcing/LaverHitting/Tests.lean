/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.SmallHitting
public import TopologyByExample.Forcing.Layer007

/-!
# Formulas for tests and for ω-hitting families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open PureDelta0 TransitiveModel

/-- Every row indexed by a natural number is unbounded. -/
def Tests (w D : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∀ m ∈ w, ∃ i ∈ w, m ∈ i ∧ ZFSet.pair n i ∈ D

/-- The set B meets each row in an unbounded set. -/
def Meets (w D B : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∀ m ∈ w, ∃ i ∈ w, m ∈ i ∧ ZFSet.pair n i ∈ D ∧ i ∈ B

theorem tests_def (w D : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Tests (ρ w) (ρ D)) :=
  ball w (ball (w + 1) (bex (w + 2) ((mem 1 0).and (pair_mem 2 0 (D + 3)))))

theorem meets_def (w D B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Meets (ρ w) (ρ D) (ρ B)) :=
  ball w (ball (w + 1) (bex (w + 2)
    ((mem 1 0).and ((pair_mem 2 0 (D + 3)).and (mem 0 (B + 3))))))

/-- Vary both the internal domain and the parameter for the natural numbers. -/
def HittingAt (M : Set ZFSet.{u}) (w H : ZFSet.{u}) : Prop :=
  ∀ D ∈ M, Tests w D → ∃ B ∈ H, Meets w D B

theorem hitting_def (w H : ℕ) :
    PureFormula (fun M ρ ↦ HittingAt M (ρ w) (ρ H)) :=
  PureFormula.all ((tests_def (w + 1) 0).toPureFormula.imp
    (bex (H + 1) (meets_def (w + 2) 1 0)).toPureFormula)

end TopologyByExample.Forcing.LaverHitting
