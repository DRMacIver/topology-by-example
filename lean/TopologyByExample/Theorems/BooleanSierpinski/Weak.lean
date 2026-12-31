/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Classification
public import TopologyByExample.Theorems.BooleanSierpinski.Closure
public import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.ProjectiveImplications

/-!
# A hereditarily paracompact example assuming only a Sierpiński set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open BooleanTrace SelectionPrinciples SetTheory CoverGames

/-- The one-dimensional conclusions of the construction need only a
Sierpiński set. In particular they hold without simultaneous avoidance
of null sets on higher finite powers. -/
theorem of_sierpinski (h : ExistsSierpinskiSet) :
    ∃ S : Set ℝ, Uncountable (Space S) ∧ T2Space (Space S) ∧
      ExtremallyDisconnected (Space S) ∧ SubmetrizableSpace (Space S) ∧
      BaireSpace (Space S) ∧ ¬ HasIsolatedPoint (Space S) ∧
      CountableSetsClosed (Space S) ∧ NodecSpace (Space S) ∧
      (∀ D : Set (Space S), Hurewicz D) ∧ HereditarilyLindelofSpace (Space S) ∧
      HereditarilyParacompactSpace (Space S) ∧
      (∀ D : Set (Space S), ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) ∧
      ¬ ProjectivelyRothberger (Space S) ∧ ¬ Wins .point .one .sequence (Space S) := by
  obtain ⟨S, hs, hf⟩ := bounded_sierpinski h
  obtain ⟨hu, he, hr⟩ := sierpinski_refinement hs hf
  have hl := EventuallyFinite.hereditarilyLindelof he
  exact ⟨S, hu, inferInstance, extremallyDisconnected hf, submetrizable _, baire hf, no_isolated hf,
    countableSetsClosed _, nodec hf, EventuallyFinite.subspace he, hl,
    CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact,
    countableExtent_of_lindelofSpace, hr, fun h ↦ hr (.of_rothberger h)⟩

end TopologyByExample.BooleanSierpinski
