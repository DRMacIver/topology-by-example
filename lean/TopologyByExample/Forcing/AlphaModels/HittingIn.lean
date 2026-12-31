/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.SmallHitting

/-!
# Small hitting subfamilies in a transitive model

We state in a transitive model that every `ω`-hitting family has a hitting subfamily of size at most
`ℵ₁`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

/-- A family is hitting if each infinite subset of `ω` in the model meets one of its members in an
infinite set. -/
def HittingIn (M : Set ZFSet.{u}) (G : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, IsInfiniteSubOmega A → ∃ B ∈ G, ∀ m ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ i ∈ A ∧ i ∈ B

/-- Every `ω`-hitting family of infinite subsets of `ω` has a hitting subfamily of size at most
`ℵ₁`. -/
def SmallHittingSubfamiliesIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ H ∈ M, (∀ B ∈ H, IsInfiniteSubOmega B) → OmegaHittingIn M H →
    ∃ G ∈ M, G ⊆ H ∧ HasInjectionIn M G (aleph1In M) ∧ HittingIn M G

/-- No unbounded family of functions injects into `G`. -/
def BelowBoundingIn (M : Set ZFSet.{u}) [TransitiveModel M] (G : ZFSet.{u}) : Prop :=
  ∀ F ∈ M, IsUnboundedIn M F → ¬ HasInjectionIn M F G

/-- Every `ω`-hitting family of infinite subsets of `ω` has a hitting subfamily of size less
than `𝔟`. -/
def HittingBelowBoundingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ H ∈ M, (∀ B ∈ H, IsInfiniteSubOmega B) → OmegaHittingIn M H →
    ∃ G ∈ M, G ⊆ H ∧ BelowBoundingIn M G ∧ HittingIn M G

end TopologyByExample.Forcing
