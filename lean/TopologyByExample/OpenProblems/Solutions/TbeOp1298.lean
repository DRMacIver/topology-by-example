/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Solutions.TbeOp1298.Intersection
import TopologyByExample.OpenProblems.Solutions.TbeOp1298.Minimal
import TopologyByExample.OpenProblems.Solutions.TbeOp1298.Witness

/-!
# A countable Hausdorff space without a T₁-complement

Apply the descending-intersection theorem to a crowded refinement of the rationals in which
discrete subsets are closed. A complement would have a minimal infinite closed set.
Transversality makes this set discrete in the original topology, contradicting crowdedness
and the prescribed common closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1298

/-- The countable crowded Hausdorff witness gives a negative answer to Watson's question. -/
public theorem disproved : ¬ SetTheoreticFlagship.WatsonT1ComplementHausdorff := by
  intro all
  obtain ⟨t, ht, crowd, _, hD⟩ := ComplementWitness.exists_topology
  let : TopologicalSpace ℚ := t
  let : T2Space ℚ := ht
  have dc (D : Set ℚ) (hd : DiscreteTopology D) : IsClosed D :=
    hD D (isDiscrete_iff_discreteTopology.mpr hd)
  obtain ⟨mu, hmu, hd, hc⟩ := all ℚ t ht
  have common := Minimal.common_closed t mu hc
  let : TopologicalSpace ℚ := t
  exact Minimal.no_complement (t := t) crowd dc mu hd common
    (Intersection.infinite_inter (t := t) mu hmu dc common)

end TopologyByExample.OpenProblems.Solutions.TbeOp1298
