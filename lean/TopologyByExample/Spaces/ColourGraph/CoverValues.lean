/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.Values
public import TopologyByExample.Theorems.ColourGraph.SmallDiagonal
public import TopologyByExample.Theorems.ColourGraph.Dspace
public import TopologyByExample.Theorems.ColourGraph.StarFinite
public import TopologyByExample.Theorems.ColourGraph.Paracompact

/-!
# A hereditarily paracompact graph without star-finite refinements

The graph is a D-space with a small diagonal, while it has no Gδ points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open Cardinal

/-- The horizontal space fits into the set of binary sequences. -/
theorem binary_code : Nonempty (Base ↪ (ℕ → Bool)) := by
  apply (le_def _ _).mp
  rw [mk_arrow,mk_nat,mk_bool,lift_id,lift_id,two_power_aleph0]
  exact seed_small

/-- Every nowhere dense subset of the horizontal space is closed. -/
theorem base_nodec : NodecSpace Base := fun _ he ↦ base_clopen.closed he

/-- Every subspace admits locally finite open refinements. -/
theorem hereditarily_paracompact : HereditarilyParacompactSpace Space :=
  graph.hereditarily_paracompact base_clopen binary_code.some

/-- Star-finite refinements would force a clopen basis, in contradiction
with the projection of nonempty clopens onto the interval. -/
theorem not_strongly_paracompact : ¬ StronglyParacompactSpace Space :=
  fun _ ↦ not_zero_dimensional
    (zero_dimensional_of_injection graph.continuous_base graph.injective)

/-- The horizontal projection transfers the small diagonal property. -/
theorem small_diagonal : SmallDiagonal Space :=
  SmallDiagonal.of_injective graph.continuous_base graph.injective
    (small_diagonal_of_nodec base_nodec full.no_isolated_base)

/-- Every neighbourhood assignment has a closed discrete kernel. -/
theorem dspace : VanDouwenDSpace Space := graph.dspace base_nodec full.no_isolated_base

/-- Every subspace has the same conclusion on neighbourhood assignments. -/
theorem dspace_subspace (S : Set Space) : VanDouwenDSpace S :=
  (graph.restrict S).dspace base_nodec full.no_isolated_base

end TopologyByExample.ColourGraph
