/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableMetrizableActions
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.TinyBundle037
import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Commuting homeomorphisms on a locally countable metric space

A ball of countable size can be shrunk to a clopen ball, so the small subspace inherits
commutativity of its homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.CountableMetrizable

variable {X : Type*} [TopologicalSpace X] [MetrizableSpace X] [LocallyCountableSpace X]

/-- A small positive radius missing all distances to a point gives a countable clopen
neighbourhood. -/
theorem countable_clopen_nhds (x : X) : ∃ U : Set X, x ∈ U ∧ IsClopen U ∧ U.Countable := by
  let := metrizableSpaceMetric X
  obtain ⟨V, hv, hc⟩ := LocallyCountableSpace.out x
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hv
  obtain ⟨s, hmiss, hp, hlt⟩ :=
    ((hc.image (fun y ↦ dist y x)).dense_compl ℝ).exists_mem_open
      isOpen_Ioo (nonempty_Ioo.mpr hr)
  have he : ball x s = closedBall x s := by
    refine Subset.antisymm ball_subset_closedBall fun y hy ↦ ?_
    have hle := mem_closedBall.mp hy
    exact mem_ball.mpr (hle.lt_of_ne fun h ↦ hmiss ⟨y, hs (mem_ball.mpr (hle.trans_lt hlt)), h⟩)
  exact ⟨_, mem_ball_self hp, ⟨by rw [he]; exact isClosed_closedBall, isOpen_ball⟩,
    hc.mono ((ball_subset_ball hlt.le).trans hs)⟩

/-- A locally countable metrizable space with abelian homeomorphism group is finite. -/
theorem finite_of_locallyCountable_abelian [AbelianHomeomorphismGroup X] : Finite X := by
  have : DiscreteTopology X := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    obtain ⟨U, hx, hu, hc⟩ := countable_clopen_nhds x
    have := HomeoGroups.abelianHomeomorphismGroup_of_isClopen hu
    have := hc.to_subtype
    have : Finite U := finite_of_abelian
    exact isOpen_singleton_of_finite_mem_nhds x (hu.isOpen.mem_nhds hx) (toFinite U)
  exact HomeoGroups.discrete_abelianHomeo_finite

end TopologyByExample.CountableMetrizable
