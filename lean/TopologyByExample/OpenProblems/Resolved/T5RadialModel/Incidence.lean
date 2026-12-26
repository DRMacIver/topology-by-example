/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Common
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Step

/-!
# The fourth clause of the selection principle

A table records membership in basic open sets. Its points can have
cardinality up to the continuum. The first uncountably many points
witness failure of compactness. The selection test uses countable
limit ordinals, as in the single space step.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open Cardinal

/-- Basic membership with the point in the first coordinate. -/
def At (T x i : ZFSet.{u}) : Prop := ZFSet.pair x i ∈ T

/-- Containment of two basic sets on the specified rows. -/
def Sub (X T i j : ZFSet.{u}) : Prop := ∀ x ∈ X, At T x i → At T x j

/-- Local base, shrinking and bounded traces on the initial rows. -/
structure Base (κ X T : ZFSet.{u}) : Prop where
  /-- Refine an intersection at any of its points. -/
  refine : ∀ i ∈ κ, ∀ j ∈ κ, ∀ x ∈ X, At T x i → At T x j →
    ∃ k ∈ κ, At T x k ∧ Sub X T k i ∧ Sub X T k j
  /-- Each point has a basic neighbourhood with closure in a basic set. -/
  shrink : ∀ x ∈ X, ∃ i ∈ κ, At T x i ∧ ∃ j ∈ κ, ∀ y ∈ X, ¬ At T y j →
    ∃ k ∈ κ, At T y k ∧ ∀ z ∈ X, At T z k → ¬ At T z i
  /-- Each column is bounded on the initial rows. -/
  bounded : ∀ i ∈ κ, ∃ γ ∈ κ, ∀ x ∈ κ, At T x i → x ∈ γ

/-- The domain of a cofinal list. -/
def Cofinal (δ A : ZFSet.{u}) : Prop :=
  A ⊆ δ ∧ ∀ ε ∈ δ, ∃ β ∈ A, ε ∈ β

/-- No point occurs cofinally often. -/
def Escapes (X δ A f : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∃ ε ∈ δ, ∀ β ∈ A, ε ∈ β → ZFSet.pair β x ∉ f

/-- A cofinal selection with basic neighbourhoods converging to a point. -/
def Expansion (κ X T δ B f w c : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc B κ c ∧
  (∀ β ∈ B, ∀ x ∈ X, ZFSet.pair β x ∈ f → ∀ i ∈ κ, ZFSet.pair β i ∈ c → At T x i) ∧
  ∀ j ∈ κ, At T w j → ∃ ε ∈ δ, ∀ β ∈ B, ε ∈ β → ∀ i ∈ κ,
    ZFSet.pair β i ∈ c → Sub X T i j

/-- The sequential selection hypothesis for the incidence table. -/
def Selection (V : Set ZFSet.{u}) (κ X T : ZFSet.{u}) : Prop :=
  ∀ δ ∈ κ, IsLimitOrdinal δ → ∀ A ∈ V, Cofinal δ A → ∀ f ∈ V, ZFSet.IsFunc A X f →
    Escapes X δ A f → ∃ B ∈ V, Cofinal δ B ∧ B ⊆ A ∧ ∃ w ∈ X, ∃ c ∈ V, Expansion κ X T δ B f w c

/-- An uncountable subcollection isolated by individual columns. -/
def Discrete (V : Set ZFSet.{u}) (κ X T : ZFSet.{u}) : Prop :=
  ∃ B ∈ V, B ⊆ X ∧ ¬ IsCountableIn V B ∧ ∀ x ∈ B, ∃ i ∈ κ, At T x i ∧ ∀ y ∈ B, At T y i → x = y

/-- The incidence selection principle in a model. -/
def DiscreteIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ X ∈ V, aleph1In V ⊆ X → X ⊆ aleph2In V → ∀ T ∈ V, Base (aleph1In V) X T →
    Selection V (aleph1In V) X T → Discrete V (aleph1In V) X T

/-- The joint principle used for completely normal compacta. -/
def Principle : Prop :=
  Columns.Common ∧ continuum.{0} = Cardinal.aleph 2 ∧ DiscreteIn (Set.univ : Set ZFSet.{0})

end TopologyByExample.Forcing.IncidenceTable
