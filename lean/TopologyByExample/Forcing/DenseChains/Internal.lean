/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Chains meeting dense families in a transitive model

Use a set of pairs to code the list of dense families. Both indices and potential members
of the families are subsets of the natural numbers. A chain is a set of infinite subsets
linearly preordered by inclusion modulo finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DenseChain

open TransitiveModel

/-- The relation `D` lists families which are dense below every infinite subset of the naturals. -/
@[expose] def DenseList (R D : ZFSet.{u}) : Prop :=
  ∀ i ∈ R, ∀ A ∈ R, IsInfiniteSubOmega A →
    ∃ B ∈ R, IsInfiniteSubOmega B ∧ B ⊆ A ∧ ZFSet.pair i B ∈ D

/-- A family linearly preordered by almost inclusion. -/
@[expose] def Chain (C : ZFSet.{u}) : Prop :=
  (∀ B ∈ C, IsInfiniteSubOmega B) ∧
    ∀ B ∈ C, ∀ A ∈ C, AlmostSubset B A ∨ AlmostSubset A B

/-- Every list of dense families indexed by the reals has a chain meeting all its entries. -/
@[expose] def PrincipleIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ D ∈ M, DenseList (powersetIn M ZFSet.omega) D →
    ∃ C ∈ powersetIn M (powersetIn M ZFSet.omega), Chain C ∧
      ∀ i ∈ powersetIn M ZFSet.omega, ∃ B ∈ C, ZFSet.pair i B ∈ D

/-- A closed formula for the chain principle. -/
theorem PrincipleIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ PrincipleIn M :=
  HasSentence.of_uniform (by unfold PrincipleIn DenseList Chain; uform_auto)

end TopologyByExample.Forcing.DenseChain
