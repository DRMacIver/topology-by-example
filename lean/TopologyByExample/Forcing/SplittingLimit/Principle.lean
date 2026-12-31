/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Cardinals.AlephOne

/-!
# Capturing inside a transitive model

A point of the binary cube is represented by its set of positive coordinates. The finite
tests for closedness and for accumulation use this same representation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Two binary points agree on a given set of coordinates. -/
def Capturing.Agree (s x y : ZFSet.{u}) : Prop := ∀ i ∈ s, i ∈ x ↔ i ∈ y

/-- The capturing principle on the first uncountable ordinal of a model. -/
def CapturingIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ K ∈ V, K ⊆ powersetIn V (aleph1In V) ∧ K ≠ ∅ ∧
    (∀ x ∈ powersetIn V (aleph1In V),
      (∀ s ∈ finSubsetsIn V (aleph1In V), ∃ y ∈ K, Capturing.Agree s y x) → x ∈ K) ∧
    (∀ x ∈ K, ∀ a ∈ aleph1In V, ∃ y ∈ K, Capturing.Agree a y x ∧ y ≠ x) ∧
    ∀ y ∈ funsIn V (aleph1In V) K,
      ∀ f ∈ funsIn V (aleph1In V) (aleph1In V), ∃ a ∈ aleph1In V,
        a ≠ ∅ ∧ (∀ j ∈ a, apply f j ∈ a) ∧ ∀ x ∈ K,
          (∀ s ∈ finSubsetsIn V a, ∃ j ∈ a,
            Capturing.Agree s (apply y j) x ∧ ¬Capturing.Agree a (apply y j) x) →
          ∀ s ∈ finSubsetsIn V (aleph1In V), ∃ j ∈ a,
            Capturing.Agree s (apply y j) x ∧ apply y j ≠ x

end TopologyByExample.Forcing
