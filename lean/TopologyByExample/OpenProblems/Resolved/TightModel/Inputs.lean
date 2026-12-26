/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Frechet
public import TopologyByExample.OpenProblems.Resolved.TightModel.Joint

/-!
# Two tree principles with stationary selection

The two tree principles hold together with the cardinal bounds, as witnessed by
`treeInputsConsistent`. For the topological conclusion we also use the stationary
P-ideal and sequential compactness principles of the Dow–Tall approach, and
reflection for large open covers. Joint consistency of these further assumptions
is a separate requirement.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Forcing.TailSplit

/-- The tree inputs augmented by the two small-domain principles. -/
def SmallInputs : Prop := TreeInputs ∧ P22 ∧ SmallPPI

/-- The collection of hypotheses for the second topological implication. -/
def TreePrinciples : Prop := SmallInputs ∧ Reflection

/-- The tree hypotheses and reflection imply hereditary paracompactness. -/
theorem hereditary_tree {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] [CountablyTightSpace X] (h : TreePrinciples) :
    HereditarilyParacompactSpace X := by
  obtain ⟨⟨⟨hb, hs, he, ht⟩, hp, hd⟩, hr⟩ := h
  have : FrechetUrysohnSpace X := frechet_of_small he hp hd hb hs
  exact hereditary_of_frechet hr hp hb (tailSeparation_of_split ht)

end TopologyByExample.TightReflection
