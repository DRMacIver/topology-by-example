/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
public import TopologyByExample.Forcing.Principles.Sentences

/-!
# Spaces inside a transitive model

A carrier `X` and a topology `τ` are sets of the model. An open set is a member
of `τ`. Covers, subspaces and sequences range over the model's own power sets
and function spaces. In an extension the old open sets may form only a basis.

The predicates take set arguments so that their uniform formulas compose.
The bundled `Space` exposes the same predicates with the membership proofs
attached. The two presentations use the very same sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable (M : Set ZFSet.{u}) [TransitiveZF M]

/-- A topology closed under unions of families in the model. -/
def IsTopology (X τ : ZFSet.{u}) : Prop :=
  (∀ U ∈ τ, U ⊆ X) ∧ X ∈ τ ∧ (∀ U ∈ τ, ∀ V ∈ τ, U ∩ V ∈ τ) ∧
    ∀ 𝒰 ∈ powersetIn M τ, ZFSet.sUnion 𝒰 ∈ τ

/-- A space with a specified code in the model. -/
structure Space where
  /-- The carrier set. -/
  carrier : ZFSet.{u}
  /-- The topology. -/
  opens : ZFSet.{u}
  /-- The carrier belongs to the model. -/
  carrier_mem : carrier ∈ M
  /-- The topology belongs to the model. -/
  opens_mem : opens ∈ M
  /-- The internal topology axioms. -/
  topology : IsTopology M carrier opens

/-- A statement about every space in the model, in the form used for
first-order formulas. Use `ForSpaces.iff_forall` for the bundled version. -/
def ForSpaces (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ X ∈ M, ∀ τ ∈ M, IsTopology M X τ → P X τ

section

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ U V 𝒰 : ZFSet.{u}}

/-- Every open set is contained in the carrier. -/
theorem IsTopology.subset (h : IsTopology M X τ) (hu : U ∈ τ) : U ⊆ X := h.1 _ hu

/-- The whole space is open. -/
theorem IsTopology.univ_open (h : IsTopology M X τ) : X ∈ τ := h.2.1

/-- Two open sets have open intersection. -/
theorem IsTopology.inter (h : IsTopology M X τ) (hu : U ∈ τ) (hv : V ∈ τ) :
    U ∩ V ∈ τ := h.2.2.1 _ hu _ hv

/-- The union of an internal family of opens is open. -/
theorem IsTopology.sUnion (h : IsTopology M X τ) (hs : 𝒰 ∈ powersetIn M τ) :
    ZFSet.sUnion 𝒰 ∈ τ := h.2.2.2 _ hs

variable {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Specialise an assertion to a space without passing its membership proofs. -/
theorem ForSpaces.on (h : ForSpaces M P) (S : Space M) : P S.carrier S.opens :=
  h _ S.carrier_mem _ S.opens_mem S.topology

/-- State proofs about bundled spaces and keep the unbundled formula for interpretation. -/
theorem ForSpaces.iff_forall :
    ForSpaces M P ↔ ∀ S : Space M, P S.carrier S.opens :=
  ⟨ForSpaces.on, fun h X hx τ ht hτ ↦ h ⟨X, τ, hx, ht, hτ⟩⟩

end

/-- A family covers the carrier. -/
def Covers (X 𝒰 : ZFSet.{u}) : Prop := ∀ x ∈ X, ∃ U ∈ 𝒰, x ∈ U

/-- Every internal open cover has a finite subcover. -/
def Compact (X τ : ZFSet.{u}) : Prop :=
  ∀ 𝒰 ∈ powersetIn M τ, Covers X 𝒰 → ∃ 𝒱 ∈ finSubsetsIn M 𝒰, Covers X 𝒱

/-- Every countable open cover in the model has a finite subcover. -/
def CountablyCompact (X τ : ZFSet.{u}) : Prop :=
  ∀ 𝒰 ∈ powersetIn M τ, IsCountableIn M 𝒰 → Covers X 𝒰 →
    ∃ 𝒱 ∈ finSubsetsIn M 𝒰, Covers X 𝒱

/-- Distinct points have disjoint open neighbourhoods. -/
def Hausdorff (X τ : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ U ∈ τ, x ∈ U ∧ ∃ V ∈ τ, y ∈ V ∧ ∀ z ∈ U, z ∉ V

/-- Every open neighbourhood of `x` meets `A`. -/
def Adherent (τ A x : ZFSet.{u}) : Prop :=
  ∀ U ∈ τ, x ∈ U → ∃ y ∈ A, y ∈ U

/-- A point in the closure is in the closure of a countable subset. -/
def CountablyTight (X τ : ZFSet.{u}) : Prop :=
  ∀ A ∈ powersetIn M X, ∀ x ∈ X, Adherent τ A x →
    ∃ B ∈ powersetIn M A, IsCountableIn M B ∧ Adherent τ B x

/-- Some countable subset is dense. -/
def Separable (X τ : ZFSet.{u}) : Prop :=
  ∃ D ∈ powersetIn M X, IsCountableIn M D ∧ ∀ x ∈ X, Adherent τ D x

/-- A dense set in a subspace can be tested against ambient open sets. -/
def HereditarilySeparable (X τ : ZFSet.{u}) : Prop :=
  ∀ Y ∈ powersetIn M X, Separable M Y τ

/-- Convergence to `y` along an infinite set `A` of indices. -/
def ConvergesAlong (τ f A y : ZFSet.{u}) : Prop :=
  ∀ U ∈ τ, y ∈ U → ∃ k ∈ ZFSet.omega, ∀ n ∈ A, k ∈ n → apply f n ∈ U

/-- Every sequence in the model has a convergent subsequence in the model. -/
def SeqCompact (X τ : ZFSet.{u}) : Prop :=
  ∀ f ∈ funsIn M ZFSet.omega X, ∃ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A ∧
    ∃ y ∈ X, ConvergesAlong τ f A y

/-- Every subset containing its sequential limits is closed. -/
def Sequential (X τ : ZFSet.{u}) : Prop :=
  ∀ A ∈ powersetIn M X, (∀ f ∈ funsIn M ZFSet.omega A, ∀ y ∈ X,
    ConvergesAlong τ f ZFSet.omega y → y ∈ A) → X \ A ∈ τ

/-- Size at most the continuum as computed in this model. -/
def Small (X : ZFSet.{u}) : Prop := HasInjectionIn M X (powersetIn M ZFSet.omega)

/-- Every compact Hausdorff space of size at most the continuum is sequentially compact. -/
def T : Prop := ForSpaces M fun X τ ↦ Compact M X τ → Hausdorff X τ →
  Small M X → SeqCompact M X τ

/-- Every countably tight compact Hausdorff space is sequential. -/
def A : Prop := ForSpaces M fun X τ ↦ Compact M X τ → Hausdorff X τ →
  CountablyTight M X τ → Sequential M X τ

/-- Every separable sequentially compact Hausdorff compactum has size at most the continuum. -/
def V : Prop := ForSpaces M fun X τ ↦ Compact M X τ → Hausdorff X τ →
  Separable M X τ → SeqCompact M X τ → Small M X

end TopologyByExample.Forcing.Internal
