/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PsiCohen.Principle

/-!
# Countable tests inside a model of set theory

Arrays are binary incidence relations. Extra elements of any
parameter outside the prescribed coordinates have no effect.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open PsiCohen TransitiveModel

/-- Row i of R misses the ordinal interval from k inclusive to n exclusive. -/
def Gap (R i k n : ZFSet.{u}) : Prop :=
  ∀ m ∈ n, m ∉ k → ZFSet.pair i m ∉ R

/-- A set of rows of R has gaps with a common lower endpoint. -/
def GapsAt (w R B : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, ∀ n ∈ w, ∃ i ∈ B, Gap R i k n

/-- The union of the designated rows meets Z unboundedly. -/
def Meets (w X Z B : ZFSet.{u}) : Prop :=
  ∀ k ∈ w, ∃ n ∈ w, k ∈ n ∧ n ∈ Z ∧ ∃ i ∈ B, ZFSet.pair i n ∈ X

/-- The test property, with all quantification over matrices and sets
relativised to N. -/
def TestsAt (N : Set ZFSet.{u}) (w I R : ZFSet.{u}) : Prop :=
  ∀ X ∈ N, ∃ L ∈ N, HasInjectionIn N L w ∧ (∀ B ∈ L, B ⊆ I ∧ GapsAt w R B) ∧
    ∀ Z ∈ N, (∀ B ∈ L, Meets w X Z B) → ∃ i ∈ I, Many w X Z i

/-- The countable test principle internally. -/
def PrincipleAt (N : Set ZFSet.{u}) (w : ZFSet.{u}) : Prop :=
  ∃ I ∈ N, ∃ R ∈ N, (∀ i ∈ I, Many w R w i) ∧ TestsAt N w I R

end TopologyByExample.Forcing.PropertyDCohen
