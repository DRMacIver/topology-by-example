/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Three internal principles for Menger products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- An internally small family of infinite subsets of ω reaps every
subset of ω in the model. -/
def MillerReapingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ B ∈ M, HasInjectionIn M B (aleph1In M) ∧ (∀ b ∈ B, IsInfiniteSubOmega b) ∧
    ∀ x ∈ powersetIn M ZFSet.omega, ∃ b ∈ B, b ⊆ x ∨ b ∩ x = ∅

/-- For at most ℵ₁ families satisfying the interval condition in the model,
one infinite subset of ω in the model is almost contained in a member of
each family. -/
def MillerGroupingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ D ∈ M, HasInjectionIn M D (aleph1In M) →
    (∀ d ∈ D, d ⊆ powersetIn M ZFSet.omega ∧
      ∀ f ∈ omegaFunsIn M, ∃ a ∈ d, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ apply f n → i ∈ a) →
    ∃ b ∈ M, IsInfiniteSubOmega b ∧ ∀ d ∈ D, ∃ a ∈ d, AlmostSubset b a

/-- Simultaneous approximation by finite prefixes in the model, for every
internal assignment of at most ℵ₁ tests to each sequence of subsets of ω. -/
def MillerApproximationIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ F ∈ M, ZFSet.IsFunc (funsIn M ZFSet.omega (powersetIn M ZFSet.omega))
    (powersetIn M (omegaFunsIn M)) F →
    (∀ a ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega),
      HasInjectionIn M (apply F a) (aleph1In M)) →
    ∃ d ∈ omegaFunsIn M, ∀ x ∈ powersetIn M ZFSet.omega,
      ∃ a ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega),
        ∀ b ∈ apply F a, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
          ∀ i ∈ apply b n, (i ∈ x ↔ i ∈ apply a n)

end TopologyByExample.Forcing
