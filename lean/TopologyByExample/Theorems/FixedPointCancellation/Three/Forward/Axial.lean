/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Three.Forward.Scalar
public import TopologyByExample.Theorems.DirectionalCancellation.Tube
public import TopologyByExample.Theorems.FixedPointSupportedSpace
import TopologyByExample.Theorems.FixedPointAxisMotion
import Mathlib.Topology.UrysohnsLemma

/-!
# Advancing the axis of a tube

Use the forward line map on a smaller tube. On each parallel line
interpolate with the identity using a transverse cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open DirectionalCancellation

/-- Move the axis by the forward line map. Both endpoints stay fixed
throughout. Near the axis the final formula is independent of height. -/
theorem advance_axis (E : Type) [NormedAddCommGroup E] [ProperSpace E]
    {R : ℝ} (hr : 0 < R) :
    ∃ H ∈ Isotopy.supportedIn (tube E R), (∀ t, H.map t (0, 0) = (0, 0)) ∧
      (∀ t, H.map t (1, 0) = (1, 0)) ∧
      ∀ᶠ y in 𝓝 (0 : E), ∀ s, H.map 1 (s, y) = (advance R s, y) := by
  obtain ⟨θ, h₀, h₁, hθ⟩ := exists_continuous_zero_one_of_isClosed
    (isOpen_ball (x := (0 : E)) (ε := R)).isClosed_compl
    (isClosed_closedBall (x := 0) (ε := R / 2))
    (disjoint_compl_left.mono_right (closedBall_subset_ball (half_lt_self hr)))
  let f (p : ℝ × E) := p.1 + θ p.2 * (advance R p.1 - p.1)
  have hc : Continuous f := by unfold f advance; fun_prop
  have hm (y) : StrictMono (fun s ↦ f (s, y)) :=
    strictMono_blend strictMono_id (advance_strict R) ⟨θ y, hθ y⟩
  have hb (p) : |f p - p.1| ≤ 1 + 2 * R := by
    unfold f
    rw [add_sub_cancel_left, abs_mul, abs_of_nonneg (hθ _).1]
    exact (mul_le_of_le_one_left (abs_nonneg _) (hθ _).2).trans (advance_bound hr _)
  obtain ⟨H, hh, hfix⟩ := axis_isotopy hc hm hb
  have haxis (t s) (hs : advance R s = s) : H.map t (s, 0) = (s, 0) :=
    hfix _ _ (by simp [f, hs])
  refine ⟨H, fun t p hp ↦ ?_, fun t ↦ haxis _ _ ?_, fun t ↦ haxis _ _ ?_, ?_⟩
  · apply hfix
    by_cases h : p.2 ∈ ball 0 R
    · have hn : p.1 ∉ Icc (-R) (1 + R) := fun h' ↦ hp ⟨h', ball_subset_closedBall h⟩
      have he : advance R p.1 = p.1 := by
        rcases not_and_or.mp hn with hl | hu
        · exact advance_low hr (not_le.mp hl).le
        exact advance_high hr (not_le.mp hu).le
      simp [f, he]
    simp [f, h₀ (show p.2 ∈ (ball 0 R)ᶜ from h)]
  · simpa using (advance_start hr).self_of_nhds
  · norm_num [(advance_finish hr).self_of_nhds]
  filter_upwards [closedBall_mem_nhds (0 : E) (half_pos hr)] with y hy s
  rw [hh]
  simp [f, h₁ hy]

end TopologyByExample.FixedPointIndex.Cancellation.Three
