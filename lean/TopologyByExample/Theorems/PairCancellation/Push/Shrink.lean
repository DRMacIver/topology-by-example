/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Free
import TopologyByExample.Theorems.FixedPointAlexander
import TopologyByExample.Theorems.BrownMonotoneEngulfing

/-!
# Shrinking an initial ball while preserving a ray

A radial homeomorphism can put the whole smaller ball in any given
neighbourhood of its centre. Its final action preserves each ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Push

open Crossing BrownMonotone

local notation "V" => ℝ × ℝ × ℝ

/-- Shrink a ball into a prescribed neighbourhood of its centre
inside a slightly larger ball, retaining the nonnegative axis. -/
theorem shrink_ball {U A : Set V} {r R : ℝ} (hr : 0 < r) (hr' : r < R)
    (hU : closedBall 0 R ⊆ U) (ha : A ∈ 𝓝 0) :
    ∃ D : Isotopy V, Supported D U ∧ MapsTo (D.map 1) (closedBall 0 r) A ∧
      ∀ t : ℝ, 0 ≤ t → ∃ u : ℝ, 0 ≤ u ∧ D.map 1 (t, 0) = (u, 0) := by
  obtain ⟨ε, hε, hs⟩ := nhds_basis_closedBall.mem_iff.mp ha
  obtain ⟨s, h₀, h₁⟩ := exists_between (lt_min hε (hr.trans hr'))
  obtain ⟨hε', hs'⟩ := lt_min_iff.mp h₁
  let B : V ≃ₜ V := radialBend 0 r s R le_rfl hr hr' h₀ hs'
  have hb : ∀ x ∉ ball (0 : V) R, B x = x := fun x hx ↦
    radialBend_eq_of_le_norm _ _ _ _ _ _ _ _ _ (le_of_not_gt fun h ↦ hx
      (mem_ball_zero_iff.mpr h))
  obtain ⟨D, hd, he⟩ := Isotopy.alexander (hr.trans hr') hb
  have hD : Supported D U := ⟨_, isCompact_closedBall _ _, hU,
    fun t x hx ↦ hd _ _ fun h ↦ hx (ball_subset_closedBall h)⟩
  refine ⟨D, hD, fun x hx ↦ ?_, fun t ht ↦ ?_⟩
  · rw [he]
    apply hs
    apply closedBall_subset_closedBall hε'.le
    rw [← radialBend_image_closedBall 0 r s R le_rfl hr hr' h₀ hs']
    exact mem_image_of_mem _ hx
  let g := bendOrderIso 0 r s R hr hr' h₀ hs'
  have hg : g 0 = 0 := bendOrderIso_apply_le _ _ _ _ _ _ _ _ le_rfl
  let v : V := (t, 0)
  let a := g ‖v‖ / ‖v‖
  have hn : 0 ≤ a := div_nonneg (hg.symm.trans_le (g.monotone (norm_nonneg v))) (norm_nonneg v)
  refine ⟨a * t, mul_nonneg hn ht, ?_⟩
  rw [he]
  exact Prod.ext rfl (smul_zero a)

end TopologyByExample.FixedPointIndex.Cancellation.Three.Push
