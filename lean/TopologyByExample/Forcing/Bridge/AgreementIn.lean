/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Sparse agreement in a transitive model

Both the upper bound on the size of the family and the countability of the
set of exceptions are witnessed by injections belonging to the model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing

/-- A family of at most ℵ₁ functions bounded by the identity with pairwise
separation on entire coordinate classes admits a reindexing after which
every function agrees infinitely often with at most countably many of them. -/
@[expose] public def SparseAgreementIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, X ⊆ omegaFunsIn M → HasInjectionIn M X (aleph1In M) →
    (∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i) →
    (∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i) →
    ∃ f ∈ omegaFunsIn M, ∀ g ∈ omegaFunsIn M, ∃ C ∈ M,
      HasInjectionIn M C ZFSet.omega ∧ ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega,
        ∀ n ∈ ZFSet.omega, N ⊆ n → apply x (apply f n) ≠ apply g n

end TopologyByExample.Forcing
