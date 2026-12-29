/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Sheet
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# Lifting nearby points to the same sheet

Over a sufficiently small coordinate ball the inverse chart is
uniquely characterised by the distance to its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

open Classical in
/-- The lift at the prescribed distance, when there is one. -/
def pick (π : X → Pt) (x : X) (a : Pt) : X :=
  if h : ∃ y, π y = a ∧ dist y x = dist a (π x) then h.choose else x

theorem ChartAt.pick_spec (h : ChartAt π x r) (ha : a ∈ ball (π x) r) :
    π (pick π x a) = a ∧ dist (pick π x a) x = dist a (π x) := by
  have he : ∃ y, π y = a ∧ dist y x = dist a (π x) := by
    obtain ⟨y, hy, rfl⟩ := h.onto ha
    exact ⟨y, rfl, (h.dist_eq hy).symm⟩
  simp only [pick, he, ↓reduceDIte]
  exact he.choose_spec

theorem ChartAt.pick_mem (h : ChartAt π x r) (ha : a ∈ ball (π x) r) :
    pick π x a ∈ ball x r := by
  rwa [mem_ball, (h.pick_spec ha).2]

theorem ChartAt.pick_apply (h : ChartAt π x r) (hy : y ∈ ball x r) : pick π x (π y) = y := by
  have ha : π y ∈ ball (π x) r := by rwa [mem_ball, h.dist_eq hy]
  exact h.inj (h.pick_mem ha) hy (h.pick_spec ha).1

theorem ChartAt.pick_dist (h : ChartAt π x r) (ha : a ∈ ball (π x) r)
    (hb : b ∈ ball (π x) r) : dist (pick π x a) (pick π x b) = dist a b := by
  rw [← h.metric (h.pick_mem ha) (h.pick_mem hb), (h.pick_spec ha).1, (h.pick_spec hb).1]

theorem ChartAt.pick_continuousOn (h : ChartAt π x r) :
    ContinuousOn (pick π x) (ball (π x) r) := by
  rw [Metric.continuousOn_iff]
  intro a ha ε hε
  exact ⟨ε, hε, fun b hb he ↦ (h.pick_dist hb ha).symm ▸ he⟩

theorem Sheet.weaklyLocallyCompact (h : Sheet π) : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨r, hr⟩ := h x
  have hs := closedBall_subset_ball (half_lt_self hr.pos) (x := π x)
  refine ⟨_, (isCompact_closedBall (π x) (r / 2)).image_of_continuousOn
    (hr.pick_continuousOn.mono hs), mem_of_superset (ball_mem_nhds x (half_pos hr.pos)) ?_⟩
  intro y hy
  have h' := ball_subset_ball (half_lt_self hr.pos).le hy
  exact ⟨π y, by rw [mem_closedBall, hr.dist_eq h']; exact (mem_ball.mp hy).le,
    hr.pick_apply h'⟩

theorem Sheet.compact_pad (h : Sheet π) (hs : IsCompact S) :
    ∃ r > 0, IsCompact (cthickening r S) := by
  let := h.weaklyLocallyCompact
  exact hs.exists_isCompact_cthickening

end TopologyByExample.FixedPointIndex.Cubical
