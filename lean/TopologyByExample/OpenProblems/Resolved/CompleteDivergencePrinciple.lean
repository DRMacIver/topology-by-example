/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceTest
public import TopologyByExample.Forcing.CohenSymmetry.Finite
public import TopologyByExample.Forcing.Bridge.Basic

/-!
# An internal principle for Dow's example

A first-order form of the table assertions used for A. Dow's *Compact C-closed
spaces need not be sequential*. The branch bit and the agreement predicate
recover the output bit at a node, even if the branch leaves at the next step.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow

open TopologyByExample.Forcing TransitiveModel

/-- Parameters for a table in the class T. -/
structure Chart where
  /-- The class over which agreement is evaluated. -/
  T : Set ZFSet.{u}
  /-- The natural numbers. -/
  w : ZFSet.{u}
  /-- The levels. -/
  O : ZFSet.{u}
  /-- Finite sets of levels. -/
  F : ZFSet.{u}
  /-- The schedule. -/
  σ : ZFSet.{u}
  /-- The slot layout. -/
  L : ZFSet.{u}
  /-- The list enumeration. -/
  e : ZFSet.{u}
  /-- The action decoder. -/
  A : ZFSet.{u}
  /-- The set of conditions. -/
  g : ZFSet.{u}

namespace Chart

variable (D : Chart.{u})

/-- The height is the least uncountable ordinal and F collects finite sets. -/
def Base :=
  D.w = ZFSet.omega ∧ D.O.IsOrdinal ∧ ¬HasInjectionIn D.T D.O D.w ∧
    (∀ i ∈ D.O, HasInjectionIn D.T i D.w) ∧
    ∀ s ∈ D.T, s ∈ D.F ↔ s ⊆ D.O ∧ ∃ n ∈ D.w, HasBijectionIn D.T n s

/-- An exit agrees at a given level. -/
def Exit (r i j : ZFSet.{u}) :=
  Vote.Pass D.T D.O D.σ D.L D.e D.A D.g r i j

/-- A row agrees at a given level. -/
def Row (r k j : ZFSet.{u}) :=
  ∃ i ∈ D.T, i = ZFSet.pair D.O k ∧ D.Exit r i j

/-- The row bit is true. -/
def Light (r k j : ZFSet.{u}) := j ∈ r ↔ D.Row r k j

/-- The exit bit is true. -/
def Bright (r i j : ZFSet.{u}) := j ∈ r ↔ D.Exit r i j

/-- Values at a node do not depend on the rest of the branch. -/
def Coherent (r : ZFSet.{u}) :=
  ∀ s ∈ D.T, s ⊆ D.O → ∀ j ∈ D.O, (∀ l ∈ j, l ∈ r ↔ l ∈ s) →
    (∀ k ∈ D.w, D.Light r k j ↔ D.Light s k j) ∧
    ∀ i ∈ j, D.Bright r i j ↔ D.Bright s i j

/-- The first disagreement of an exit is at the indicated level. -/
def First (r : ZFSet.{u}) :=
  ∀ i ∈ D.O, (¬D.Exit r i i) ∧ ∀ j ∈ i, D.Exit r i j

/-- The value at a later node is determined locally around an exit. -/
def Local (r : ZFSet.{u}) :=
  ∀ j ∈ D.O, ∀ i ∈ j, ∃ E ∈ D.F, E ⊆ i ∧ ∃ m ∈ D.w,
    ∀ k ∈ D.w, m ∈ k → ¬D.Row r k i → (∀ l ∈ E, D.Row r k l) →
      (D.Row r k j ↔ D.Exit r i j)

/-- No unbounded set of natural numbers agrees eventually at all levels. -/
def Rejects (r : ZFSet.{u}) :=
  ∀ Y ∈ D.T, Y ⊆ D.w → (∀ m ∈ D.w, ∃ k ∈ Y, m ∈ k) →
    ¬∀ j ∈ D.O, ∃ m ∈ D.w, ∀ k ∈ D.w, k ∈ Y → m ∈ k → D.Row r k j

/-- Every positive set contains an infinite set passing each test almost everywhere. -/
def Selects (r : ZFSet.{u}) :=
  ∀ Y ∈ D.T, Y ⊆ D.O → (∀ J ∈ D.F, ∃ i ∈ Y, ∀ j ∈ J, D.Exit r i j) →
    ∃ Z ∈ D.T, Z ⊆ Y ∧ Z ∉ D.F ∧ ∀ j ∈ D.O, ∃ s ∈ D.F, ∀ i ∈ Z, i ∉ s → D.Exit r i j

/-- The conditions on every internal branch. -/
def Laws :=
  D.Base ∧ ∀ r ∈ D.T, r ⊆ D.O →
    D.Coherent r ∧ D.First r ∧ D.Local r ∧ D.Rejects r ∧ D.Selects r

end Chart

/-- The internal table principle. -/
def Principle (T : Set ZFSet.{u}) :=
  ∃ w ∈ T, ∃ O ∈ T, ∃ F ∈ T, ∃ σ ∈ T, ∃ L ∈ T, ∃ e ∈ T, ∃ A ∈ T, ∃ g ∈ T,
    (Chart.mk T w O F σ L e A g).Laws

/-- The common hypothesis of the two consistency results. -/
def DowHypothesis := Principle (Set.univ : Set ZFSet.{0})

/-- The internal finite sets are exactly those bijective with some member of ω. -/
theorem finite_iff (T : Set ZFSet.{u}) (s : ZFSet.{u}) :
    (∃ n ∈ ZFSet.omega, HasBijectionIn T n s) ↔ IsFiniteIn T s := by
  constructor
  · rintro ⟨n, hn, hh⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨m, hh⟩
  · rintro ⟨m, hh⟩
    exact ⟨_, zfNat_mem_omega m, hh⟩

end TopologyByExample.OpenProblems.Resolved.Dow
