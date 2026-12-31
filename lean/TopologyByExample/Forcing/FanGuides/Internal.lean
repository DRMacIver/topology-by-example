/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Cardinals.FiniteSequences

/-!
# Prediction along finite paths inside a transitive model

A path is coded by the increasing sequence of its initial words. Each dense test has an
ordinal index, and all tests below the chosen height must succeed. The reading is a singleton
table on the words. A prescribed cost determines how far each of the first few letters delays
growth of the number of alternatives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel

local notation "ω₀" => ZFSet.omega

/-- A family indexed by the alphabet which dominates every function pointwise. -/
@[expose] def Majorants (V : Set ZFSet.{u}) [TransitiveModel V] (A H : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc A (omegaFunsIn V) H ∧
    ∀ f ∈ omegaFunsIn V, ∃ a ∈ A, ∀ k ∈ ω₀, apply f k ∈ apply (apply H a) k

/-- The row at each letter is a dense set of words. -/
@[expose] def Tests (A D : ZFSet.{u}) : Prop :=
  D ⊆ ZFSet.prod A (finSeqs A) ∧
    ∀ a ∈ A, ∀ s ∈ finSeqs A, ∃ t ∈ finSeqs A, s ⊆ t ∧ ZFSet.pair a t ∈ D

/-- At each word the reading gives a singleton containing a subset of its domain. -/
@[expose] def Reading (V : Set ZFSet.{u}) [TransitiveModel V] (A Φ : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (finSeqs A) (powersetIn V (powersetIn V ω₀)) Φ ∧
    ∀ t ∈ finSeqs A, ∃ x ∈ V, x ⊆ dom t ∧ apply Φ t = {x}

/-- Initial words of a path through the smaller ordinals. -/
@[expose] def Through (A δ b : ZFSet.{u}) : Prop :=
  (∀ n ∈ ω₀, ZFSet.IsFunc n A (apply b n) ∧ ∀ i ∈ n, apply (apply b n) i ∈ δ) ∧
    ∀ m ∈ ω₀, ∀ n ∈ ω₀, m ⊆ n → apply b m ⊆ apply b n

/-- If the rate has passed a position, the majorant indexed by the letter at that
position is small on the initial segment prescribed by the cost. -/
@[expose] def Delay (H R t n c : ZFSet.{u}) : Prop :=
  c ⊆ n ∧ ∀ i ∈ c, ∀ k ∈ apply R c, apply (apply H (apply t i)) k ∈ n

/-- A small set of choices at rate `c`. -/
@[expose] def Few (V : Set ZFSet.{u}) [TransitiveModel V] (X c : ZFSet.{u}) : Prop :=
  HasInjectionIn V X (powersetIn V (ZFSet.prod (insert c c) (insert c c)))

/-- The rate grows to infinity. At each word the set of choices respects the rate. -/
@[expose] def Rates (V : Set ZFSet.{u}) [TransitiveModel V] (H R γ b v : ZFSet.{u}) : Prop :=
  (∀ j ∈ ω₀, ∃ m ∈ ω₀, ∀ n ∈ ω₀, m ⊆ n → j ∈ apply γ (apply b n)) ∧
    ∀ n ∈ ω₀, Delay H R (apply b n) n (apply γ (apply b n)) ∧
      Few V (apply v n) (apply γ (apply b n))

/-- The successful height is closed under the specified map. Every dense test below it is
met, and the alternatives cover the reading with at most finitely many exceptions. -/
@[expose] def Success (V : Set ZFSet.{u}) [TransitiveModel V]
    (A H R γ T g D Φ δ : ZFSet.{u}) : Prop :=
  (∃ a ∈ δ, a = a) ∧ (∀ a ∈ δ, ∃ d ∈ δ, a ∈ d) ∧ (∀ a ∈ δ, apply g a ∈ δ) ∧
    ∃ b ∈ V, ∃ v ∈ V, apply T δ = ZFSet.pair b v ∧ Through A δ b ∧ Rates V H R γ b v ∧
      (∀ a ∈ δ, ∃ n ∈ ω₀, ZFSet.pair a (apply b n) ∈ D) ∧
      ∃ m ∈ ω₀, ∀ n ∈ ω₀, m ⊆ n → apply Φ (apply b n) ⊆ apply v n

/-- The same system works for every closure requirement, family of tests and reading. -/
@[expose] def Predicts (V : Set ZFSet.{u}) [TransitiveModel V] (A H R γ T : ZFSet.{u}) : Prop :=
  ∀ g ∈ V, ZFSet.IsFunc A A g → ∀ D ∈ V, Tests A D → ∀ Φ ∈ V, Reading V A Φ →
    ∃ δ ∈ A, Success V A H R γ T g D Φ δ

/-- Prediction along paths for every prescribed cost. -/
@[expose] def GuidedIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ R ∈ omegaFunsIn V, ∃ H ∈ V, Majorants V (aleph1In V) H ∧
    ∃ γ ∈ V, ZFSet.IsFunc (finSeqs (aleph1In V)) ω₀ γ ∧
      ∃ T ∈ V, Predicts V (aleph1In V) H R γ T

end TopologyByExample.Forcing.FanIteration
