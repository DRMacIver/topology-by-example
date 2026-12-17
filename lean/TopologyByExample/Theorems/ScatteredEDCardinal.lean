/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.LeafBundle005
public import TopologyByExample.Theorems.ParacompactRealcompactness
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Separation.GDelta

/-!
# Separating the measurable cardinal case

A proposed hereditarily normal extremally disconnected counterexample to
perfect normality either has size below every measurable cardinal or gives
a perfectly normal scattered nonrealcompact example on its discrete carrier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- When the carrier supports a countably complete free ultrafilter, the discrete
topology already gives a perfectly normal scattered nonrealcompact example. -/
theorem discrete_scattered_not_realcompact_of_not_belowMeasurable {X : Type}
    (h : ¬BelowMeasurable X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      PerfectlyNormalSpace Y ∧ ScatteredSpace Y ∧ ¬RealcompactSpace Y := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact ⟨X, inferInstance, inferInstance, inferInstance,
    fun _ ↦ h belowMeasurable_of_discrete_of_realcompact⟩

/-- Split off the cardinality restriction in the question recorded by Swardson
in *The character of certain closed sets*, Remark 6.8. -/
theorem extremallyDisconnected_nonperfect_dichotomy {X : Type} [TopologicalSpace X]
    [RegularSpace X] [T1Space X] [CompletelyNormalSpace X] [ExtremallyDisconnected X]
    (h : ¬PerfectlyNormalSpace X) :
    (∃ (Y : Type) (_ : TopologicalSpace Y),
      T1Space Y ∧ RegularSpace Y ∧ ExtremallyDisconnected Y ∧
      CompletelyNormalSpace Y ∧ ¬PerfectlyNormalSpace Y ∧ BelowMeasurable Y) ∨
    (∃ (Y : Type) (_ : TopologicalSpace Y),
      PerfectlyNormalSpace Y ∧ ScatteredSpace Y ∧ ¬RealcompactSpace Y) := by
  by_cases hb : BelowMeasurable X
  · exact Or.inl ⟨X, inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, h, hb⟩
  exact Or.inr (discrete_scattered_not_realcompact_of_not_belowMeasurable hb)

end TopologyByExample
