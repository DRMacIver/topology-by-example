/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Mask
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Tactic.Linarith

/-!
# Locally Euclidean sheets over three coordinates

Use a metric that is the maximum coordinate distance in a small
neighbourhood. On a compact set a single chart radius suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

/-- The three real coordinates. -/
abbrev Pt := Axis → ℝ

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

/-- On this ball the projection is isometric and covers the corresponding coordinate ball. -/
structure ChartAt (π : X → Pt) (x : X) (r : ℝ) : Prop where
  pos : 0 < r
  metric : ∀ ⦃y z⦄, y ∈ ball x r → z ∈ ball x r → dist (π y) (π z) = dist y z
  onto : ball (π x) r ⊆ π '' ball x r

/-- Every point has a chart. -/
def Sheet (π : X → Pt) : Prop := ∀ x, ∃ r, ChartAt π x r

theorem ChartAt.dist_eq (h : ChartAt π x r) (hy : y ∈ ball x r) :
    dist (π y) (π x) = dist y x := h.metric hy (mem_ball_self h.pos)

theorem ChartAt.inj (h : ChartAt π x r) : InjOn π (ball x r) := by
  intro y hy z hz he
  exact dist_eq_zero.mp ((h.metric hy hz).symm.trans (dist_eq_zero.mpr he))

theorem ChartAt.within (h : ChartAt π x r) (ht : 0 < t) (hy : dist y x + t ≤ r) :
    ChartAt π y t := by
  have sub : ball y t ⊆ ball x r := by
    intro z hz
    rw [mem_ball] at hz ⊢
    linarith [dist_triangle z y x]
  refine ⟨ht, fun _ _ ha hb ↦ h.metric (sub ha) (sub hb), fun v hv ↦ ?_⟩
  have hxy := sub (mem_ball_self ht)
  obtain ⟨z, hz, he⟩ := h.onto (show v ∈ ball (π x) r by
    rw [mem_ball] at hv ⊢
    linarith [dist_triangle v (π y) (π x), h.dist_eq hxy])
  refine ⟨z, ?_, he⟩
  rwa [mem_ball, ← h.metric hz hxy, he]

theorem ChartAt.shrink (h : ChartAt π x r) (ht : 0 < t) (hle : t ≤ r) :
    ChartAt π x t := h.within ht (by rwa [dist_self, zero_add])

theorem Sheet.continuous (h : Sheet π) : Continuous π := by
  rw [Metric.continuous_iff]
  intro x ε hε
  obtain ⟨r, hr⟩ := h x
  refine ⟨min ε r, lt_min hε hr.pos, fun y hy ↦ ?_⟩
  rw [hr.dist_eq (show y ∈ ball x r from (lt_min_iff.mp hy).2)]
  exact (lt_min_iff.mp hy).1

theorem Sheet.openMap (h : Sheet π) : IsOpenMap π := by
  intro U hu
  rw [Metric.isOpen_iff]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨r, hr⟩ := h x
  obtain ⟨a, ha, hs⟩ := Metric.isOpen_iff.mp hu x hx
  exact ⟨min a r, lt_min ha hr.pos,
    (hr.shrink (lt_min ha hr.pos) (min_le_right _ _)).onto.trans
      (image_mono ((ball_subset_ball (min_le_left _ _)).trans hs))⟩

theorem Sheet.uniform (h : Sheet π) (hs : IsCompact S) :
    ∃ r > 0, ∀ x ∈ S, ChartAt π x r := by
  refine hs.induction_on (p := fun A ↦ ∃ r > 0, ∀ x ∈ A, ChartAt π x r)
    ⟨1, one_pos, by simp⟩ ?_ ?_ ?_
  · rintro A B hab ⟨a, ha, hA⟩
    exact ⟨a, ha, fun x hx ↦ hA _ (hab hx)⟩
  · rintro A B ⟨a, ha, hA⟩ ⟨b, hb, hB⟩
    refine ⟨min a b, lt_min ha hb, fun x hx ↦ ?_⟩
    exact hx.elim (fun h' ↦ (hA x h').shrink (lt_min ha hb) (min_le_left ..))
      (fun h' ↦ (hB x h').shrink (lt_min ha hb) (min_le_right ..))
  intro x _
  obtain ⟨a, ha⟩ := h x
  have hp := half_pos ha.pos
  refine ⟨ball x (a / 2), mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ hp),
    a / 2, hp, fun y hy ↦ ha.within hp ?_⟩
  rw [mem_ball] at hy
  linarith

end TopologyByExample.FixedPointIndex.Cubical
