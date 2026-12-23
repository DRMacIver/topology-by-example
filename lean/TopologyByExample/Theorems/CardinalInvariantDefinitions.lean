/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
/-!
# Cardinal invariants of a topology

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- The *pseudocharacter* `ψ(X)` (for `T₁` spaces): minimum `κ` such that every singleton is
an intersection of at most `κ` open sets. -/
noncomputable def topPseudocharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, sInf {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 = κ}

/-- The *tightness* `t(X)`: minimum `κ` such that `x ∈ closure A` implies `x ∈ closure B` for
some `B ⊆ A` with `#B ≤ κ`. -/
noncomputable def topTightness (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ (A : Set X) (x : X), x ∈ closure A →
    ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}

/-- The *Lindelöf degree* `L(X)`: minimum `κ` such that every open cover has a subcover of
cardinality at most `κ`. -/
noncomputable def topLindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ}

/-- The *`π`-character* `πχ(x, X)` at `x : X`: minimum cardinality of a local `π`-base at `x`. -/
noncomputable def topPiCharacterAt (X : Type u) [TopologicalSpace X] (x : X) : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ P : Set (Set X),
    (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
    (∀ V, IsOpen V → x ∈ V → ∃ U ∈ P, U ⊆ V) ∧ #P = κ}

/-- The *`π`-character* `πχ(X) = sup_{x ∈ X} πχ(x, X)`. -/
noncomputable def topPiCharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, topPiCharacterAt X x

/-- The *weight* `w(X)` of a topological space: the minimum cardinality of a topological basis
(the raw, unfloored cardinal given by `sInf`). -/
noncomputable def topWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}

/-- The *cellularity* `c(X)` (Souslin number): the supremum of cardinalities of pairwise
disjoint families of nonempty open sets. -/
noncomputable def topCellularity (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ}

/-- The *extent* `e(X)`: supremum of cardinalities of closed discrete subspaces of `X`. -/
noncomputable def topExtent (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ #D = κ}

/-- The *spread* `s(X)`: supremum of cardinalities of discrete subspaces of `X`. -/
noncomputable def topSpread (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ D : Set X, IsDiscrete D ∧ #D = κ}

/-- The *`π`-weight* `πw(X)`: minimum cardinality of a `π`-base (family of nonempty open sets
such that every nonempty open set contains one). -/
noncomputable def topPiWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ P : Set (Set X),
    (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
    (∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧ #P = κ}

/-- The number of open subsets `o(X)` of `X`. -/
noncomputable def openSetCount (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  #{U : Set X | IsOpen U}

end TopologyByExample.OpenProblems
