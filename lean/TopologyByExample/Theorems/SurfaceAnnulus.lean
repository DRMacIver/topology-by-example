/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceLevelLoop
import Mathlib.Analysis.Convex.Topology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A smooth circle inside a topological annulus

Suppose the atlas covers a neighbourhood of the unit circle but may
miss points of the disc. A circle in a regular separating level
surrounds all the missed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

namespace Atlas

variable {A : Atlas ℂ}

private theorem inner_radius (h : sphere (0 : ℂ) 1 ⊆ A.domain) :
    ∃ r : ℝ, 0 ≤ r ∧ r < 1 ∧ closedBall (0 : ℂ) 1 \ A.domain ⊆ closedBall (0 : ℂ) r := by
  let S := insert (0 : ℂ) (closedBall 0 1 \ A.domain)
  have hs : IsCompact S :=
    ((isCompact_closedBall _ _).inter_right A.open_domain.isClosed_compl).insert _
  obtain ⟨x, hx, hm⟩ := hs.exists_isMaxOn (insert_nonempty _ _) continuous_norm.continuousOn
  refine ⟨‖x‖, norm_nonneg _, ?_, fun z hz ↦ mem_closedBall_zero_iff.mpr
    (hm (mem_insert_of_mem _ hz))⟩
  rcases mem_insert_iff.mp hx with rfl | hx
  · simp
  exact (mem_closedBall_zero_iff.mp hx.1).lt_of_ne fun he ↦
    hx.2 (h (mem_sphere_zero_iff_norm.mpr he))

private theorem disc_inside {φ : ℂ ≃ₜ ℂ} (h0 : φ 0 = 0) {r : ℝ} (hr : 0 ≤ r)
    (hd : ∀ z ∈ closedBall (0 : ℂ) r, z ∉ loop φ) :
    closedBall (0 : ℂ) r ⊆ φ '' ball 0 1 := by
  intro z hz
  refine ⟨φ.symm z, mem_ball_zero_iff.mpr ?_, φ.apply_symm_apply _⟩
  by_contra! h
  have hc := (convex_closedBall (0 : ℂ) r).isPreconnected
  have hl : ‖φ.symm 0‖ ≤ 1 := by
    rw [φ.symm_apply_eq.mpr h0.symm, norm_zero]
    exact zero_le_one
  obtain ⟨w, hw, he⟩ := hc.intermediate_value (mem_closedBall_self hr) hz
    φ.symm.continuous.norm.continuousOn (show (1 : ℝ) ∈ Icc ‖φ.symm 0‖ ‖φ.symm z‖ from ⟨hl, h⟩)
  exact hd w hw ⟨φ.symm w, mem_sphere_zero_iff_norm.mpr he, φ.apply_symm_apply _⟩

/-- A smooth level circle inside the unit disc surrounds all points of
the disc omitted by the atlas. -/
theorem annulus (h : sphere (0 : ℂ) 1 ⊆ A.domain) :
    ∃ (f : ℂ → ℝ) (φ : ℂ ≃ₜ ℂ), A.Smooth f ∧ φ 0 = 0 ∧ loop φ ⊆ ball (0 : ℂ) 1 ∧
      A.Level f (loop φ) ∧ closedBall (0 : ℂ) 1 \ A.domain ⊆ φ '' ball 0 1 := by
  obtain ⟨r, hr, hr', hs⟩ := inner_radius h
  have hb : sphere (0 : ℂ) 1 ⊆ (closedBall (0 : ℂ) r)ᶜ := by
    intro z hz he
    exact hr'.not_ge ((mem_sphere_zero_iff_norm.mp hz).symm.trans_le
      (mem_closedBall_zero_iff.mp he))
  obtain ⟨f, hf, hl, hu, hd⟩ := cut (isCompact_closedBall (0 : ℂ) 1)
    (isCompact_sphere _ _) h isClosed_closedBall.isOpen_compl hb
  have hr0 (z : ℂ) (hz : z ∈ closedBall (0 : ℂ) r) : f z < 1 :=
    hl z (closedBall_subset_closedBall hr'.le hz) (not_not.mpr hz)
  obtain ⟨φ, h0, hc, hlev⟩ := enclosing_level hf (hr0 0 (mem_closedBall_self hr)) hu hd
  exact ⟨f, φ, hf, h0, hc, hlev, hs.trans (disc_inside h0 hr
    fun z hz hw ↦ (hr0 z hz).ne (hlev.eq_one hw))⟩

assert_standard_axioms annulus

end Atlas

end TopologyByExample.FixedPointIndex.Surface
