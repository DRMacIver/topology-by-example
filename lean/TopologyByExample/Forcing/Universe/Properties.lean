/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing

/-!
# Thirteen properties of a universe

The topological statements classified in `notes/forcing/universe-properties.md` have exact
set-theoretic translations. This file states three which are not elsewhere, about Borel's
conjecture, `Q`-sets and partitions into closed sets, and collects the thirteen in
`UniverseProfile`.

Closed subsets of Cantor space are given by sets of finite binary sequences, through
`InTreeBody`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A nested family of at most ℵ₁ sequences bounded by the identity is countable
if, after each reindexing, two predictors together hit each sequence infinitely often.
The cardinal bounds, functions and predictors are internal to the model. -/
def BorelIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, X ⊆ omegaFunsIn M → HasInjectionIn M X (aleph1In M) →
    (∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i) →
    (∀ x ∈ X, ∀ y ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j →
      apply x j = apply y j → apply x i = apply y i) →
    (∀ f ∈ omegaFunsIn M, ∃ g ∈ omegaFunsIn M, ∃ h ∈ omegaFunsIn M,
      ∀ x ∈ X, ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        N ⊆ n ∧ (apply x (apply f n) = apply g n ∨ apply x (apply f n) = apply h n)) →
    IsCountableIn M X

/-- A subset of `X` is relatively `F_σ` if it is the trace of a union of countably many closed
sets. In a `Q`-set of reals every subset is relatively `F_σ`. -/
def IsQSetIn (M : Set ZFSet.{u}) [TransitiveModel M] (X : ZFSet.{u}) : Prop :=
  X ⊆ cantorRealsIn M ∧ ∀ A ∈ M, A ⊆ X → ∃ ℱ ∈ M, IsCountableIn M ℱ ∧ ∀ x ∈ X,
    x ∈ A ↔ ∃ T ∈ ℱ, InTreeBody x T

/-- There is an uncountable `Q`-set of reals. -/
def ExistsQSetIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ X ∈ M, ¬ IsCountableIn M X ∧ IsQSetIn M X

/-- Cantor space is the union of `ℵ₁` disjoint nonempty closed sets. The family `𝒦` contains
one code for each set, so it is uncountable. -/
def ClosedPartitionIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ 𝒦 ∈ M, HasInjectionIn M 𝒦 (aleph1In M) ∧ ¬ IsCountableIn M 𝒦 ∧
    (∀ T ∈ 𝒦, ∃ x ∈ cantorRealsIn M, InTreeBody x T) ∧
    ∀ x ∈ cantorRealsIn M, ∃! T, T ∈ 𝒦 ∧ InTreeBody x T

/-- Truth values for the thirteen properties, in the order of the classification. -/
structure UniverseProfile where
  /-- CH. -/
  ch : Bool
  /-- `2^ℵ₁ > 𝔠`. -/
  largePower : Bool
  /-- `𝔰 = ℵ₁`. -/
  smallSplitting : Bool
  /-- `𝔱 > ℵ₁`. -/
  largeTower : Bool
  /-- `𝔟 > ℵ₁`. -/
  largeBounding : Bool
  /-- `𝔡 > ℵ₁`. -/
  largeDominating : Bool
  /-- `cov(ℳ) > ℵ₁`. -/
  largeCovering : Bool
  /-- `non(ℳ) > ℵ₁`. -/
  largeUniformity : Bool
  /-- Every `Q`-set of reals is countable. -/
  noQSet : Bool
  /-- Borel's conjecture. -/
  borel : Bool
  /-- `MA(ℵ₁)`. -/
  martin : Bool
  /-- Souslin's hypothesis. -/
  souslinHypothesis : Bool
  /-- Cantor space is the union of `ℵ₁` disjoint nonempty closed sets. -/
  closedPartition : Bool
  deriving DecidableEq

/-- The model `M` has the thirteen truth values given by `v`. -/
structure UniverseProfile.Holds (v : UniverseProfile) (M : Set ZFSet.{u}) [TransitiveModel M] :
    Prop where
  ch : v.ch ↔ CHIn M
  largePower : v.largePower ↔ ¬ PowerAleph1EqContinuumIn M
  smallSplitting : v.smallSplitting ↔ SplittingNumberEqAleph1In M
  largeTower : v.largeTower ↔ ¬ TowerNumberEqAleph1In M
  largeBounding : v.largeBounding ↔ ¬ BoundingNumberEqAleph1In M
  largeDominating : v.largeDominating ↔ ¬ DominatingNumberEqAleph1In M
  largeCovering : v.largeCovering ↔ ¬ MeagreCoveringEqAleph1In M
  largeUniformity : v.largeUniformity ↔ ¬ MeagreUniformityEqAleph1In M
  noQSet : v.noQSet ↔ ¬ ExistsQSetIn M
  borel : v.borel ↔ BorelIn M
  martin : v.martin ↔ MartinAxiomAleph1In M
  souslinHypothesis : v.souslinHypothesis ↔ ¬ ExistsBinarySouslinTreeIn M
  closedPartition : v.closedPartition ↔ ClosedPartitionIn M

/-- Some countable transitive model of ZFC has the truth values given by `v`. -/
def UniverseProfile.Realised (v : UniverseProfile) : Prop :=
  ∃ M : CTM.{u}, v.Holds M.carrier

end TopologyByExample.Forcing
