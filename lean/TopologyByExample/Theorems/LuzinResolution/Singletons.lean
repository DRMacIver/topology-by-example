/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Intervals
import Mathlib.Tactic.Linarith

/-!
# Singleton components of the closure

The prescribed compactum is exactly the union of singleton
connected components in the closure of the chosen open intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Components

open Metric

variable {K : Set ℝ}

namespace Intervals

variable (A : Intervals K)

/-- Off K the family of intervals is locally finite, so each point
of the closure lies on a nondegenerate closed interval. -/
theorem substantial (hk : IsClosed K) (he : K.Nonempty)
    {x : ℝ} (hx : x ∈ closure A.region) (hn : x ∉ K) :
    ∃ J ⊆ closure A.region, IsPreconnected J ∧ x ∈ J ∧ ¬J.Subsingleton := by
  have hp := (hk.notMem_iff_infDist_pos he).mp hn
  obtain ⟨n, hn'⟩ := (A.small.eventually_lt_const (half_pos hp)).exists
  let F := ⋃ m ∈ Iio n, closure (ball (A.q m) (A.r m))
  let L := {y | infDist y K ≤ 3 * A.d n / 2}
  have hc : IsClosed (F ∪ L) :=
    ((finite_Iio n).isClosed_biUnion fun _ _ ↦ isClosed_closure).union
      (isClosed_le (continuous_infDist_pt K) continuous_const)
  have hs : A.region ⊆ F ∪ L := by
    intro y hy
    obtain ⟨m, hm⟩ := mem_iUnion.mp hy
    rcases lt_or_ge m n with h|h
    · exact Or.inl (mem_iUnion₂.mpr ⟨m, h, subset_closure hm⟩)
    right
    change infDist y K ≤ 3 * A.d n / 2
    have h' : infDist y K < 3 * A.d m / 2 := (A.band m y hm).2.2
    linarith [A.anti.antitone h]
  have hx' : x ∈ F := (closure_minimal hs hc hx).resolve_right fun h ↦ by
    change infDist x K ≤ 3 * A.d n / 2 at h
    change A.d n < infDist x K / 2 at hn'
    linarith
  obtain ⟨m, -, hm⟩ := mem_iUnion₂.mp hx'
  have ho : IsPreconnected (ball (A.q m) (A.r m)) := by
    rw [Real.ball_eq_Ioo]
    exact isPreconnected_Ioo
  refine ⟨_, closure_mono (subset_iUnion _ m), ho.closure, hm, ?_⟩
  intro h
  have hr := A.hr m
  have hy : A.q m + A.r m / 2 ∈ ball (A.q m) (A.r m) := by
    rw [Real.ball_eq_Ioo]
    constructor <;> linarith
  have h' := h (subset_closure (mem_ball_self hr)) (subset_closure hy)
  linarith

private theorem sub (hd : Dense Kᶜ) {Q : Set ℝ} (hq : IsPreconnected Q)
    (hs : Q ⊆ K) : Q.Subsingleton := by
  have h {x y : ℝ} (hx : x ∈ Q) (hy : y ∈ Q) (he : x < y) : False := by
    obtain ⟨z, hz, hz'⟩ := hd.exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr he)
    exact hz (hs (hq.ordConnected.out hx hy (Ioo_subset_Icc_self hz')))
  intro x hx y hy
  exact le_antisymm (le_of_not_gt (h hy hx)) (le_of_not_gt (h hx hy))

/-- A connected set in the closure meeting K cannot cross any of the
distance gaps, and hence must be a singleton. -/
theorem isolated_component (hk : IsClosed K) (hd : Dense Kᶜ)
    {Q : Set ℝ} (hq : IsPreconnected Q) (hs : Q ⊆ closure A.region)
    {x : ℝ} (hx : x ∈ Q) (hkx : x ∈ K) : Q.Subsingleton := by
  refine sub hd hq fun y hy ↦ by_contra fun hn ↦ ?_
  have hp := (hk.notMem_iff_infDist_pos ⟨x, hkx⟩).mp hn
  obtain ⟨n, hn'⟩ := (A.small.eventually_lt_const (half_pos hp)).exists
  have hd' := (A.anti (Nat.lt_succ_self n)).trans hn'
  have he : 2 * A.d (n + 1) ∈ Icc (infDist x K) (infDist y K) := by
    rw [infDist_zero_of_mem hkx]
    exact ⟨mul_nonneg (by norm_num) (A.pos _).le, by linarith⟩
  obtain ⟨z, hz, he'⟩ := hq.intermediate_value hx hy (continuous_infDist_pt K).continuousOn he
  have h₁ : 0 < A.d (n + 1) := A.pos _
  have h₂ : 4 * A.d (n + 1) < A.d n := A.gap n
  rcases A.gap_closure n (hs hz) with h|h <;> linarith

end Intervals

end Components

end TopologyByExample.LuzinResolution
