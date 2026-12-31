/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Local
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Choosing endpoints of gaps on the midpoint axis

The wave centred at one endpoint is large at the other.
This symmetric condition can be preserved as the intervals
split into two shorter ones.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Gaps

/-- A position is inaccessible within the indicated neighbourhood. -/
def High (a b : ℝ) : Prop := 1 / 2 < |wave a b|

variable {a b ε : ℝ} {E : Set ℝ}

theorem High.swap (h : High a b) : High b a := by
  unfold High wave
  rw [show a - b = -(b - a) by ring, inv_neg, Real.sin_neg, abs_neg]
  exact h

private theorem large_near (hne : a ≠ b) (he : 0 < ε) :
    ∃ r ∈ uIoo a b, |r - a| < ε ∧ High a r := by
  obtain ⟨r, hr, hr', hw⟩ := wave_near a 1 (by simp)
    (lt_min he (abs_pos.mpr (sub_ne_zero.mpr (Ne.symm hne))))
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hr'
  rcases lt_or_gt_of_ne hne with h | h
  · rw [abs_of_pos (sub_pos.mpr h)] at h₂
    refine ⟨r, mem_uIoo_of_lt hr (by linarith [(abs_lt.mp h₂).2]), h₁, ?_⟩
    rw [High, hw]
    norm_num
  rw [abs_of_neg (sub_neg.mpr h)] at h₂
  refine ⟨a - (r - a), mem_uIoo_of_gt (by linarith [(abs_lt.mp h₂).2]) (by linarith),
    ?_, ?_⟩
  · rwa [show a - (r - a) - a = -(r - a) by ring, abs_neg]
  unfold High wave
  unfold wave at hw
  rw [show a - (r - a) - a = -(r - a) by ring, inv_neg, Real.sin_neg, abs_neg, hw]
  norm_num

private theorem nhds_high (h : High a b) (hne : b ≠ a) :
    {x | High a x} ∈ 𝓝 b :=
  (continuousAt_wave hne).abs.preimage_mem_nhds (Ioi_mem_nhds h)

/-- There are sites arbitrarily close to a on either available
side at which its wave has large amplitude. -/
theorem pick (h : Throughout E) (ha : a ∈ interval) (hb : b ∈ interval)
    (hne : a ≠ b) (he : 0 < ε) :
    ∃ c ∈ E, c ∈ uIoo a b ∧ |c - a| < ε ∧ High a c := by
  let U := uIoo a b ∩ (Metric.ball a ε ∩ {x | High a x})
  obtain ⟨r, hr, hd, hw⟩ := large_near hne he
  have hu : U ∈ 𝓝 r := inter_mem (isOpen_Ioo.mem_nhds hr)
    (inter_mem (Metric.isOpen_ball.mem_nhds (by rwa [Metric.mem_ball, Real.dist_eq]))
      (nhds_high hw (fun e ↦ left_notMem_uIoo (e ▸ hr))))
  have hs : U ⊆ Ioo (-1 : ℝ) 1 :=
    inter_subset_left.trans (Ioo_subset_Ioo (le_min ha.1 hb.1) (max_le ha.2 hb.2))
  have hm := h.many (interior U) (interior_subset.trans hs) isOpen_interior
    ⟨r, mem_interior_iff_mem_nhds.mpr hu⟩
  obtain ⟨c, hc, hc'⟩ := Set.ne_empty_iff_nonempty.mp (show E ∩ interior U ≠ ∅ from
    fun e ↦ hm (by rw [e]; exact countable_empty))
  obtain ⟨hc₁, hc₂, hc₃⟩ := interior_subset hc'
  exact ⟨c, hc, hc₁, by rwa [Metric.mem_ball, Real.dist_eq] at hc₂, hc₃⟩

/-- Retain a short interval adjacent to a. Everywhere on this
interval the wave centred on the opposite endpoint is large. -/
theorem shorten (h : Throughout E) (ha : a ∈ E) (hb : b ∈ E)
    (hne : a ≠ b) (hw : High a b) :
    ∃ c ∈ E, c ∈ uIoo a b ∧ High a c ∧ 2 * |c - a| < |b - a| ∧
      ∀ y ∈ uIcc a c, High b y := by
  obtain ⟨δ, hd, hs⟩ := Metric.mem_nhds_iff.mp (nhds_high hw.swap hne)
  obtain ⟨c, hc, hc', he, hl⟩ := pick h (Ioo_subset_Icc_self (h.sub ha))
    (Ioo_subset_Icc_self (h.sub hb)) hne
    (lt_min hd (half_pos (abs_pos.mpr (sub_ne_zero.mpr (Ne.symm hne)))))
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp he
  refine ⟨c, hc, hc', hl, by linarith, fun y hy ↦ hs ?_⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact (abs_sub_left_of_mem_uIcc hy).trans_lt h₁

end Gaps

end Axis

end TopologyByExample.LuzinResolution
