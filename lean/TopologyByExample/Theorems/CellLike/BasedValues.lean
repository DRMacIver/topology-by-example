/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Values
public import TopologyByExample.Theorems.CellLike.FreeComplex

/-!
# Reduced realizations and lifting along a resolution

A reduced realization has zero value in degree zero. Formulate
the lifting property for every nonnegative complex whose
homology is bounded in internal degree at each position.
The property concerns only one complex position at a time.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

namespace Generators.Values

variable {P Q : Generators} {X : SSet.{0}} {A : P.Values X}

/-- All values lie in the positive-degree part. -/
def Based (A : P.Values X) : Prop := ∀ x, A.val 0 x = 0

theorem based_of_start (A : P.Values X) (h : P.Starts 1) : A.Based := by
  intro x
  rw [h.zero (by decide : 0 < 1) x, map_zero]

theorem based_of_generators (h : ∀ i, P.deg i = 0 → A.gen.val i = 0) : A.Based := by
  intro x
  rw [A.formula]
  exact Finset.sum_eq_zero fun i hi ↦ by
    rw [h i (Nat.eq_zero_of_le_zero (mem_active.mp hi)), map_zero]

theorem Based.generator (h : A.Based) (i : P.I) (e : P.deg i = 0) : A.gen.val i = 0 := by
  have hz : ∀ n, n = 0 → ∀ x, A.val n x = 0 := fun n e ↦ e.symm ▸ h
  exact hz _ e _

/-- Vanishing on the given incoming map of free systems. -/
def Kills (A : P.Values X) (u : Q.Map P) : Prop :=
  ∀ n x, A.val n (u.atDegree n x) = 0

end Generators.Values

/-- Exactness of reduced realizations at position i. -/
def RealizationLift (X : SSet.{0}) (D : FreeComplex) (i : ℕ) : Prop :=
  ∀ A : (D.obj (i + 1)).Values X, A.Based → A.Kills (D.delta (i + 1)) →
    ∃ G : (D.obj i).Values X, G.Based ∧ ∀ n x, G.val n ((D.delta i).atDegree n x) = A.val n x

/-- The reduced cohomology of X supports all such liftings. -/
def Resolves (X : SSet.{0}) : Prop :=
  ∀ D : FreeComplex, D.EventuallyExact → ∀ i, RealizationLift X D i

theorem Resolves.vanish {X : SSet.{0}} (h : Resolves X) {D : FreeComplex}
    (hd : D.EventuallyExact) (A : (D.obj 1).Values X) (ha : A.Based)
    (hk : A.Kills (D.delta 1)) (n : ℕ) (x : (D.obj 1).V n) : A.val n x = 0 := by
  obtain ⟨G, _, hg⟩ := h D hd 0 A ha hk
  rw [← hg, D.bottom, Map.zero_at, map_zero]

end TopologyByExample.CellLike
