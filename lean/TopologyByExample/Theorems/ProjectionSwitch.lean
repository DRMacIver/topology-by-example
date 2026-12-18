/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
import Mathlib.Tactic.FinCases

/-!
# Independent choices of properties in finite sums

Use one-based labels for the requested changes. A component homeomorphic to
the unit interval controls the fixed point property for homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

/-- Sixteen properties that can be changed individually in a sum. -/
@[expose] def free : List ℕ := [2,6,8,9,10,12,15,16,19,21,22,23,25,27,29,31]

/-- The signs for a space changing one answer, or for a neutral space when k = 0. -/
@[expose] def SwitchValues (k : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ i : Fin 32, i.val + 1 ∈ free →
    (property X i ↔ if i.val + 1 = 16 then k = 16 else k ≠ i.val + 1)

/-- One space making the requested change and admitting no clopen copy of the interval. -/
@[expose] def Switch (k : ℕ) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), MarkerAvoids unitInterval X ∧ SwitchValues k X

/-- A totally disconnected space has no clopen copy of the interval. -/
theorem avoids_of_totallyDisconnected (X : Type) [TopologicalSpace X]
    [TotallyDisconnectedSpace X] : MarkerAvoids unitInterval X := by
  rintro S _ ⟨e⟩
  have := e.surjective.connectedSpace e.continuous
  have : Subsingleton S := subsingleton_of_preconnected_totallyDisconnected
  exact zero_ne_one (e.injective (Subsingleton.elim (e 0) (e 1)))

end TopologyByExample.IndependentProjection
