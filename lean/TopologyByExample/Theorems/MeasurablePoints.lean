/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BelowMeasurable
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Tactic.TypeStar

/-!
# Lindelöf spaces with Gδ points

A countably complete ultrafilter converges by Lindelöfness, so it
contains every Gδ set containing its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BelowMeasurable

variable {X : Type*} [TopologicalSpace X] [LindelofSpace X]

/-- A Lindelöf space with Gδ points has cardinality below every measurable cardinal. -/
theorem of_lindelof_gdelta (h : ∀ x : X, IsGδ ({x} : Set X)) : BelowMeasurable X := by
  constructor
  intro u hu
  obtain ⟨x, hx⟩ := cluster_point_of_Lindelof (u : Filter X)
  obtain ⟨U, ho, he⟩ := (h x).eq_iInter_nat
  refine ⟨x, show ({x} : Set X) ∈ (u : Filter X) from ?_⟩
  rw [he]
  exact countable_iInter_mem.mpr fun n ↦ Ultrafilter.clusterPt_iff.mp hx
    ((ho n).mem_nhds (mem_iInter.mp (he ▸ (mem_singleton x)) n))

end TopologyByExample.BelowMeasurable
