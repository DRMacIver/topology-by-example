/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermLocal
public import TopologyByExample.Spaces.PointwisePermInvariants
public import TopologyByExample.Spaces.PointwisePermTopology
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# When is a permutation group metrizable?

For groups containing all finitary permutations, points being Gδ
already forces second countability. Both hold exactly for countable
ground sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals

namespace Data

variable (d : Data)

theorem second (h : Countable d.I) : SecondCountableTopology d.Space :=
  weight_eq_aleph0_iff.mp (le_antisymm (d.weight_le.trans mk_le_aleph0)
    (aleph0_le_weight _))

theorem countable_of_points (h : ∀ g : d.Space, IsGδ ({g} : Set d.Space)) :
    Countable d.I :=
  mk_le_aleph0_iff.mp (d.pseudo_lower.trans_eq (pseudocharacter_eq_aleph0_iff.mpr h))

theorem points_iff : (∀ g : d.Space, IsGδ ({g} : Set d.Space)) ↔ Countable d.I := by
  refine ⟨d.countable_of_points, ?_⟩
  intro h
  have := d.second h
  exact IsGδ.singleton

theorem first_iff : FirstCountableTopology d.Space ↔ Countable d.I := by
  constructor
  · intro h
    exact d.countable_of_points IsGδ.singleton
  intro h
  have := d.second h
  infer_instance

theorem metric_iff : MetrizableSpace d.Space ↔ Countable d.I := by
  constructor
  · intro h
    exact d.first_iff.mp inferInstance
  intro h
  have := d.second h
  infer_instance

end Data

end TopologyByExample.PointwisePerm
