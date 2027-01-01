/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasurableExamples
public import TopologyByExample.Theorems.QuasiForward
import TopologyByExample.Theorems.Category

/-!
# The cardinal bound for quasi-metrics and convergent play

The three classes contain all discrete spaces, so their respective bounds
by measurable cardinals have exactly the same set-theoretic content.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

namespace BelowMeasurable

universe u

private theorem exists_of_discrete (P : (X : Type u) → [TopologicalSpace X] → Prop)
    (h : ∀ (X : Type u) [TopologicalSpace X], CompletelyQuasiMetrizableSpace X → P X) :
    (∃ (X : Type u) (_ : TopologicalSpace X), P X ∧ ¬BelowMeasurable X) ↔
      ∃ A : Type u, MeasurableSize A := by
  refine ⟨fun ⟨X, _, _, hn⟩ ↦ exists_not_below_iff.mp ⟨X, hn⟩, fun hm ↦ ?_⟩
  obtain ⟨X, t, hd, hn⟩ := exists_discrete_iff.mpr hm
  have : IsCompletelyMetrizableSpace X := isCompletelyMetrizableSpace_of_discreteTopology
  exact ⟨X, t, h X CompletelyQuasiMetrizableSpace.of_completelyMetrizable, hn⟩

/-- Quasi-metrizable counterexamples exist exactly when a measurable cardinal exists. -/
theorem exists_quasiMetrizable_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), QuasiMetrizableSpace X ∧ ¬BelowMeasurable X) ↔
      ∃ A : Type u, MeasurableSize A :=
  exists_of_discrete QuasiMetrizableSpace fun _ _ ⟨q, _⟩ ↦ ⟨q⟩

/-- The same equivalence holds with Smyth completeness. -/
theorem exists_completelyQuasiMetrizable_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X),
      CompletelyQuasiMetrizableSpace X ∧ ¬BelowMeasurable X) ↔
      ∃ A : Type u, MeasurableSize A :=
  exists_of_discrete CompletelyQuasiMetrizableSpace fun _ _ h ↦ h

/-- The same equivalence holds for convergent strong Choquet play. -/
theorem exists_convergentlyStronglyChoquet_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X),
      ConvergentlyStronglyChoquetSpace X ∧ ¬BelowMeasurable X) ↔
      ∃ A : Type u, MeasurableSize A :=
  exists_of_discrete ConvergentlyStronglyChoquetSpace fun _ _ h ↦ h.convergentlyStronglyChoquet

end BelowMeasurable

end TopologyByExample
