/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Isolated
public import TopologyByExample.Theorems.FixedPointCancellation.Install
public import TopologyByExample.Theorems.FixedPointCancellation.Move
import Mathlib.Tactic.Abel

/-!
# Replacing one affine germ in chart coordinates

Put a small realization into a ball contained in the original
affine neighbourhood and disjoint from the other fixed points. Its
support is compact in the prescribed open region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [ProperSpace E] {f : X → X} {e : E → X} {U S : Set E} {x : E}
  {A B : E →ₗ[ℝ] E}

/-- Install a prescribed germ by changing the input coordinates. -/
theorem Installs.local_change (hi : Installs A B) (hf : FiniteAffine f e S)
    (hg : Germ f e x A) (hu : IsOpen U) (hx : x ∈ U) :
    ∃ K : E ≃ₜ E, Inside K (U \ (S \ {x})) ∧
      (∀ z, f (e (K z)) = e z ↔ f (e z) = e z) ∧
      ∀ᶠ z in 𝓝 x, f (e (K z)) = e (x + B (z - x)) := by
  let W := U \ (S \ {x})
  have hw : IsOpen W := hu.sdiff (hf.finite.sdiff (t := {x})).isClosed
  have hxw : x ∈ W := ⟨hx, fun h ↦ h.2 rfl⟩
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp (hg.and (hw.mem_nhds hxw))
  obtain ⟨k, hk, he, hfix⟩ := hi r hr
  let K := ((Homeomorph.subRight x).trans k).trans (Homeomorph.addLeft x)
  have hK (z) : K z = x + k (z - x) := rfl
  have ho (z) (hz : z ∉ ball x r) : K z = z := by
    rw [hK, hk _ (by rw [mem_ball_zero_iff, ← dist_eq_norm]; exact hz), add_sub_cancel]
  have hb (z) (hz : z ∈ ball x r) : f (e (K z)) = e (x + A (k (z - x))) := by
    have hzi : K z ∈ ball x r := by
      by_contra hn
      exact hn ((K.injective (ho _ hn)).symm ▸ hz)
    rw [(hs (ball_subset_closedBall hzi)).1, hK, add_sub_cancel_left]
  have h' : ∀ᶠ z in 𝓝 x, f (e (K z)) = e (x + B (z - x)) := by
    have ht : Tendsto (fun z ↦ z - x) (𝓝 x) (𝓝 0) := by
      have hc : Continuous fun z ↦ z - x := by fun_prop
      simpa only [sub_self] using hc.tendsto x
    filter_upwards [ball_mem_nhds x hr, ht.eventually he] with z hz hz'
    rw [hb z hz, hz']
  refine ⟨K, ⟨closedBall x r, fun z hz ↦ (hs hz).2, isCompact_closedBall _ _,
    fun z hz ↦ ho _ (fun h ↦ hz (ball_subset_closedBall h))⟩, fun z ↦ ?_, h'⟩
  by_cases hz : z ∈ ball x r
  · have h₀ : f (e (K x)) = e x := by
      simpa only [sub_self, map_zero, add_zero] using h'.self_of_nhds
    constructor
    · intro he'
      rw [hb z hz] at he'
      have hzx : A (k (z - x)) = z - x := eq_sub_of_add_eq' (hf.chart.injective he')
      obtain rfl := sub_eq_zero.mp (hfix _ hzx)
      exact hg.fixed
    · intro he'
      have hzs := (hf.at_chart z).mp he'
      have hzw := (hs (ball_subset_closedBall hz)).2
      obtain rfl : z = x := by_contra fun hn ↦ hzw.2 ⟨hzs, hn⟩
      exact h₀
  rw [ho _ hz]

end TopologyByExample.FixedPointIndex.Cancellation
