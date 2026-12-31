/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Three.Forward.Half
public import TopologyByExample.Theorems.DirectionalCancellation.Tube
import Mathlib.Tactic.Linarith

/-!
# Transverse adjustment at both ends of a segment

The support of either isotopy misses the opposite endpoint.
Their composite fixes the axis and has the required transverse
germs at both ends.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open DirectionalCancellation

variable {E : Type} [NormedAddCommGroup E] {R : ℝ}

private theorem support_tube {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    {J : Isotopy (ℝ × E)} (h : J ∈ Isotopy.supportedIn (closedBall (s, 0) R)) :
    J ∈ Isotopy.supportedIn (tube E R) := by
  intro t p hp
  apply h
  intro hx
  rw [mem_closedBall, Prod.dist_eq, Real.dist_eq, max_le_iff, abs_le] at hx
  exact hp ⟨⟨by linarith [hs.1, hx.1.1], by linarith [hs.2, hx.1.2]⟩, hx.2⟩

/-- Perform the two transverse adjustments simultaneously while preserving the axis. -/
theorem transverse_ends (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
    (hr : 0 < R) (hr' : R < 1) :
    ∃ J ∈ Isotopy.supportedIn (tube E R), (∀ t s, J.map t (s, 0) = (s, 0)) ∧
      (∀ᶠ p in 𝓝 0, J.map 1 p = (p.1, (2 : ℝ) • p.2)) ∧
      ∀ᶠ p in 𝓝 (1, 0), J.map 1 p = (p.1, (1 / 2 : ℝ) • p.2) := by
  obtain ⟨L, hl, ha, he⟩ := transverse_double E hr
  obtain ⟨M, hm, hb, hf⟩ := transverse_half E hr
  have hl' := support_tube (E := E) (R := R) (J := L) (left_mem_Icc.mpr zero_le_one) hl
  have hm' := support_tube (right_mem_Icc.mpr zero_le_one) hm
  have hdist : dist ((1, 0) : ℝ × E) 0 = 1 := by
    rw [dist_zero_right, Prod.norm_def, norm_one, norm_zero, max_eq_left zero_le_one]
  refine ⟨L.trans M, Isotopy.trans_mem_supportedIn hl' hm',
    fun t s ↦ (congrArg (M.map t) (ha t s)).trans (hb t s), ?_, ?_⟩
  · have ho : ∀ᶠ p in 𝓝 0, L.map 1 p ∉ closedBall ((1, 0) : ℝ × E) R := by
      apply (isClosed_closedBall.isOpen_compl.preimage (L.map 1).continuous).mem_nhds
      change L.map 1 (0, 0) ∉ closedBall (1, 0) R
      rw [ha, mem_closedBall, dist_comm]
      exact not_le.mpr (hr'.trans_eq hdist.symm)
    filter_upwards [ho, he] with p hp hp'
    exact (hm 1 _ hp).trans hp'
  have ho : ∀ᶠ p in 𝓝 ((1, 0) : ℝ × E), p ∉ closedBall 0 R :=
    isClosed_closedBall.isOpen_compl.mem_nhds (by
      rw [mem_compl_iff, mem_closedBall, hdist]
      exact not_le.mpr hr')
  filter_upwards [ho, hf] with p hp hp'
  exact (congrArg (M.map 1) (hl 1 _ hp)).trans hp'

end TopologyByExample.FixedPointIndex.Cancellation.Three
