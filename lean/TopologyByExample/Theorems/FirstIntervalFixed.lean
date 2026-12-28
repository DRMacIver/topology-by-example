/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.Compact

/-!
# The first fixed point of an interval map

A continuous self-map starting strictly above zero stays positive
up to and including its first fixed point. This is useful for
following a path in a single branch until its height returns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology
open scoped unitInterval

namespace TopologyByExample

/-- A continuous self-map of the unit interval which starts strictly
above zero has a fixed point before it can reach zero. -/
theorem exists_fixed_before_zero {f : I → I} (hf : Continuous f) (h₀ : f 0 ≠ 0) :
    ∃ t : I, f t = t ∧ ∀ u ≤ t, f u ≠ 0 := by
  have he : {t : I | f t = t}.Nonempty :=
    intermediate_value_univ₂ (a := 1) (b := 0) hf continuous_id
      unitInterval.le_one' unitInterval.nonneg'
  obtain ⟨t, ht, hmin⟩ := (isClosed_eq hf continuous_id).isCompact.exists_isLeast he
  refine ⟨t, ht, ?_⟩
  intro u hu h
  have hu₀ : (0 : I) ≤ u := unitInterval.nonneg'
  obtain ⟨v, hv, hv'⟩ := isPreconnected_Icc.intermediate_value₂
    (right_mem_Icc.mpr hu₀) (left_mem_Icc.mpr hu₀) hf.continuousOn continuousOn_id
    (h.le.trans hu₀) unitInterval.nonneg'
  have hut := le_antisymm hu ((hmin hv').trans hv.2)
  have ht' : f t = t := ht
  rw [hut, ht'] at h
  exact h₀ (by rwa [h] at ht')

end TopologyByExample
