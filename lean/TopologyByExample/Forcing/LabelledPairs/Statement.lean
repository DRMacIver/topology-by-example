/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Labelled pairs of disjoint sets of integers in a transitive model

A real codes two sets and a label. The values 1 and 4 mark the first set, 2 and 5 mark the
second. Values 3, 4 and 5 carry a label bit. A separator contains the first set and misses
the second. Two pairs cross when the first set of one meets the second set of the other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

namespace LabelledPairs

/-- The label bit at position `n`. -/
def Bit (x n : ZFSet.{u}) : Prop :=
  apply x n = zfNat 3 ∨ apply x n = zfNat 4 ∨ apply x n = zfNat 5

/-- Membership in the first set. -/
def Left (x n : ZFSet.{u}) : Prop := apply x n = zfNat 1 ∨ apply x n = zfNat 4

/-- Membership in the second set. -/
def Right (x n : ZFSet.{u}) : Prop := apply x n = zfNat 2 ∨ apply x n = zfNat 5

/-- The labels differ somewhere. -/
def Different (x y : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ¬ (Bit x n ↔ Bit y n)

/-- Two pairs meet crosswise. -/
def Cross (x y : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, (Left x n ∧ Right y n) ∨ (Left y n ∧ Right x n)

/-- The two pairs have different labels and meet crosswise. -/
def Edge (x y : ZFSet.{u}) : Prop := Different x y ∧ Cross x y

/-- The set `w` contains the first set of `x` and misses its second set. -/
def Separates (w x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, (Left x n → n ∈ w) ∧ (Right x n → n ∉ w)

/-- An uncountable set with distinct labels avoiding a family of separators. -/
def Avoids (M : Set ZFSet.{u}) (T W : ZFSet.{u}) : Prop :=
  ¬ IsCountableIn M T ∧ (∀ x ∈ T, ∀ y ∈ T, x ≠ y → Different x y) ∧
    ∀ x ∈ T, ∀ w ∈ W, ¬ Separates w x

/-- No family of at most `ℵ₁` separators suffices, even after discarding countably many labels. -/
def Rich (M : Set ZFSet.{u}) [TransitiveModel M] (X : ZFSet.{u}) : Prop :=
  ∀ W ∈ M, W ⊆ TransitiveModel.powersetIn M ZFSet.omega → HasInjectionIn M W (aleph1In M) →
    ∃ T ∈ M, T ⊆ X ∧ Avoids M T W

/-- An uncountable family whose members have distinct labels and meet pairwise crosswise. -/
def HasClique (M : Set ZFSet.{u}) (X : ZFSet.{u}) : Prop :=
  ∃ H ∈ M, H ⊆ X ∧ ¬ IsCountableIn M H ∧ ∀ x ∈ H, ∀ y ∈ H, x ≠ y → Edge x y

end LabelledPairs

/-- Labelled crossing as a statement about reals of the given model. -/
def LabelledCrossingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, X ⊆ omegaFunsIn M → LabelledPairs.Rich M X → LabelledPairs.HasClique M X

end TopologyByExample.Forcing
