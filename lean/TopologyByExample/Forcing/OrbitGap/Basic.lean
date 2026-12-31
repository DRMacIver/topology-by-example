/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import Mathlib.Data.Set.Finite.Basic

/-!
# Separators after restriction to one set of integers

For each orthogonal pair of ground families, a separator in the extension is required
only on the part of each member lying in `c`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OrbitGap

/-- The two families are taken from the ground model. The separating subset of
the integers can be chosen in the larger model. -/
def Separates (V N : Set ZFSet.{u}) (c : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, (∀ p ∈ A, p ⊆ ZFSet.omega) →
  ∀ D ∈ V, (∀ p ∈ D, p ⊆ ZFSet.omega) →
  (∀ p ∈ A, ∀ q ∈ D, {m | m ∈ p ∩ q}.Finite) →
    ∃ s ∈ N, s ⊆ ZFSet.omega ∧
      (∀ p ∈ A, AlmostSubset (p ∩ c) s) ∧
      ∀ q ∈ D, AlmostSubset ((q ∩ c) ∩ s) ∅

end TopologyByExample.Forcing.OrbitGap
