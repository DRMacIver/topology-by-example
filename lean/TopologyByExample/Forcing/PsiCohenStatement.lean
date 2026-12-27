/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne

/-!
# A matrix obstruction to separating countable subfamilies

In an array of ω₂ subsets of ω there are countably many rows such that
any subset of ω meeting all those rows infinitely meets at least one other
row infinitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PsiCohen

open TransitiveModel

/-- The set of integers Z meets row i of X in an unbounded set of integers. -/
def Many (w X Z i : ZFSet.{u}) : Prop :=
  ∀ k ∈ w, ∃ n ∈ w, k ∈ n ∧ n ∈ Z ∧ ZFSet.pair i n ∈ X

/-- An array indexed by I has countably many rows which cannot be singled
out by infinite intersection with a set of integers. -/
def NoPartitionAt (N : Set ZFSet.{u}) (w I : ZFSet.{u}) : Prop :=
  ∀ X ∈ N, ∃ B ∈ N, B ⊆ I ∧ HasInjectionIn N B w ∧
    ∀ Z ∈ N, (∀ i ∈ B, Many w X Z i) → ∃ j ∈ I, j ∉ B ∧ Many w X Z j

/-- The matrix obstruction at the second uncountable cardinal. -/
def NoPartitionIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  NoPartitionAt N ZFSet.omega (aleph2In N)

end TopologyByExample.Forcing.PsiCohen
