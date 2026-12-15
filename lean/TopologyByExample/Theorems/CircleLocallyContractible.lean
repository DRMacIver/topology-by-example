/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# The circle is locally contractible

Every point of the circle has a basis of open arcs, each homeomorphic to an open interval and
therefore contractible. The arcs come from the chart of the circle by the open embedding of the
real line, rotated to any prescribed point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample.SatV3

/-- Every point of the circle is the image of `0` under an open embedding of the real line. -/
theorem exists_isOpenEmbedding_real_circle (x : Circle) :
    ∃ e : ℝ → Circle, IsOpenEmbedding e ∧ e 0 = x := by
  obtain ⟨φ⟩ := Circle.nonempty_onePoint_real_homeomorph
  let c : Circle := x * (φ ((0 : ℝ) : OnePoint ℝ))⁻¹
  refine ⟨fun t ↦ c * φ ((t : ℝ) : OnePoint ℝ), ?_, by simp [c]⟩
  exact (Homeomorph.mulLeft c).isOpenEmbedding.comp
    (φ.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe)

/-- The circle has a basis of open contractible neighbourhoods: images of small open intervals
under the open embeddings of the real line. -/
theorem circle_localContractible : LocalHomotopy.LocalContractible Circle := by
  intro x u hu
  obtain ⟨e, he, rfl⟩ := exists_isOpenEmbedding_real_circle x
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (he.continuous.continuousAt.preimage_mem_nhds hu)
  refine ⟨e '' ball 0 ε, he.isOpenMap.image_mem_nhds (ball_mem_nhds 0 hε),
    he.isOpenMap _ isOpen_ball, image_subset_iff.2 hball, ?_⟩
  have : ContractibleSpace (ball (0 : ℝ) ε) :=
    (convex_ball (0 : ℝ) ε).contractibleSpace ⟨0, mem_ball_self hε⟩
  exact (he.isEmbedding.homeomorphImage (ball (0 : ℝ) ε)).contractibleSpace_iff.1 this

end TopologyByExample.SatV3
