/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.Sentences.Cardinals

/-!
# Separation and covering properties in a transitive model

All the closed sets in the statements below are taken from the power
set in the model. For Gδ sets we use the membership test for the
intersection so that the empty intersection is the whole carrier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable (M : Set ZFSet.{u}) [TransitiveZF M]

/-- Disjoint open sets containing the two given sets. -/
def Separates (τ S T : ZFSet.{u}) : Prop :=
  ∃ U ∈ τ, ∃ V ∈ τ, S ⊆ U ∧ T ⊆ V ∧ ∀ x ∈ U, x ∉ V

/-- Disjoint closed sets have disjoint open neighbourhoods. -/
def Normal (X τ : ZFSet.{u}) : Prop :=
  ∀ S ∈ powersetIn M X, ∀ T ∈ powersetIn M X, X \ S ∈ τ → X \ T ∈ τ →
    (∀ x ∈ S, x ∉ T) → Separates τ S T

/-- A set is a countable intersection of open sets in the model. -/
def GDelta (X τ S : ZFSet.{u}) : Prop :=
  ∃ 𝒢 ∈ powersetIn M τ, IsCountableIn M 𝒢 ∧ ∀ x ∈ X, (x ∈ S ↔ ∀ U ∈ 𝒢, x ∈ U)

/-- Normality with all closed sets Gδ. -/
def PerfectlyNormal (X τ : ZFSet.{u}) : Prop :=
  Normal M X τ ∧ ∀ S ∈ powersetIn M X, X \ S ∈ τ → GDelta M X τ S

/-- Separated sets have disjoint open neighbourhoods. -/
def CompletelyNormal (X τ : ZFSet.{u}) : Prop :=
  ∀ S ∈ powersetIn M X, ∀ T ∈ powersetIn M X,
    (∀ x ∈ T, ¬ Adherent τ S x) → (∀ x ∈ S, ¬ Adherent τ T x) → Separates τ S T

/-- Each of two distinct points has an open neighbourhood omitting the other. -/
def T1 (X τ : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ U ∈ τ, x ∈ U ∧ y ∉ U

/-- Each point has a countable base of open neighbourhoods. -/
def FirstCountable (X τ : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∃ ℬ ∈ powersetIn M τ, IsCountableIn M ℬ ∧ (∀ B ∈ ℬ, x ∈ B) ∧
    ∀ U ∈ τ, x ∈ U → ∃ B ∈ ℬ, B ⊆ U

/-- Every point of the subset is isolated within it. -/
def DiscreteIn (τ D : ZFSet.{u}) : Prop :=
  ∀ x ∈ D, ∃ U ∈ τ, x ∈ U ∧ ∀ y ∈ D, y ∈ U → y = x

/-- An internal assignment of pairwise disjoint open neighbourhoods. -/
def DisjointExpansion (X τ D : ZFSet.{u}) : Prop :=
  ∃ f ∈ funsIn M D (powersetIn M X), (∀ x ∈ D, apply f x ∈ τ ∧ x ∈ apply f x) ∧
    ∀ x ∈ D, ∀ y ∈ D, x ≠ y → ∀ z ∈ apply f x, z ∉ apply f y

/-- Every perfectly normal compact Hausdorff space is separable. -/
def L : Prop := ForSpaces M fun X τ ↦ Compact M X τ → Hausdorff X τ →
  PerfectlyNormal M X τ → Separable M X τ

/-- Perfectly normal countably compact spaces are compact, with no further separation axiom. -/
def N : Prop := ForSpaces M fun X τ ↦ PerfectlyNormal M X τ →
  CountablyCompact M X τ → Compact M X τ

/-- Every hereditarily separable compact Hausdorff space is perfectly normal. -/
def K : Prop := ForSpaces M fun X τ ↦ Compact M X τ → Hausdorff X τ →
  HereditarilySeparable M X τ → PerfectlyNormal M X τ

/-- Every completely normal compact Hausdorff space is sequentially compact. -/
def B : Prop := ForSpaces M fun X τ ↦ Compact M X τ → Hausdorff X τ →
  CompletelyNormal M X τ → SeqCompact M X τ

/-- Every separable completely normal compact Hausdorff space is countably tight. -/
def J : Prop := ForSpaces M fun X τ ↦ Compact M X τ → Hausdorff X τ →
  Separable M X τ → CompletelyNormal M X τ → CountablyTight M X τ

/-- Every normal first countable T₁ space is ℵ₁-collectionwise Hausdorff. -/
def F : Prop := ForSpaces M fun X τ ↦ Normal M X τ → T1 X τ →
  FirstCountable M X τ → ∀ D ∈ powersetIn M X, X \ D ∈ τ → DiscreteIn τ D →
    HasInjectionIn M D (aleph1In M) → DisjointExpansion M X τ D

end TopologyByExample.Forcing.Internal
