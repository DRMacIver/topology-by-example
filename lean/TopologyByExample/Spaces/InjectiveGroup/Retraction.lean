/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.FractionalLoss
public import TopologyByExample.Spaces.InjectiveGroup.UniformRounding
public import TopologyByExample.Spaces.InjectiveGroup.EventGroup

/-!
# The complete group of events is uniformly injective

The rounding map extends to the completion. Its error vanishes on every
indicator, so the completed event group is a uniform retract of the
fractional completion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open UniformSpace

namespace EventGroup

variable {B : Base}

theorem uc_indicator : UniformContinuous (Event.indicator (B := B)) :=
  Isometry.uniformContinuous (Isometry.of_dist_eq fun _ _ ↦ rfl)

theorem coe_rounded (e : Event B) :
    (e.indicator.rounded : EventGroup B) = (e : EventGroup B) := by
  have he : e.indicator.amount = 0 := by
    rw [Cylinder.amount, ← B.total.const 0]
    apply B.total.congr
    intro x
    simp only [Event.indicator, defect]
    split <;> norm_num
  symm
  apply dist_eq_zero.mp
  rw [Completion.dist_eq]
  change dist e.indicator e.indicator.rounded.indicator = 0
  exact le_antisymm (e.indicator.rounding_bound.trans_eq (by rw [he, mul_zero])) dist_nonneg

theorem left_inverse :
    Function.LeftInverse (Completion.map (Cylinder.rounded (B := B)))
      (Completion.map Event.indicator) := by
  intro x
  refine Completion.induction_on x (isClosed_eq (Completion.continuous_map.comp
    Completion.continuous_map) continuous_id) ?_
  intro e
  rw [Completion.map_coe uc_indicator, Completion.map_coe Cylinder.uc_rounded]
  exact coe_rounded e

/-- Every uniformly continuous map from a subspace of a uniform space to the completed
group of cylinder events admits a uniformly continuous extension to the whole space. -/
theorem uniformInjective (B : Base) : UniformInjective (EventGroup B) :=
  (fractional_injective B).retract Completion.uniformContinuous_map
    Completion.uniformContinuous_map left_inverse

end EventGroup
end TopologyByExample.InjectiveGroup
