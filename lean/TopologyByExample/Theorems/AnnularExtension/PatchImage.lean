/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Patches
public import TopologyByExample.Theorems.AnnularExtension.Global
import Mathlib.Tactic.Linarith

/-!
# A homeomorphism from separated replacements

The image of each modified ball misses the images of the other modified
balls. A point in the exterior mapping to the same region must already
lie within the larger ball covered by the same chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.CollarFill.Patches

variable {E : Type*} [MetricSpace E] {C : Set E} {r : ℝ}
    {h : OpenPartialHomeomorph E E} (p : Patches C r h) {x y : E} {c : C}

theorem image_near (hx : dist x c < 6 * r) : dist (p.merge x) c < 9 * r := by
  rw [p.merge_near (c := c) (by linarith [p.pos])]
  exact mem_ball.mp (p.into c (mem_ball.mpr (by linarith [p.pos])))

theorem bounded (x : E) : dist (p.merge x) x < 15 * r := by
  by_cases hn : ∃ c : C, dist x c < 6 * r
  · obtain ⟨c, hc⟩ := hn
    exact (dist_triangle_right _ _ (c : E)).trans_lt (by linarith [p.image_near hc])
  · push Not at hn
    rw [p.merge_far hn]
    linarith [(p.far_mem hn).2, p.pos]

private theorem eq_of_near (hx : dist x c < 6 * r) (he : p.merge x = p.merge y) : x = y := by
  have him := p.image_near hx
  rw [he] at him
  have hy : dist y c < 10 * r := by
    by_cases hn : ∃ d : C, dist y d < 6 * r
    · obtain ⟨d, hd⟩ := hn
      by_cases heq : c = d
      · rw [heq]
        linarith [p.pos]
      · linarith [p.sep c d heq, p.image_near hd,
          dist_triangle_left (c : E) d (p.merge y), p.pos]
    · push Not at hn
      rw [p.merge_far hn] at him
      linarith [(p.far_mem hn).2, dist_triangle_left y (c : E) (h y), p.pos]
  have hx' : dist x c < 10 * r := by linarith [p.pos]
  rw [p.merge_near hx', p.merge_near hy] at he
  exact (p.chart c).injOn (p.near_mem hx') (p.near_mem hy) he

theorem injective : Injective p.merge := by
  intro x y he
  by_cases hx : ∃ c : C, dist x c < 6 * r
  · exact p.eq_of_near hx.choose_spec he
  by_cases hy : ∃ c : C, dist y c < 6 * r
  · exact (p.eq_of_near hy.choose_spec he.symm).symm
  push Not at hx hy
  rw [p.merge_far hx, p.merge_far hy] at he
  exact h.injOn (p.far_mem hx).1 (p.far_mem hy).1 he

include p in
/-- Simultaneous replacement on the inner balls gives a global homeomorphism
of any connected proper metric space with the indicated charts. -/
theorem exists_homeomorph [ConnectedSpace E] [ProperSpace E] :
    ∃ H : E ≃ₜ E, (∀ c : C, H c = c) ∧
      (∀ x : E, (∀ c : C, 6 * r ≤ dist x c) → H x = h x) ∧
      ∀ x, dist (H x) x < 15 * r := by
  obtain ⟨H, he⟩ := homeomorph_of_bounded p.injective p.map_nhds p.bounded
  exact ⟨H, fun c ↦ (he c).trans (p.merge_center c),
    fun x hx ↦ (he x).trans (p.merge_far hx), fun x ↦ by rw [he]; exact p.bounded x⟩

end TopologyByExample.FixedPointIndex.CollarFill.Patches
