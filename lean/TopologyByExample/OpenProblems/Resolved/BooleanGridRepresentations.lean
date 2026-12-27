/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ReflexiveAbelianRepresentations
public import TopologyByExample.Theorems.Banach.BooleanGrid.BooleanCompletion

/-!
# An abelian topological group with no injective reflexive representation

The Polish completion of the Boolean grid group is a Hausdorff abelian
counterexample to the Ferri–Galindo question. Every strongly continuous
linear isometric representation on a reflexive space kills the marker.
The original countable metrizable group has the same obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open UniformSpace
open TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.BooleanGridRepresentations

/-- TBE-OP-1577. Even a Polish Boolean group need not admit a continuous
injective isometric representation on a reflexive space. -/
theorem op1577 : ¬ RecentProgress3Part1.EveryAbelianGroupHasInjectiveReflexiveRepresentation := by
  intro h
  let G := Multiplicative (Completion BooleanGrid.Carrier)
  obtain ⟨V, _, _, f, -, hV, hi, hc, h₁, hm⟩ := h G inferInstance inferInstance
  let π : StrongLinearAction G V :=
    { act g := { (f g).val.toLinearMap with norm_map' := (f g).property.2 }
      one_act := h₁
      mul_act := hm
      continuous_act := hc }
  apply BooleanGrid.not_injective_completion (isReflexive_iff_forall_exists.mpr hV) π
  intro x y he
  exact hi (Subtype.ext (ContinuousLinearMap.ext (congrFun he)))

/-- TBE-OP-1878. The equivalent formulation with all the linearity
conditions written explicitly also fails. -/
theorem op1878 : ¬ RecentProgress3Part2.FerriGalindoAbelianGroupInjectiveReflexiveRep :=
  fun h ↦ op1577 (Solutions.ReflexiveAbelianRepresentations.op1878.mp h)

end TopologyByExample.OpenProblems.Resolved.BooleanGridRepresentations
