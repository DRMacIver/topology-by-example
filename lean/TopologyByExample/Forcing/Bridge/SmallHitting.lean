/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Small ω-hitting families in a transitive model

An internal sequence of subsets of ω can be represented by a single relation.
Only ordered pairs of natural numbers in that relation matter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

/-- A family is ω-hitting if for every sequence of infinite subsets of ω in
the model, one member of the family meets every term in an infinite set. -/
def OmegaHittingIn (M : Set ZFSet.{u}) (H : ZFSet.{u}) : Prop :=
  ∀ D ∈ M, (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D) →
      ∃ B ∈ H, ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
        ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D ∧ i ∈ B

/-- Every ω-hitting family of infinite subsets of ω has an ω-hitting
subfamily of size at most ℵ₁. -/
def SmallHittingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ H ∈ M, (∀ B ∈ H, IsInfiniteSubOmega B) → OmegaHittingIn M H →
    ∃ G ∈ M, G ⊆ H ∧ HasInjectionIn M G (aleph1In M) ∧ OmegaHittingIn M G

end TopologyByExample.Forcing
