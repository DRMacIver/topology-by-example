/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.OpenProblems.Resolved.PolishDenseGraph
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.KTopology
import TopologyByExample.Spaces.LexicographicSquare
import TopologyByExample.Theorems.CorkscrewDispersionTreeSeparation

/-!
# Locally connected Urysohn graphs without regularity

The graph over the K-topology line admits a continuous injection into the graph
over the usual line. Its vertex subspace witnesses failure of regularity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UrysohnDenseGraph

open DenseGraph

private theorem graph_urysohn {X : Type} [t : TopologicalSpace X] (S : Set X)
    (u : TopologicalSpace X) (hu : t ≤ u) (h3 : @T3Space X u) : @T25Space (DenseGraph S)
      (@DenseGraph.instTopologicalSpace X S t) := by
  have ht : @Continuous (DenseGraph S) (DenseGraph S)
      (@DenseGraph.instTopologicalSpace X S t) (@DenseGraph.instTopologicalSpace X S u) id := by
    refine continuous_def.mpr fun V hv ↦ ⟨hv.1, ?_⟩
    intro x hx
    obtain ⟨W, hw, hxw, r, hr, h⟩ := hv.2 x hx
    exact ⟨W, hu W hw, hxw, r, hr, h⟩
  exact @S1ClusterCTree.t25Space_of_injective_continuous (DenseGraph S) (DenseGraph S)
    (@DenseGraph.instTopologicalSpace X S t) (@DenseGraph.instTopologicalSpace X S u)
    inferInstance id Function.injective_id ht

private noncomputable abbrev G := onDense KTopology

private theorem urysohn : T25Space G :=
  graph_urysohn (selected KTopology) (inferInstanceAs (TopologicalSpace ℝ))
    (fun _ h ↦ KTopology.isOpen_preimage_toReal h) (inferInstanceAs (T3Space ℝ))

private theorem irregular : ¬RegularSpace G := fun _ ↦
  KTopology.not_regularSpace
    (isClosedEmbedding_v (S := selected KTopology)).isEmbedding.isInducing.regularSpace

private theorem countable_base : SecondCountableTopology G :=
  PolishDenseGraph.countable_basis _

/-- The graph itself answers TBE-OP-11705. -/
public theorem op11705 : FrontierMined.GeneralObstructionRowMUA11705 := by
  have : Nonempty KTopology := ⟨KTopology.toReal.symm 0⟩
  exact ⟨G, inferInstance, urysohn, irregular, inferInstance, inferInstance, countable_base⟩

/-- An extra isolated point obstructs path connectedness. -/
public theorem op11692 : FrontierMined.GeneralObstructionRowMUA11692 := by
  have : Nonempty G := ⟨v (KTopology.toReal.symm 0)⟩
  exact ⟨G ⊕ Unit, inferInstance, t25Space_sum_iff.mpr ⟨urysohn, inferInstance⟩,
    fun h ↦ irregular (regularSpace_sum_iff.mp h).1, not_pathPreconnectedSpace_sum,
    locallyConnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩,
    secondCountableTopology_sum_iff.mpr ⟨countable_base, inferInstance⟩⟩

/-- The lexicographic square destroys second countability while preserving σ-compactness. -/
public theorem op11673 : FrontierMined.GeneralObstructionRowMUA11673 := by
  exact ⟨G ⊕ LexicographicSquare, inferInstance, t25Space_sum_iff.mpr ⟨urysohn, inferInstance⟩,
    fun h ↦ irregular (regularSpace_sum_iff.mp h).1,
    locallyConnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩,
    fun h ↦ LexicographicSquare.not_secondCountableTopology
      (secondCountableTopology_sum_iff.mp h).2,
    sigmaCompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Resolved.UrysohnDenseGraph
