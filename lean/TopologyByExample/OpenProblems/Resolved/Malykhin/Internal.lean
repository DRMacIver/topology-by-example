/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Poset

/-!
# Obstructions to the ideal dichotomy in transitive models

For any list of members of the ideal with positive union, take
countably many infinite sets of indices. For each member Y of the
ideal, one of the sets consists, with finitely many exceptions, of
indices of members of the list having a point outside Y.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

/-- The predicate holds on a set outside the ideal. -/
def Positive (I : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  ¬ ∃ Y ∈ I, ∀ k ∈ ZFSet.omega, P k → k ∈ Y

/-- Proper ideals on ω containing the finite sets. -/
def IdealIn (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) : Prop :=
  I ⊆ powersetIn V ZFSet.omega ∧ ZFSet.omega ∉ I ∧ (∀ k ∈ ZFSet.omega, k ∈ I) ∧
    (∀ X ∈ I, ∀ Y ∈ V, Y ⊆ X → Y ∈ I) ∧ (∀ X ∈ I, ∀ Y ∈ I, X ∪ Y ∈ I)

/-- Sets of indices testing whether the rows of F leave a given member of I. -/
def Tests (I F E : ZFSet.{u}) : Prop :=
  (∀ i ∈ ZFSet.omega, Often fun j ↦ ZFSet.pair i j ∈ E) ∧
    ∀ Y ∈ I, ∃ i ∈ ZFSet.omega, ¬ Often fun j ↦ ZFSet.pair i j ∈ E ∧
      ¬ ∃ k ∈ ZFSet.omega, k ∉ Y ∧ ZFSet.pair j k ∈ F

/-- Countably many tests suffice for every list of small sets with positive union. -/
def TestedIn (V : Set ZFSet.{u}) (I : ZFSet.{u}) : Prop :=
  ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega ZFSet.omega →
    (∀ j ∈ ZFSet.omega, ¬ Positive I fun k ↦ ZFSet.pair j k ∈ F) →
    (Positive I fun k ↦ ∃ j ∈ ZFSet.omega, ZFSet.pair j k ∈ F) →
      ∃ E ∈ V, E ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ Tests I F E

/-- One set in D meets every positive row in a positive set. -/
def SplitsIn (V : Set ZFSet.{u}) (I D : ZFSet.{u}) : Prop :=
  ∀ X ∈ V, ∃ d ∈ D, ∀ i ∈ ZFSet.omega, (Positive I fun k ↦ ZFSet.pair i k ∈ X) →
    Positive I fun k ↦ ZFSet.pair i k ∈ X ∧ k ∈ d

/-- A relation covers both choices, in the sense of meeting every
two-point set specified by f on each vertical line. -/
def Large (f : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ a ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega, ∀ z ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair a b) z ∈ f → P a b ∨ P a z

/-- Every countable list of large relations has a common witness in C. -/
def CoversIn (V : Set ZFSet.{u}) (I C f : ZFSet.{u}) : Prop :=
  ∀ R ∈ V, (∀ i ∈ ZFSet.omega, Large f fun a b ↦ ZFSet.pair i (ZFSet.pair a b) ∈ R) →
    ∃ c ∈ C, ∀ i ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      Positive I fun a ↦ ∃ b ∈ c, m ∈ b ∧ ZFSet.pair i (ZFSet.pair a b) ∈ R

/-- The configuration ruled out by the forcing construction. -/
def ObstructionIn (V : Set ZFSet.{u}) [TransitiveModel V] (I D C f : ZFSet.{u}) : Prop :=
  IdealIn V I ∧ TestedIn V I ∧
  D ⊆ powersetIn V ZFSet.omega ∧ C ⊆ powersetIn V ZFSet.omega ∧
  ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega f ∧
  SplitsIn V I D ∧ CoversIn V I C f ∧
  (∀ c ∈ C, ∀ d ∈ D, ¬ Often fun k ↦ k ∈ c ∧ k ∈ d) ∧
  ∀ A ∈ powersetIn V ZFSet.omega,
    (∃ d ∈ D, ∀ a ∈ A, ∀ b ∈ ZFSet.omega, ∀ z ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair a b) z ∈ f → b ∈ d ∨ z ∈ d) ∨
    ∃ E ∈ V, (∀ i ∈ ZFSet.omega, (Often fun k ↦ ZFSet.pair i k ∈ E) ∧
      ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ E → k ∈ A) ∧
      ∀ d ∈ D, ∃ i ∈ ZFSet.omega, ¬ Often fun k ↦ ZFSet.pair i k ∈ E ∧ k ∈ d

/-- The ideal dichotomy in a transitive model. -/
def DichotomyIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ I ∈ V, ∀ D ∈ V, ∀ C ∈ V, ∀ f ∈ V, ¬ ObstructionIn V I D C f

end TopologyByExample.Forcing.Malykhin
