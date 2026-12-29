/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Free
import TopologyByExample.Theorems.FixedPointAxisMotion
import TopologyByExample.Theorems.BrownMonotoneEngulfing
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith

/-!
# Sliding a ray forward inside a neighbourhood of its initial segment

An increasing line homeomorphism moves the origin forward while
fixing a terminal ray. Interpolate on nearby parallel lines and
leave the exterior of a thin closed tube fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Push

open Crossing BrownMonotone

local notation "V" => ℝ × ℝ × ℝ

/-- Move the origin to an interior point of a segment, carrying the
positive ray into the ray starting at the chosen point. -/
theorem along_axis {U : Set V} {c b : ℝ} (hc : c ∈ Ioo 0 b)
    (hu : IsOpen U) (hs : ∀ s ∈ Icc (0 : ℝ) b, (s, 0) ∈ U) :
    ∃ R : Isotopy V, Supported R U ∧ R.map 1 0 = (c, 0) ∧
      ∀ t : ℝ, 0 ≤ t → ∃ u ≥ c, R.map 1 (t, 0) = (u, 0) := by
  have hb := hc.1.trans hc.2
  have hsub : Icc (0 : ℝ) b ×ˢ ({0} : Set (ℝ × ℝ)) ⊆ U := by
    rintro ⟨s, y⟩ ⟨ht, hy⟩
    obtain rfl : y = 0 := hy
    exact hs s ht
  obtain ⟨A, B, ha, hB, hA, hz, hmem⟩ :=
    generalized_tube_lemma isCompact_Icc isCompact_singleton hu hsub
  obtain ⟨d, hd, hδ⟩ := nhds_basis_closedBall.mem_iff.mp
    (ha.mem_nhds (hA (left_mem_Icc.mpr hb.le)))
  obtain ⟨r, hr, hρ⟩ := nhds_basis_closedBall.mem_iff.mp (hB.mem_nhds (hz rfl))
  have hI : Icc (-d) b ⊆ A := by
    rintro s ⟨hl, hh⟩
    rcases le_total 0 s with h | h
    · exact hA ⟨h, hh⟩
    exact hδ (mem_closedBall_zero_iff.mpr (by rwa [Real.norm_eq_abs, abs_of_nonpos h,
      neg_le]))
  let g := bendOrderIso (-d) 0 c b (neg_lt_zero.mpr hd) hb
    ((neg_lt_zero.mpr hd).trans hc.1) hc.2
  have gl (t) (ht : t ≤ -d) : g t = t := bendOrderIso_apply_le _ _ _ _ _ _ _ _ ht
  have gu (t) (ht : b ≤ t) : g t = t := bendOrderIso_apply_ge _ _ _ _ _ _ _ _ ht
  have gc : g 0 = c := bendOrderIso_apply_middle _ _ _ _ _ _ _ _
  have gb (s) : |g s - s| ≤ b + d := by
    by_cases hl : s ≤ -d
    · rw [gl s hl, sub_self, abs_zero]
      exact (add_pos hb hd).le
    by_cases hh : b ≤ s
    · rw [gu s hh, sub_self, abs_zero]
      exact (add_pos hb hd).le
    have h₁ := g.monotone (not_le.mp hl).le
    have h₂ := g.monotone (not_le.mp hh).le
    rw [gl _ le_rfl] at h₁
    rw [gu _ le_rfl] at h₂
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  obtain ⟨θ, h₀, h₁, hθ⟩ := exists_continuous_zero_one_of_isClosed
    (isOpen_ball (x := (0 : ℝ × ℝ)) (ε := r)).isClosed_compl isClosed_singleton
    (disjoint_singleton_right.mpr (not_not.mpr (mem_ball_self hr)))
  let f (p : V) := p.1 + θ p.2 * (g p.1 - p.1)
  have hg : Continuous g := g.continuous
  have hf : Continuous f := by unfold f; fun_prop
  have hm (y) : StrictMono (fun s ↦ f (s, y)) :=
    strictMono_blend strictMono_id g.strictMono ⟨θ y, hθ y⟩
  have hbound (p) : |f p - p.1| ≤ b + d := by
    unfold f
    rw [add_sub_cancel_left, abs_mul, abs_of_nonneg (hθ _).1]
    exact (mul_le_of_le_one_left (abs_nonneg _) (hθ _).2).trans (gb _)
  obtain ⟨R, he, hi⟩ := axis_isotopy hf hm hbound
  have heq (s) : R.map 1 (s, 0) = (g s, 0) := by
    rw [he]
    simp [f, h₁ (show (0 : ℝ × ℝ) ∈ ({0} : Set (ℝ × ℝ)) from rfl)]
  refine ⟨R, ⟨_, isCompact_Icc.prod (isCompact_closedBall _ _),
    (prod_mono hI hρ).trans hmem, fun t p hp ↦ hi t p ?_⟩,
    (heq 0).trans (by rw [gc]), fun t ht ↦ ⟨g t, gc.symm.trans_le (g.monotone ht), heq t⟩⟩
  by_cases h : p.2 ∈ ball 0 r
  · have hn : p.1 ∉ Icc (-d) b := fun h' ↦ hp ⟨h', ball_subset_closedBall h⟩
    rcases not_and_or.mp hn with hl | hh
    · simp [f, gl _ (not_le.mp hl).le]
    simp [f, gu _ (not_le.mp hh).le]
  simp [f, h₀ (show p.2 ∈ (ball 0 r)ᶜ from h)]

end TopologyByExample.FixedPointIndex.Cancellation.Three.Push
