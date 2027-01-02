/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Stages
public import TopologyByExample.Theorems.ScottGames.ScottGame.Lattice

/-!
# Relative consistency witnesses for the uses of a countable base

The topological results in Stages give opposite answers in the two
families of hypotheses already certified in Topology by Example.
The final result isolates a question about character alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.WAnchors

open ScottGame Forcing

/-- Strong selection with one compatibility requirement. -/
def strongSplit : SplitByConsistentHypotheses StrongSelection :=
  split (fun ma ↦ strong_of_sobriety (positive ma).1)
    fun hl ↦ no_strong (Luzin.negative_of_luzin hl).1

/-- Preparation for a request. -/
def preparationSplit : SplitByConsistentHypotheses Preparation :=
  split (fun ma ↦ prepare_of_sobriety (positive ma).1)
    fun hl ↦ no_prepare (Luzin.negative_of_luzin hl).1

/-- The ability to refine every valid tree, without precision requirements. -/
def refinementSplit : SplitByConsistentHypotheses Refinement :=
  split (fun ma ↦ refine_of_sobriety (positive ma).1)
    fun hl ↦ no_refine (Luzin.negative_of_luzin hl).1

/-- Carrying comparison to a point of the intersection using the game. -/
def passageSplit : SplitByConsistentHypotheses MarkPassage :=
  split (fun ma ↦ passage_of_sobriety (positive ma).1)
    fun hl ↦ no_passage (Luzin.negative_of_luzin hl).1

/-- Is every locally compact W Scott complete lattice first countable,
even assuming coherence, sobriety and the Baire property? -/
@[expose] def LatticeCharacter : Prop :=
  ∀ (X : Type) [CompleteLattice X] [TopologicalSpace X] [IsScott X univ]
    [CompactSpace X] [CoherentSpace X] [SoberSpace X] [BaireSpace X]
    [LocallyCompactSpace X] [WSpace X], FirstCountableTopology X

/-- The difference between W and first countability can be seen
separately from the failures of sobriety and of coherence. -/
def latticeSplit : SplitByConsistentHypotheses LatticeCharacter := by
  apply split
  · intro ma X _ _ _ _ _ _ _ _ _
    have : ScottTopologySpace X := FirstCountableScott.scottTopologySpace
    exact first_countable ma
  intro hl h
  obtain ⟨X, _, _, _, _, _, _, _, _, _, _, _, hn, _⟩ := Columns.lattice_example hl
  exact hn (h X)

end TopologyByExample.WAnchors
