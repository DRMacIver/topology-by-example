/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Principle

/-!
# The two-column hypothesis inside a transitive model

An index can have more than one assigned family of reals. Every family
assigned sufficiently late must contain the given real, so choosing one
per index suffices. Separate injections for the indices and for the power
set of each family suffice by pairing two reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

/-- A relation inducing a linear order on the index set. -/
def OrderOn (I O : ZFSet.{u}) : Prop :=
  (∀ i ∈ I, ∀ j ∈ I, ZFSet.pair i j ∈ O ∨ ZFSet.pair j i ∈ O) ∧
  (∀ i ∈ I, ∀ j ∈ I, ZFSet.pair i j ∈ O → ZFSet.pair j i ∈ O → i = j) ∧
  (∀ i ∈ I, ∀ j ∈ I, ∀ k ∈ I,
    ZFSet.pair i j ∈ O → ZFSet.pair j k ∈ O → ZFSet.pair i k ∈ O)

/-- Small families of reals, eventually covering each real. -/
def CoverIn (N : Set ZFSet.{u}) [TransitiveModel N] (V I O D : ZFSet.{u}) : Prop :=
  HasInjectionIn N I V ∧
  (∀ i ∈ I, ∃ U ∈ N, ZFSet.pair i U ∈ D ∧ U ⊆ V ∧ HasInjectionIn N (powersetIn N U) V) ∧
  (∀ E ∈ V, ∃ i ∈ I, ∀ j ∈ I, ZFSet.pair i j ∈ O →
    ∀ U ∈ N, ZFSet.pair j U ∈ D → E ∈ U)

/-- All reals containing a whole entry cofinally often belong to the base. -/
def CapturesTwo (V I O X L : ZFSet.{u}) : Prop :=
  ∀ E ∈ V, (∀ i ∈ I, ∃ j ∈ I, ZFSet.pair i j ∈ O ∧
    ((∀ n ∈ ZFSet.omega, Matrix X j ∅ n → n ∈ E) ∨
      (∀ n ∈ ZFSet.omega, Matrix X j {∅} n → n ∈ E))) → E ∈ L


/-- A map from the reals to the rows realising all finite disjoint choices. -/
def RealisesIn (N : Set ZFSet.{u}) (V I X f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc V I f ∧
  ∀ A ∈ N, ∀ B ∈ N, A ⊆ V → B ⊆ V → IsFiniteIn N A → IsFiniteIn N B →
    (∀ x ∈ A, x ∉ B) → ∃ n ∈ ZFSet.omega,
      (∀ x ∈ A, ∀ i ∈ I, ZFSet.pair x i ∈ f → Matrix X i ∅ n) ∧
      (∀ x ∈ B, ∀ i ∈ I, ZFSet.pair x i ∈ f → Matrix X i {∅} n)

/-- The internal version of the two-column principle. -/
def TwoColumnsIn (N : Set ZFSet.{u}) (V I O : ZFSet.{u}) : Prop :=
  ∀ X ∈ N, ∀ L ∈ N, Proper L → CapturesTwo V I O X L → ∃ f ∈ N, RealisesIn N V I X f

/-- The internal hypothesis used in the compact Hausdorff application. -/
def HypothesisIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ I ∈ N, ∃ O ∈ N, ∃ D ∈ N, OrderOn I O ∧
    CoverIn N (powersetIn N ZFSet.omega) I O D ∧ TwoColumnsIn N (powersetIn N ZFSet.omega) I O

end TopologyByExample.Forcing.CohenSymmetry
