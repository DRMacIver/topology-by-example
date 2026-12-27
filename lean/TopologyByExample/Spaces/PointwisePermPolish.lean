/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermPair
public import TopologyByExample.Spaces.PointwisePermType
public import TopologyByExample.Spaces.PointwisePermDenseImage
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Instances.Discrete

/-!
# Čech-completeness and the Polish property

Both are equivalent to the group being unrestricted and the set
permuted being countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem polish (h : d.Full) (hi : Countable d.I) : PolishSpace d.Space := by
  have : Countable (WithDiscreteTopology d.I) := Countable.of_equiv d.I
    (WithTopology.equiv d.I ⊥).symm
  have : PolishSpace (WithDiscreteTopology d.I) := by infer_instance
  have : PolishSpace d.Functions := by infer_instance
  exact (d.pair_closed h).polishSpace

theorem cech_iff : CechCompleteSpace d.Space ↔ d.Full ∧ Countable d.I := by
  refine ⟨fun h ↦ ⟨d.full_of_cech h, d.countable_of_cech h⟩, ?_⟩
  rintro ⟨h, hi⟩
  have := d.polish h hi
  exact CechCompleteSpace.of_completelyMetrizable

theorem polish_iff : PolishSpace d.Space ↔ d.Full ∧ Countable d.I :=
  ⟨fun _ ↦ d.cech_iff.mp CechCompleteSpace.of_completelyMetrizable, fun h ↦ d.polish h.1 h.2⟩

end Data

end TopologyByExample.PointwisePerm
