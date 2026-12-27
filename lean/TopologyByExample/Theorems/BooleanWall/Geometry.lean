/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Tactic.Linarith

/-!
# Metric intervals, medians and antipodes

The measure algebra will enter only through the metric facts collected
here. An initial part of a segment to the median of a triple moves
simultaneously towards both of its other vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.BooleanWall

variable {X : Type*} [MetricSpace X]

/-- A metric space of diameter one with paths in metric intervals,
antipodes and a median for every triple of points. -/
structure Geometry (X : Type*) [MetricSpace X] : Prop where
  /-- The path need not be parametrized by arc length. -/
  segment : ∀ x y : X, ∃ p : Path x y, ∀ t, dist x (p t) + dist (p t) y = dist x y
  /-- An antipode to a point has complementary distance to every point. -/
  opposite : ∀ x : X, ∃ x' : X, ∀ y, dist y x + dist y x' = 1
  /-- A common point of the three metric intervals. -/
  median : ∀ x y z : X, ∃ m : X,
    dist x m + dist m y = dist x y ∧ dist x m + dist m z = dist x z ∧
    dist y m + dist m z = dist y z

theorem Geometry.dist_le_one (g : Geometry X) (x y : X) : dist x y ≤ 1 := by
  obtain ⟨z, hz⟩ := g.opposite y
  exact (le_add_of_nonneg_right dist_nonneg).trans_eq (hz x)

/-- Take a prescribed step along a metric interval. -/
theorem Geometry.step (g : Geometry X) (x y : X) {d : ℝ} (hd : 0 ≤ d) (hs : d ≤ dist x y) :
    ∃ w, dist x w = d ∧ d + dist w y = dist x y := by
  obtain ⟨p, hp⟩ := g.segment x y
  have h : Continuous (fun t : I ↦ dist x (p t)) := continuous_const.dist p.continuous
  obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 h (show d ∈ Icc (dist x (p 0)) (dist x (p 1))
    by simpa using And.intro hd hs)
  exact ⟨p t, ht, by rw [← ht]; exact hp t⟩

/-- A step towards a point of a metric interval remains on the interval. -/
theorem step_interval {x w m y : X} (hm : dist x m + dist m y = dist x y)
    (hw : dist x w + dist w m = dist x m) :
    dist x w + dist w y = dist x y := by
  linarith [dist_triangle x w y, dist_triangle w m y]

/-- The three-point formula gives a common initial length towards two
targets. Travel this distance along the segment to their median. -/
theorem Geometry.common_step (g : Geometry X) (x y z : X) {d : ℝ} (hd : 0 ≤ d)
    (hs : 2 * d + dist y z ≤ dist x y + dist x z) :
    ∃ w, dist x w = d ∧ d + dist w y = dist x y ∧ d + dist w z = dist x z := by
  obtain ⟨m, h₁, h₂, h₃⟩ := g.median x y z
  obtain ⟨w, hw, hw'⟩ := g.step x m hd (by linarith [dist_comm m y])
  subst d
  exact ⟨w, rfl, step_interval h₁ hw', step_interval h₂ hw'⟩

theorem Geometry.pathConnectedSpace [Nonempty X] (g : Geometry X) : PathConnectedSpace X :=
  ⟨inferInstance, fun x y ↦ (g.segment x y).elim fun p _ ↦ ⟨p⟩⟩

theorem Geometry.locallyPathConnectedSpace (g : Geometry X) : LocallyPathConnectedSpace X := by
  refine LocallyPathConnectedSpace.of_bases (fun x ↦ nhds_basis_ball (x := x))
    fun x r hr ↦ ⟨x, mem_ball_self hr, fun y hy ↦ ?_⟩
  obtain ⟨p, hp⟩ := g.segment x y
  refine ⟨p, fun t ↦ mem_ball.mpr ?_⟩
  rw [dist_comm]
  exact (le_add_of_nonneg_right dist_nonneg).trans_lt ((hp t).trans_lt
    ((dist_comm x y).trans_lt (mem_ball.mp hy)))

end TopologyByExample.BooleanWall
