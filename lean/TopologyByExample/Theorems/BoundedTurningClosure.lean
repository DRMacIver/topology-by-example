/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedTurning
import Mathlib.Tactic.Linarith

/-!
# Bounded turning passes to the closure

For two distinct limit points, take a nearby point of the
original set and the component through it inside a larger closed
ball. Bounded turning puts all sufficiently good approximations
to both limit points in the same component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {S : Set X}

/-- The closure of a bounded turning set has bounded turning. -/
theorem IsBoundedTurning.closure (h : IsBoundedTurning S) :
    IsBoundedTurning (closure S) := by
  obtain ⟨C, hc, h⟩ := h
  apply isBoundedTurning_of_pointed (C := 3 * C + 1) (by linarith)
  intro x hx y hy
  by_cases he : y = x
  · subst y
    exact ⟨{x}, singleton_subset_iff.mpr hx, isPreconnected_singleton,
      rfl, rfl, by simp⟩
  let r := dist y x
  have hr : 0 < r := dist_pos.mpr he
  obtain ⟨a, ha, ha'⟩ := Metric.mem_closure_iff.mp hx r hr
  let B := closedBall x ((3 * C + 1) * r)
  let T := connectedComponentIn (S ∩ B) a
  have hs : S ∩ ball x (2 * r) ⊆ T := by
    rintro z ⟨hz, hz'⟩
    have hza : dist z a ≤ 3 * r := by
      linarith [dist_triangle z x a, mem_ball.mp hz']
    obtain ⟨U, hu, hp, h₀, h₁, hd⟩ := h a ha z hz
    refine hp.isPreconnected.subset_connectedComponentIn h₀ ?_ h₁
    intro v hv
    refine ⟨hu hv, mem_closedBall.mpr ?_⟩
    have hle := mul_le_mul_of_nonneg_left hza (zero_le_one.trans hc)
    linarith [dist_triangle_right v x a, hd v hv a h₀]
  have ht : T ⊆ S ∩ B := connectedComponentIn_subset _ _
  have hm (z) (hz : z ∈ _root_.closure S) (hz' : z ∈ ball x (2 * r)) : z ∈ _root_.closure T := by
    refine closure_mono hs ?_
    rw [_root_.mem_closure_iff]
    intro U ho hu
    obtain ⟨w, ⟨hw, hw'⟩, hw''⟩ := _root_.mem_closure_iff.mp hz _ (ho.inter isOpen_ball) ⟨hu, hz'⟩
    exact ⟨w, hw, hw'', hw'⟩
  exact ⟨_root_.closure T, closure_mono (ht.trans inter_subset_left),
    isPreconnected_connectedComponentIn.closure,
    hm x hx (mem_ball_self (by positivity)), hm y hy (mem_ball.mpr (by change r < _; linarith)),
    fun _ hz ↦ mem_closedBall.mp
      (closure_minimal (ht.trans inter_subset_right) isClosed_closedBall hz)⟩

end TopologyByExample
