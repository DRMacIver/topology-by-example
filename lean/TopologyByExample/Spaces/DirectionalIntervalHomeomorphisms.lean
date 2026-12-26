/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalFibres
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.FixedMore

/-!
# Homeomorphisms have fixed points

Invariance of the central labels reduces the fixed point problem for
homeomorphisms to the corresponding problem for the ordinary cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

/-- Every homeomorphism of a power fixes a point of the central cube. -/
theorem exists_fixed_center {ι : Type*} (e : (ι → Space) ≃ₜ (ι → Space)) :
    ∃ x, e (sectionMap x) = sectionMap x := by
  obtain ⟨x, hx⟩ := (fixedPoint_cube ι).out (cube ∘ e ∘ sectionMap)
    (continuous_cube.comp (e.continuous.comp continuous_sectionMap))
  exact ⟨x, (map_section e x).trans (congrArg sectionMap hx)⟩

/-- All powers have the homeomorphism fixed point property. -/
theorem homeomorphismFixedPoint (ι : Type*) : HomeomorphismFixedPointProperty (ι → Space) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨x, hx⟩ := exists_fixed_center e
  exact ⟨sectionMap x, hx⟩

end TopologyByExample.DirectionalInterval
