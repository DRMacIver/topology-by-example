/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Gamma
public import TopologyByExample.Theorems.AlphaBranch.Universal
public import TopologyByExample.Theorems.AlphaBranch.Relabelling
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Which parametrized orthogonal topologies are tested by branches?

On a set of Cantor labels, one clopen family suffices to test α₁.₅
for all clopen families. The answer also decides α₄ for all open
families and α₁ for all Borel families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

/-- Branches test exactly the uniform Borel α₁ property. -/
theorem one_iff_uniform_borel :
    Space .one (branches T).compactum ↔
      OnFamilies .one (fun U : Set T ↦ MeasurableSet[borel T] U) :=
  one_iff_borel.trans one_borel_iff.symm

/-- The uniform test for open memberships only requires α₄. -/
theorem one_iff_uniform_open :
    Space .one (branches T).compactum ↔ OnFamilies .four (fun U : Set T ↦ IsOpen U) := by
  have : GDeltaSpace T := ⟨fun _ h ↦ h.isGδ⟩
  exact one_iff_uniform_borel.trans four_open_iff_one_borel.symm

/-- The clopen family of branches alone tests the uniform clopen
α₁.₅ property. -/
theorem one_iff_uniform_clopen :
    Space .one (branches T).compactum ↔ OnFamilies .half (fun U : Set T ↦ IsClopen U) := by
  constructor
  · intro h A ha
    let := Orthogonal.topology (range A)
    apply one_half
    apply one_iff_uniform_borel.mp h A
    intro m
    rw [← BorelSpace.measurable_eq (α := T)]
    exact (ha m).isOpen.measurableSet
  intro h
  exact half_iff_one.mp
    ((Psi.space_iff_selects (branches T).almostDisjoint (converges_iff _)).mpr
      (space_iff_zero.mp (h _ clopen_trace)))

end TopologyByExample.Alpha.Branch
