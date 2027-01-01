/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDetectors.Examples
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Sharp ZFC separations for detecting failure of the second property

Both examples start with first countable compact Hausdorff spaces.
All images in the smaller class are first countable. One image
in the larger class fails the second property, and even the largest
class still preserves the third.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Alpha

/-- The third property survives all proper maps with first countable
fibres starting from a first countable Hausdorff space. -/
theorem proper_three_of_first {X : Type*} [TopologicalSpace X] [T2Space X]
    [FirstCountableTopology X] : ProperImages .three X := by
  have h : CountableImages .three X := (countable_one (X := X)).weaken (by decide)
  exact ((fibre_lower (k := .three) (.inl rfl)).out 4 1).mp h

/-- Countable fibres miss a failure detected by an interval. -/
theorem countable_not_metric :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      FirstCountableTopology X ∧ CountableImages .one X ∧ ¬MetricImages .two X ∧
      ProperImages .three X := by
  obtain ⟨X, _, e, _, _, _, he, hn⟩ := Resolution.interval_failure
  refine ⟨X, _, inferInstance, inferInstance, inferInstance, countable_one, fun hm ↦ ?_,
    proper_three_of_first⟩
  have hh : MetrizableSpace (range e) := he.toHomeomorph.symm.isEmbedding.metrizableSpace
  exact hn 0 ((fibreImages_iff (C := fun A _ ↦ MetrizableSpace A)
    (fun _ ↦ inferInstance)).mp hm _ (isCompact_range he.continuous) inferInstance hh _
      (mem_range_self _))

/-- Metrizable compact fibres miss a failure detected by the double arrow. -/
theorem metric_not_separable :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      FirstCountableTopology X ∧ SmallMetric X ∧ MetricImages .one X ∧
      ¬SeparableImages .two X ∧ ProperImages .three X := by
  obtain ⟨X, _, e, _, _, _, hs, he, hn⟩ := Resolution.double_arrow_failure
  refine ⟨X, _, inferInstance, inferInstance, inferInstance, hs, hs.metric_one, fun hm ↦ ?_,
    proper_three_of_first⟩
  have hh : SeparableSpace (range e) := he.toHomeomorph.isQuotientMap.separableSpace
  exact hn ⊥ ((fibreImages_iff (C := fun A _ ↦ SeparableSpace A)
    (fun _ ↦ inferInstance)).mp hm _ (isCompact_range he.continuous) inferInstance hh _
      (mem_range_self _))

end TopologyByExample.Alpha
