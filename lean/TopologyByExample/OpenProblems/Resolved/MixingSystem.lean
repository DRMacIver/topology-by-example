/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Minimal systems whose product with the inverse is transitive

A system is an action of the integers by continuous maps such that forward and backward orbits
are dense and the product of the action with its inverse is topologically transitive.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.MixingSystem

/-- A minimal action of the integers whose product with the inverse action is topologically
transitive. -/
structure System (Ω : Type*) [TopologicalSpace Ω] where
  /-- The action. -/
  s : ℤ → Ω → Ω
  continuous_s : ∀ n, Continuous (s n)
  s_zero : ∀ ω, s 0 ω = ω
  s_add : ∀ m n ω, s (m + n) ω = s m (s n ω)
  forward : ∀ (ω : Ω) (U : Set Ω), IsOpen U → U.Nonempty → ∀ N : ℤ, ∃ n, N ≤ n ∧ s n ω ∈ U
  backward : ∀ (ω : Ω) (U : Set Ω), IsOpen U → U.Nonempty → ∀ N : ℤ, ∃ n, n ≤ N ∧ s n ω ∈ U
  transitive : ∀ U₁ V₁ U₂ V₂ : Set Ω, IsOpen U₁ → IsOpen V₁ → IsOpen U₂ → IsOpen V₂ →
    U₁.Nonempty → V₁.Nonempty → U₂.Nonempty → V₂.Nonempty →
    ∃ n, (∃ x ∈ U₁, s n x ∈ V₁) ∧ ∃ y ∈ U₂, s (-n) y ∈ V₂

end TopologyByExample.OpenProblems.Resolved.MixingSystem
