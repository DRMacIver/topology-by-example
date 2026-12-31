/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Control
public import TopologyByExample.Theorems.AnnularExtension.Injection
import TopologyByExample.Theorems.AnnularExtension.Coverage
import Mathlib.Tactic.Linarith

/-!
# The image contains the smaller ball

Compactness excludes extra boundary points of the filled image. After
coverage, the same compactness argument gives openness at the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {h : OpenPartialHomeomorph E E} {k : E ≃ₜ E} {x : E}

private theorem inner (hh : Small h) (hx : x ∈ closedBall 0 8)
    (hy : ‖fill h k x‖ < 7) : x ∈ ball 0 8 := by
  replace hx := mem_closedBall_zero_iff.mp hx
  apply mem_ball_zero_iff.mpr
  by_contra! hl
  rw [fill_collar h k (by linarith)] at hy
  linarith [(hh.bounds (x := x) (by linarith) (by linarith)).1]

variable [ProperSpace E]

/-- The image of the radius-eight ball contains the radius-seven ball. -/
theorem Shrink.covers (hk : Shrink h k) (hh : Small h) :
    ball 0 7 ⊆ fill h k '' ball 0 8 := by
  let C := fill h k '' closedBall 0 8
  have hc : IsClosed C := ((isCompact_closedBall _ _).image_of_continuousOn
    ((hk.continuousOn hh).mono (closedBall_subset_ball (by norm_num)))).isClosed
  have hi (y : E) (hy : y ≠ 0) (hy' : ‖y‖ < 7) (hyC : y ∈ C) : C ∈ 𝓝 y := by
    obtain ⟨z, hz, rfl⟩ := hyC
    have hn : z ≠ 0 := fun he ↦ hy (he.symm ▸ fill_zero h k)
    have hz' : ‖z‖ < 10 := (mem_closedBall_zero_iff.mp hz).trans_lt (by norm_num)
    rw [← hk.map_nhds hh hn hz']
    exact image_mem_map (closedBall_mem_nhds_of_mem (inner hh hz hy'))
  have hs (x : E) (hx : ‖x‖ = 6) : (ball x (1 / 5) ∩ C).Nonempty := by
    refine ⟨h x, mem_ball.mpr ?_, x, mem_closedBall_zero_iff.mpr (by linarith),
      fill_collar h k hx.ge⟩
    exact (hh x (by linarith) (by linarith)).2.trans (by norm_num)
  intro y hy
  by_cases hy₀ : y = 0
  · exact ⟨0, mem_ball_self (by norm_num), (fill_zero h k).trans hy₀.symm⟩
  replace hy := mem_ball_zero_iff.mp hy
  obtain ⟨x, hx, rfl⟩ := cover_punctured hc hi hs hy₀ hy
  exact ⟨x, inner hh hx hy, rfl⟩

/-- Openness of the extension at zero, using the image of a compact complement. -/
theorem Shrink.open_zero (hk : Shrink h k) (hh : Small h) :
    𝓝 (fill h k 0) ≤ map (fill h k) (𝓝 0) := by
  rw [fill_zero]
  intro T hT
  obtain ⟨U, hU, ho, hu⟩ := _root_.mem_nhds_iff.mp (mem_map.mp hT)
  let A := closedBall (0 : E) 8 \ U
  have hs : A ⊆ ball 0 10 := sdiff_subset.trans (closedBall_subset_ball (by norm_num))
  have hc : IsClosed (fill h k '' A) := (((isCompact_closedBall _ _).diff ho).image_of_continuousOn
    ((hk.continuousOn hh).mono hs)).isClosed
  have hn : (0 : E) ∉ fill h k '' A := by
    rintro ⟨x, hx, he⟩
    exact hk.ne_zero hh (x := x) (fun h ↦ hx.2 (h.symm ▸ hu)) (mem_ball_zero_iff.mp (hs hx)) he
  filter_upwards [ball_mem_nhds (0 : E) (show (0 : ℝ) < 7 by norm_num),
    hc.isOpen_compl.mem_nhds hn] with y hy hy'
  obtain ⟨x, hx, rfl⟩ := hk.covers hh hy
  exact hU (show x ∈ U from by_contra fun he ↦ hy' ⟨x, ⟨ball_subset_closedBall hx, he⟩, rfl⟩)

end TopologyByExample.FixedPointIndex.CollarFill
