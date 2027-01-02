/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CohenAlpha.Traces
public import TopologyByExample.Theorems.CohenRowTraces.Cuts
public import TopologyByExample.Theorems.UniverseProperties.AlphaHittingFamilies

/-!
# Separating the two universal implications in the Cohen model

The trace hypothesis implies the first collapse but at the same
time gives the cardinal inequality needed for the second gap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.SetTheory.CohenRowTraces

open CardinalCharacteristics

/-- The continuum clause of the hypothesis. -/
theorem Hypothesis.continuum (h : Hypothesis) : (𝔠 : Cardinal.{0}) = ℵ_ 2 := h.2.1

/-- The covering number is strictly above the first uncountable cardinal. -/
theorem Hypothesis.cover (h : Hypothesis) : ¬ meagreCoveringNumber = ℵ₁ := h.2.2.ne'

/-- The trace clause determines the bounding number. -/
theorem Hypothesis.bounding (h : Hypothesis) : boundingNumber = ℵ₁ := h.1.bounding

/-- The covering number separates the bounding and dominating numbers. -/
theorem Hypothesis.gap (h : Hypothesis) : boundingNumber < dominatingNumber :=
  h.bounding.trans_lt (h.2.2.trans_le meagreCoveringNumber_le_dominatingNumber)

/-- The second gap is witnessed on a countable space. -/
theorem Hypothesis.example_two (h : Hypothesis) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧
      Alpha.Space .two X ∧ ¬ Alpha.Space .half X := by
  obtain ⟨X, t, hc, ht, hn⟩ := Alpha.exists_two_not_one_of_boundingNumber_lt h.gap
  exact ⟨X, t, hc, ht, mt (Alpha.one_of_half_of_traces h) hn⟩

/-- The universal implication from α₁.₅ holds and that from α₂ fails. -/
theorem Hypothesis.implications (h : Hypothesis) :
    (∀ (X : Type) [TopologicalSpace X], Alpha.Space .half X → Alpha.Space .one X) ∧
    ¬(∀ (X : Type) [TopologicalSpace X], Alpha.Space .two X → Alpha.Space .one X) := by
  obtain ⟨X, t, -, ht, hn⟩ := h.example_two
  exact ⟨fun _ _ ↦ Alpha.one_of_half_of_traces h, fun H ↦ hn (Alpha.one_half (H X ht))⟩

end TopologyByExample.SetTheory.CohenRowTraces
