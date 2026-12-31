/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Partitions
public import TopologyByExample.Theorems.UltrafilterRows.Characterization

/-!
# Shrinking of the Cantor refinement is equivalent to CH

The common closure condition gives an exact size bound.
The underlying Cantor set has the cardinality of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open Cardinal

namespace Assignment

variable (D : Assignment)

theorem shrinking_iff : ShrinkingSpace D.Layer ↔ continuum.{0} = ℵ₁ := by
  have := D.locally_countable
  have := D.ultranormal
  have := D.countably_paracompact
  have : NormalSpace D.Layer := normal_of_ultranormal
  rw [D.common.shrinking_iff D.forget_bijective.1, show #D.Layer = 𝔠 from size]
  exact ⟨fun h ↦ le_antisymm h aleph_one_le_continuum, Eq.le⟩

end Assignment

theorem shrinking_of_ch (h : continuum.{0} = ℵ₁) : ShrinkingSpace chosen.Layer :=
  chosen.shrinking_iff.mpr h

theorem not_shrinking_of_not_ch (h : continuum.{0} ≠ ℵ₁) : ¬ ShrinkingSpace chosen.Layer :=
  mt chosen.shrinking_iff.mp h

end TopologyByExample.BoundaryGerms
