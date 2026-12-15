/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Algebra.Order.Group
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Analysis.Real.Cardinality

/-!
# Countable metrizable spaces are totally disconnected

A connected set in a metric space has a connected image under the distance function from any of its
points, an interval of `ℝ`; if the set is countable the interval is countable, hence degenerate.

## Main declarations

* `totallyDisconnectedSpace_of_countable_metrizable`: a countable metrizable space is totally
  disconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample

/-- A countable metric space is totally disconnected. -/
theorem totallyDisconnectedSpace_of_countable_metric (X : Type*) [MetricSpace X] [Countable X] :
    TotallyDisconnectedSpace X := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton]
  intro x
  have key : ∀ y ∈ connectedComponent x, y = x := by
    intro y hy
    by_contra hne
    have hd : 0 < dist x y := dist_pos.2 (Ne.symm hne)
    have hpre : IsPreconnected ((fun p => dist x p) '' connectedComponent x) :=
      isPreconnected_connectedComponent.image _ (continuous_const.dist continuous_id).continuousOn
    have hsub := hpre.Icc_subset (a := 0) ⟨x, mem_connectedComponent, dist_self x⟩ ⟨y, hy, rfl⟩
    have hcount : (Icc (0 : ℝ) (dist x y)).Countable :=
      (Set.to_countable _ |>.image _).mono hsub
    have := Cardinal.mk_Icc_real hd
    rw [← Cardinal.le_aleph0_iff_set_countable, this] at hcount
    exact absurd hcount (not_le.2 Cardinal.aleph0_lt_continuum)
  intro y hy z hz
  rw [key y hy, key z hz]

/-- A countable metrizable space is totally disconnected. -/
theorem totallyDisconnectedSpace_of_countable_metrizable (X : Type*) [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] [Countable X] : TotallyDisconnectedSpace X := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  exact totallyDisconnectedSpace_of_countable_metric X

end TopologyByExample
