/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Defs.Basic

/-!
# Profile families closed under unions of changes

A family is specified by its initial signs, fixed positions and a predicate
on lists of changes. The same interface supports independent constructions
on different lists of properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- A certificate for a family of profiles closed under finite unions of
changes. The reference profile fails precisely the properties in `negative`.
The labels in `fixed` may not be changed by a generator. -/
@[expose] def UnionProfileFamily (n : ℕ)
    (P : (X : Type) → [TopologicalSpace X] → Fin n → Prop) (seed : List ℕ → Prop)
    (negative fixed : List ℕ) : Prop :=
  ∀ ts : List (List ℕ), (∀ t ∈ ts, seed t) → (∀ j ∈ fixed, ¬ ∃ t ∈ ts, j ∈ t) →
    ∃ (X : Type) (_ : TopologicalSpace X), ∀ i : Fin n,
      P X i ↔ if i.val + 1 ∈ negative then (∃ t ∈ ts, i.val + 1 ∈ t)
        else ¬ ∃ t ∈ ts, i.val + 1 ∈ t

end TopologyByExample
