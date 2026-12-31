/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Delta
public import TopologyByExample.Theorems.BoundaryGerms.Sigma
public import TopologyByExample.Spaces.BoundaryGerms.Partitions

/-!
# Two covering obstructions for the Cantor set with countable patches

The common closure condition gives countable paracompactness
while ruling out both σ-discreteness and the Δ property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

variable (D : Assignment)

theorem uncountable : Uncountable D.Layer := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  exact (show Cardinal.aleph0 < Cardinal.mk Bits from
    Cardinal.aleph0_lt_continuum.trans_eq size.symm)

theorem not_sigma_discrete : ¬ SigmaDiscreteSpace D.Layer := by
  have : PolishSpace Bits := {}
  have := D.uncountable
  exact Coordinates.not_sigma_discrete D.common D.forget_bijective.1 D.continuous_forget

theorem not_delta : ¬ DeltaSetSpace D.Layer := by
  have : PolishSpace Bits := {}
  have := D.uncountable
  exact Coordinates.not_delta D.common D.forget_bijective.1 D.continuous_forget

end Assignment

end TopologyByExample.BoundaryGerms
