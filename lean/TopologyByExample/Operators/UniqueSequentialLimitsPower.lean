/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Unique sequential limits in products

Every product of spaces with unique sequential limits has unique sequential limits.
For a power indexed by a nonempty type, the converse follows from the diagonal map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Topology

namespace TopologyByExample

/-- In a product, uniqueness of sequential limits can be checked coordinatewise. -/
theorem uniqueSequentialLimitsSpace_pi {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, UniqueSequentialLimitsSpace (Y i)] :
    UniqueSequentialLimitsSpace (∀ i, Y i) := by
  refine ⟨fun {u a b} ha hb ↦ funext fun i ↦ ?_⟩
  exact UniqueSequentialLimitsSpace.eq_of_tendsto
    (tendsto_pi_nhds.mp ha i) (tendsto_pi_nhds.mp hb i)

/-- A power with a nonempty index set has unique sequential limits exactly when its base does. -/
theorem uniqueSequentialLimitsSpace_power_iff {ι X : Type*} [Nonempty ι] [TopologicalSpace X] :
    UniqueSequentialLimitsSpace (ι → X) ↔ UniqueSequentialLimitsSpace X := by
  refine ⟨fun h ↦ ⟨fun {u a b} ha hb ↦ ?_⟩, fun _ ↦ uniqueSequentialLimitsSpace_pi⟩
  have hd : Continuous (fun x : X ↦ fun _ : ι ↦ x) := continuous_pi fun _ ↦ continuous_id
  have he := h.eq_of_tendsto ((hd.tendsto a).comp ha) ((hd.tendsto b).comp hb)
  exact congrFun he (Classical.arbitrary ι)

/-- A countable power has unique sequential limits exactly when its base does. -/
theorem uniqueSequentialLimitsSpace_pi_nat_iff {X : Type*} [TopologicalSpace X] :
    UniqueSequentialLimitsSpace (ℕ → X) ↔ UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_power_iff

end TopologyByExample
