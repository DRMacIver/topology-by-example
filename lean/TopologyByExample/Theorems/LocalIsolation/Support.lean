/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Move
public import TopologyByExample.Theorems.TorusTrick.Compactification
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact support and an invariant inner ball

A homeomorphism of bounded displacement which preserves an inner ball can
be cut off in any slightly larger ball. The restriction to the inner ball
is unchanged, and fixed outward rays remain fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {V : Type*} [NormedAddCommGroup V]
  {s R M : ℝ} {G : V ≃ₜ V}

theorem supported [ProperSpace V] (hs : s < R) (hg : ∀ x, s ≤ ‖x‖ → G x = x) :
    Inside G (ball 0 R) :=
  ⟨closedBall 0 s, closedBall_subset_ball hs, isCompact_closedBall _ _,
    fun x hx ↦ hg x (lt_of_not_ge (mt mem_closedBall_zero_iff.mpr hx)).le⟩

theorem cut [NormedSpace ℝ V] [ProperSpace V] (hs : 0 < s) (hR : s < R) (B : V ≃ₜ V)
    (hb : ∀ x, dist (B x) x ≤ M)
    (hB : ∀ x, ‖B x‖ ≤ s ↔ ‖x‖ ≤ s) :
    ∃ W : V ≃ₜ V, Inside W (ball 0 R) ∧ (∀ x, ‖W x‖ ≤ s ↔ ‖x‖ ≤ s) ∧
      (∀ x, ‖x‖ ≤ s → W x = B x) ∧
      ∀ x, (∀ t : ℝ, 1 ≤ t → B (t • x) = t • x) → W x = x := by
  obtain ⟨r, hr, hr'⟩ := exists_between hR
  obtain ⟨W, hw, he, hf⟩ := TorusTrick.compactify hs hr B hb
  have h (x : V) (hx : ‖x‖ ≤ s) := he x hx ((hB x).mpr hx)
  refine ⟨W, supported hr' hw, fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩, h, hf⟩
  · obtain ⟨y, hy⟩ := B.surjective (W x)
    have hy' := (hB y).mp (hy.symm ▸ hx)
    rwa [← W.injective ((h y hy').trans hy)]
  · rw [h x hx]
    exact (hB x).mpr hx

theorem maps_closedBall (h : Inside G (ball 0 R)) {x : V} (hx : ‖x‖ ≤ R) :
    ‖G x‖ ≤ R := by
  by_cases h' : x ∈ ball 0 R
  · exact (mem_ball_zero_iff.mp (h.maps h')).le
  rwa [h.fix h']

theorem maps_interior [NormedSpace ℝ V] (hs : 0 < s) (hg : ∀ x, ‖x‖ ≤ s → ‖G x‖ ≤ s)
    {x : V} (hx : ‖x‖ < s) : ‖G x‖ < s := by
  have hf : G '' closedBall 0 s ⊆ closedBall 0 s :=
    image_subset_iff.mpr (fun y hy ↦ mem_closedBall_zero_iff.mpr
      (hg y (mem_closedBall_zero_iff.mp hy)))
  have h := interior_mono hf (G.isOpenMap.image_interior_subset _ (mem_image_of_mem G
    (ball_subset_interior_closedBall (mem_ball_zero_iff.mpr hx))))
  rwa [interior_closedBall _ hs.ne', mem_ball_zero_iff] at h

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
