/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.InfiniteSets
public import TopologyByExample.Forcing.Cardinals.CountableCovers
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countably generated cuts

The ideal of sets in a Boolean algebra that a given real almost contains is
controlled by a countable cofinal subfamily. To extend a partial isomorphism
we need to realise two such ideals simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

/-- The subsets of the natural numbers in the model. -/
abbrev subsets (V : Set ZFSet.{u}) [TransitiveModel V] := powersetIn V ZFSet.omega

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x y : ZFSet.{u}}

theorem subsets_mem : subsets V ∈ V := powersetIn_mem omega_mem

theorem mem_subsets : x ∈ subsets V ↔ x ∈ V ∧ x ⊆ ZFSet.omega := mem_powersetIn omega_mem

theorem zero_mem : (∅ : ZFSet.{u}) ∈ subsets V :=
  mem_subsets.mpr ⟨empty_mem _, ZFSet.empty_subset _⟩

theorem compl_mem (hx : x ∈ subsets V) : ZFSet.omega \ x ∈ subsets V :=
  mem_subsets.mpr ⟨sdiff_mem omega_mem (mem_subsets.mp hx).1,
    fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩

theorem join_mem (hx : x ∈ subsets V) (hy : y ∈ subsets V) : x ∪ y ∈ subsets V := by
  obtain ⟨hx, hs⟩ := mem_subsets.mp hx
  obtain ⟨hy, ht⟩ := mem_subsets.mp hy
  exact mem_subsets.mpr ⟨union_mem hx hy, fun _ h ↦ (ZFSet.mem_union.mp h).elim (@hs _) (@ht _)⟩

/-- A countable family in the cut on `A` determined by `x`, cofinal modulo finite sets. -/
def Basis (V : Set ZFSet.{u}) (A x C : ZFSet.{u}) : Prop :=
  C ⊆ A ∧ IsCountableIn V C ∧ (∀ a ∈ C, AlmostSubset a x) ∧
    ∀ a ∈ A, AlmostSubset a x → ∃ c ∈ C, AlmostSubset a c

/-- All cuts on `A` determined by members of `B` have countable cofinal families. -/
def Cuts (V : Set ZFSet.{u}) (A B : ZFSet.{u}) : Prop :=
  ∀ x ∈ B, ∃ C ∈ V, Basis V A x C

/-- Realise the two specified countably generated ideals on small families. -/
def Interpolates (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ B ∈ V, B ⊆ subsets V → HasInjectionIn V B (aleph1In V) →
  ∀ P ∈ V, P ⊆ B → IsCountableIn V P → ∅ ∈ P →
    (∀ p ∈ P, ∀ q ∈ P, ∃ r ∈ P, AlmostSubset (p ∪ q) r) →
  ∀ Q ∈ V, Q ⊆ B → IsCountableIn V Q → ∅ ∈ Q →
    (∀ p ∈ Q, ∀ q ∈ Q, ∃ r ∈ Q, AlmostSubset (p ∪ q) r) →
    (∀ p ∈ P, ∀ q ∈ Q, AlmostSubset p (ZFSet.omega \ q)) →
  ∃ y ∈ subsets V, ∀ b ∈ B,
    (AlmostSubset b y ↔ ∃ p ∈ P, AlmostSubset b p) ∧
    (AlmostSubset b (ZFSet.omega \ y) ↔ ∃ q ∈ Q, AlmostSubset b q)

end TopologyByExample.Forcing.TraceAut
