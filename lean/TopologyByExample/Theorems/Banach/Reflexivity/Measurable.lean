/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import Mathlib.MeasureTheory.Function.StronglyMeasurable.Basic
import Mathlib.Topology.Compactness.Lindelof

/-!
# Strong measurability of weakly continuous functions

The preimage of any norm closed ball is closed for a weakly continuous
function. Separability of the range lets us use countably many such
balls to describe the preimage of an arbitrary norm open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric MeasureTheory

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
    [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A weakly continuous map with norm-separable range is strongly measurable. -/
theorem stronglyMeasurable_of_continuous_weak {f : X → E}
    (h : Continuous (toWeakSpace ℝ E ∘ f)) (hs : IsSeparable (range f)) :
    StronglyMeasurable f := by
  let _ := borel E
  let : BorelSpace E := ⟨rfl⟩
  refine stronglyMeasurable_iff_measurable_separable.mpr ⟨measurable_of_isOpen ?_, hs⟩
  intro U hu
  let S := range f ∩ U
  have : SecondCountableTopology S := (hs.mono inter_subset_left).secondCountableTopology
  have hl : IsLindelof S := IsLindelof.of_coe
  choose r hr hb using fun y : S ↦ Metric.mem_nhds_iff.mp (hu.mem_nhds y.property.2)
  obtain ⟨c, hc, hcov⟩ := hl.elim_countable_subcover
    (fun y : S ↦ ball y.val (r y / 2)) (fun _ ↦ isOpen_ball)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, mem_ball_self (half_pos (hr _))⟩)
  have he : f ⁻¹' U = ⋃ y ∈ c, f ⁻¹' closedBall y.val (r y / 2) := by
    ext x
    constructor
    · intro hx
      obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hcov ⟨mem_range_self x, hx⟩)
      exact mem_iUnion₂.mpr ⟨y, hy, ball_subset_closedBall hm⟩
    · intro hx
      obtain ⟨y, _, hm⟩ := mem_iUnion₂.mp hx
      exact hb y (closedBall_subset_ball (half_lt_self (hr y)) hm)
  rw [he]
  refine MeasurableSet.biUnion hc fun y _ ↦ ?_
  have hw := (isClosed_weak_image isClosed_closedBall
    (convex_closedBall y.val (r y / 2))).preimage h
  rw [preimage_comp, (toWeakSpace ℝ E).injective.preimage_image] at hw
  exact hw.measurableSet

end TopologyByExample.Banach
