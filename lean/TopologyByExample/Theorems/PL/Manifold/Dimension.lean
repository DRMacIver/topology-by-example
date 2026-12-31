/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.LinearAlgebra.Dimension.Finite
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.Banach.FiniteDimension

/-!
# Invariance of the dimension of local coordinates

A change of Euclidean coordinates contains a continuous injection in
each direction after restricting the source and target to small balls.
Thus two finite-dimensional chart models at a point have the same rank.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Module

namespace TopologyByExample.LocalModels

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

private theorem finrank_le_of_chart (e : OpenPartialHomeomorph E F) {x : E} (hx : x ∈ e.source) :
    finrank ℝ E ≤ finrank ℝ F := by
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (e.open_source.mem_nhds hx)
  let b : OpenPartialHomeomorph E E := .univBall x r
  have hb (v : E) : v ∈ b.source := by simp [b]
  have hi (v : E) : b v ∈ e.source := by
    apply hs
    rw [← OpenPartialHomeomorph.univBall_target x hr]
    exact b.map_source (hb v)
  have hc : Continuous (e ∘ b) :=
    e.continuousOn.comp_continuous (OpenPartialHomeomorph.continuous_univBall x r) hi
  have hj : Injective (e ∘ b) :=
    fun u v h ↦ b.injOn (hb u) (hb v) (e.injOn (hi u) (hi v) h)
  exact (Banach.finiteDimensional_of_continuous_injective hc hj).2

/-- Two finite-dimensional normed chart models at the same point have
the same dimension. -/
theorem At.finrank_eq [FiniteDimensional ℝ E] {X : Type*} [TopologicalSpace X] {x : X}
    (h : At x E) (h' : At x F) : finrank ℝ E = finrank ℝ F := by
  obtain ⟨e, he⟩ := h
  obtain ⟨f, hf⟩ := h'
  have hmem : e x ∈ (e.symm.trans f).source := by
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨e.map_source he, show e.symm (e x) ∈ f.source by rwa [e.left_inv he]⟩
  exact le_antisymm (finrank_le_of_chart _ hmem)
    (finrank_le_of_chart (e.symm.trans f).symm ((e.symm.trans f).map_source hmem))

end TopologyByExample.LocalModels
