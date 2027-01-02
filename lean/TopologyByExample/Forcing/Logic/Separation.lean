/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Sequences

/-!
# Separation in the membership language

Separation and countability are expressed directly using the open sets
of the model. For complete normality we test separated pairs of subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


/-- Two disjoint opens contain S and T respectively. -/
def Separates (τ S T : M.Domain) : Prop :=
  ∃ U ∈ τ, ∃ V ∈ τ, S ⊆ U ∧ T ⊆ V ∧ ∀ x ∈ U, x ∉ V

derive_membership Separates

/-- Disjoint closed sets have disjoint open neighbourhoods. -/
def Normal (X τ : M.Domain) : Prop :=
  ∀ S, S ⊆ X → ∀ T, T ⊆ X → Closed M X τ S → Closed M X τ T →
    (∀ x ∈ S, x ∉ T) → Separates M τ S T

derive_membership Normal

/-- A countable family of opens cuts out S inside X. -/
def GDelta (w X τ S : M.Domain) : Prop :=
  ∃ D, D ⊆ τ ∧ M.BoundedBy D w ∧ ∀ x ∈ X, (x ∈ S ↔ ∀ U ∈ D, x ∈ U)

derive_membership GDelta

/-- The space is normal and each closed set is a countable intersection of opens. -/
def PerfectlyNormal (w X τ : M.Domain) : Prop :=
  Normal M X τ ∧ ∀ S, S ⊆ X → Closed M X τ S → GDelta M w X τ S

derive_membership PerfectlyNormal

/-- Separated subsets have disjoint open neighbourhoods. -/
def CompletelyNormal (X τ : M.Domain) : Prop :=
  ∀ S, S ⊆ X → ∀ T, T ⊆ X → (∀ x ∈ T, ¬ Adherent M τ S x) →
    (∀ x ∈ S, ¬ Adherent M τ T x) → Separates M τ S T

derive_membership CompletelyNormal

/-- For each ordered pair of distinct points some open contains just the first. -/
def T1 (X τ : M.Domain) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ U ∈ τ, x ∈ U ∧ y ∉ U

derive_membership T1

/-- Every point has a countable neighbourhood base. -/
def FirstCountable (w X τ : M.Domain) : Prop :=
  ∀ x ∈ X, ∃ D, D ⊆ τ ∧ M.BoundedBy D w ∧ (∀ U ∈ D, x ∈ U) ∧
    ∀ U ∈ τ, x ∈ U → ∃ B ∈ D, B ⊆ U

derive_membership FirstCountable

/-- Each point of the subset is isolated in the subspace. -/
def DiscreteIn (τ D : M.Domain) : Prop :=
  ∀ x ∈ D, ∃ U ∈ τ, x ∈ U ∧ ∀ y ∈ D, y ∈ U → y = x

derive_membership DiscreteIn

/-- Perfectly normal compact Hausdorff spaces are separable. -/
def L : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  Compact M w X τ → Hausdorff M X τ → PerfectlyNormal M w X τ → Separable M w X τ

derive_membership L unfolding ForSpaces

/-- Perfectly normal countably compact spaces are compact. -/
def N : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  PerfectlyNormal M w X τ → CountablyCompact M w X τ → Compact M w X τ

derive_membership N unfolding ForSpaces

/-- Hereditarily separable compact Hausdorff spaces are perfectly normal. -/
def K : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  Compact M w X τ → Hausdorff M X τ → HereditarilySeparable M w X τ → PerfectlyNormal M w X τ

derive_membership K unfolding ForSpaces

/-- Completely normal compact Hausdorff spaces are sequentially compact. -/
def B : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  Compact M w X τ → Hausdorff M X τ → CompletelyNormal M X τ → SeqCompact M w X τ

derive_membership B unfolding ForSpaces

/-- Separable completely normal compact Hausdorff spaces have countable tightness. -/
def J : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  Compact M w X τ → Hausdorff M X τ → Separable M w X τ → CompletelyNormal M X τ →
    CountablyTight M w X τ

derive_membership J unfolding ForSpaces

end TopologyByExample.Forcing.MembershipModel.Topology
