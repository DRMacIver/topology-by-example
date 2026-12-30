/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanSierpinski.Example
public import TopologyByExample.Theorems.BooleanSierpinski.Weak
public import TopologyByExample.Theorems.BooleanSierpinski.Powers
public import TopologyByExample.Theorems.BooleanSierpinski.Square
public import TopologyByExample.Theorems.LindelofPowers

/-!
# Clopen refinements of Sierpiński sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- The countable power of the example is Lindelöf. -/
theorem example_powerfullyLindelof : PowerfullyLindelof (Example hCH) := by
  have := example_countablePower hCH
  infer_instance

/-- A set in the example is meagre precisely when it is countable. -/
theorem example_meagre_iff {D : Set (Example hCH)} : IsMeagre D ↔ D.Countable := by
  rw [meagre_iff (finite_measure hCH)]
  refine ⟨fun h ↦ ?_, fun hc ↦ (hc.image _).measure_zero _⟩
  apply countable_of_injective_of_countable_image project_injective.injOn
  apply ((tuples hCH).countable_inter h).mono
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨mem_base x, mem_image_of_mem _ hx⟩

/-- The whole square is meagre, although the original space is Baire. -/
theorem example_meagre_square : IsMeagre (univ : Set (Example hCH × Example hCH)) :=
  meagre_square (finite_measure hCH) (tuples hCH)

/-- Every power with at least two coordinates is meagre. -/
theorem example_meagre_power (I : Type*) [Nontrivial I] :
    IsMeagre (univ : Set (I → Example hCH)) :=
  meagre_power (finite_measure hCH) (tuples hCH) I

end TopologyByExample.BooleanSierpinski
