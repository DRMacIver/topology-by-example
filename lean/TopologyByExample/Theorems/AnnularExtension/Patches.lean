/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.OpenPartialHomeomorph.Continuity
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic.Linarith

/-!
# Simultaneous pasting in separated balls

Keep an exterior map except in the small balls, where we use the
prescribed fillings. Agreement throughout each collar implies local
continuity and openness of this single map, even for infinitely many balls.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [MetricSpace E]

/-- Data for pasting an exterior homeomorphism with fillings of separated balls. -/
structure Patches (C : Set E) (r : ℝ) (h : OpenPartialHomeomorph E E) where
  /-- Positive scale. -/
  pos : 0 < r
  /-- The outer open balls are disjoint. -/
  sep : ∀ c d : C, c ≠ d → 20 * r ≤ dist (c : E) d
  /-- Uniform control of the exterior map. -/
  small : ∀ x : E, (∀ c : C, r < dist x c) → x ∈ h.source ∧ dist (h x) x < r / 10
  /-- The replacements. -/
  chart : C → OpenPartialHomeomorph E E
  /-- Domain of each replacement. -/
  source : ∀ c : C, (chart c).source = ball (c : E) (10 * r)
  /-- The centre is fixed. -/
  fixed : ∀ c : C, chart c c = c
  /-- The two definitions agree on the collars. -/
  collar : ∀ (c : C) (x : E), 6 * r ≤ dist x c → dist x c < 10 * r → chart c x = h x
  /-- Control of images of the inner balls. -/
  into : ∀ c : C, MapsTo (chart c) (ball (c : E) (8 * r)) (ball (c : E) (9 * r))

namespace Patches

variable {C : Set E} {r : ℝ} {h : OpenPartialHomeomorph E E}
    (p : Patches C r h) {x : E} {c : C}

open Classical in
/-- Replace the exterior map on the balls of radius six times the scale. -/
def merge (x : E) : E :=
  if hx : ∃ c : C, dist x c < 6 * r then p.chart hx.choose x else h x

theorem merge_far (hx : ∀ c : C, 6 * r ≤ dist x c) : p.merge x = h x :=
  dite_eq_right (show ¬ ∃ c : C, dist x c < 6 * r from
    fun ⟨c, hc⟩ ↦ (hx c).not_gt hc)

theorem merge_near (hx : dist x c < 10 * r) : p.merge x = p.chart c x := by
  by_cases hn : ∃ d : C, dist x d < 6 * r
  · have he : hn.choose = c := by
      by_contra hne
      linarith [p.sep _ _ hne, dist_triangle_left (hn.choose : E) c x, hn.choose_spec, p.pos]
    rw [merge, dite_eq_left hn, he]
  · push Not at hn
    exact (p.merge_far hn).trans (p.collar c x (hn c) hx).symm

theorem merge_center (c : C) : p.merge c = c := by
  rw [p.merge_near (c := c) (by rw [dist_self]; linarith [p.pos]), p.fixed]

theorem near_mem (hx : dist x c < 10 * r) : x ∈ (p.chart c).source := by
  rw [p.source]
  exact mem_ball.mpr hx

include p in
theorem far_mem (hx : ∀ c : C, 6 * r ≤ dist x c) :
    x ∈ h.source ∧ dist (h x) x < r / 10 :=
  p.small x (fun c ↦ by linarith [p.pos, hx c])

/-- The two formulas each preserve neighbourhood filters in their open domains. -/
theorem map_nhds (x : E) : map p.merge (𝓝 x) = 𝓝 (p.merge x) := by
  by_cases hn : ∃ c : C, dist x c < 10 * r
  · obtain ⟨c, hc⟩ := hn
    have he : p.merge =ᶠ[𝓝 x] p.chart c := by
      filter_upwards [isOpen_ball.mem_nhds (mem_ball.mpr hc)] with y hy
      exact p.merge_near (mem_ball.mp hy)
    rw [map_congr he, (p.chart c).map_nhds_eq (p.near_mem hc), p.merge_near hc]
  · push Not at hn
    have hd (c : C) : 6 * r ≤ dist x c := by linarith [p.pos, hn c]
    have he : p.merge =ᶠ[𝓝 x] h := by
      filter_upwards [ball_mem_nhds x p.pos] with y hy
      exact p.merge_far (fun c ↦ by
        linarith [mem_ball.mp hy, hn c, dist_triangle_left x (c : E) y, p.pos])
    rw [map_congr he, h.map_nhds_eq (p.far_mem hd).1, p.merge_far hd]

end Patches

end TopologyByExample.FixedPointIndex.CollarFill
