/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetLanguage

/-!
# Topology in the language of membership

Every variable, including a subfamily of opens, ranges over the domain
of the structure. The formulas and their interpretation lemmas require
no axioms. Existence of a power set is used separately when needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


/-- A family consists of all subsets of X. -/
def Power (X D : M.Domain) : Prop := ∀ Y, Y ∈ D ↔ Y ⊆ X

derive_membership Power

/-- A family of subsets of X. -/
def Family (X 𝒰 : M.Domain) : Prop := ∀ U ∈ 𝒰, U ⊆ X

derive_membership Family

/-- Membership in the opens, closed under intersections and arbitrary internal unions. -/
def IsTopology (X τ : M.Domain) : Prop :=
  Family M X τ ∧ X ∈ τ ∧
    (∀ U ∈ τ, ∀ V ∈ τ, ∃ W ∈ τ, ∀ x, x ∈ W ↔ x ∈ U ∧ x ∈ V) ∧
    ∀ 𝒰, 𝒰 ⊆ τ → ∃ U ∈ τ, M.UnionOf 𝒰 U

derive_membership IsTopology

/-- Quantify over all spaces in the model. -/
def ForSpaces (P : M.Domain → M.Domain → Prop) : Prop :=
  ∀ X τ, IsTopology M X τ → P X τ

/-- Every point of X lies in a member of this family. -/
def Covers (X 𝒰 : M.Domain) : Prop := ∀ x ∈ X, ∃ U ∈ 𝒰, x ∈ U

derive_membership Covers

/-- Finiteness relative to the model's natural numbers w. -/
def Finite (w A : M.Domain) : Prop := ∃ n ∈ w, M.BoundedBy A n

derive_membership Finite

/-- Some finite subfamily still covers X. -/
def Subcover (w X 𝒰 : M.Domain) : Prop :=
  ∃ 𝒱, 𝒱 ⊆ 𝒰 ∧ Finite M w 𝒱 ∧ Covers M X 𝒱

derive_membership Subcover

/-- Every open cover has a finite subcover. -/
def Compact (w X τ : M.Domain) : Prop :=
  ∀ 𝒰, 𝒰 ⊆ τ → Covers M X 𝒰 → Subcover M w X 𝒰

derive_membership Compact

/-- Every open cover admitting an injection into ω has a finite subcover. -/
def CountablyCompact (w X τ : M.Domain) : Prop :=
  ∀ 𝒰, 𝒰 ⊆ τ → M.BoundedBy 𝒰 w → Covers M X 𝒰 → Subcover M w X 𝒰

derive_membership CountablyCompact

/-- Distinct points have disjoint open neighbourhoods. -/
def Hausdorff (X τ : M.Domain) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ U ∈ τ, x ∈ U ∧ ∃ V ∈ τ, y ∈ V ∧ ∀ z ∈ U, z ∉ V

derive_membership Hausdorff

/-- Every open neighbourhood of x meets A. -/
def Adherent (τ A x : M.Domain) : Prop := ∀ U ∈ τ, x ∈ U → ∃ y ∈ A, y ∈ U

derive_membership Adherent

/-- Each point of a closure is adherent to a countable subset. -/
def CountablyTight (w X τ : M.Domain) : Prop :=
  ∀ A, A ⊆ X → ∀ x ∈ X, Adherent M τ A x →
    ∃ B, B ⊆ A ∧ M.BoundedBy B w ∧ Adherent M τ B x

derive_membership CountablyTight

/-- There is a dense subset admitting an injection into ω. -/
def Separable (w X τ : M.Domain) : Prop :=
  ∃ D, D ⊆ X ∧ M.BoundedBy D w ∧ ∀ x ∈ X, Adherent M τ D x

derive_membership Separable

/-- Every subspace is separable, tested using ambient open neighbourhoods. -/
def HereditarilySeparable (w X τ : M.Domain) : Prop :=
  ∀ Y, Y ⊆ X → Separable M w Y τ

derive_membership HereditarilySeparable

/-- The carrier admits an injection into the internal powerset of ω. -/
def Small (w X : M.Domain) : Prop := ∃ R, Power M w R ∧ M.BoundedBy X R

derive_membership Small

end TopologyByExample.Forcing.MembershipModel.Topology
