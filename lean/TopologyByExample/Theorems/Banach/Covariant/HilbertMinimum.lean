/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.StrongAction
public import Mathlib.Analysis.InnerProductSpace.Projection.Minimal
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# Fixed vectors near short orbits

A closed convex subset of a real Hilbert space has a unique point of
minimum norm. If an isometric action moves a vector by at most ε then
the closed convex set of vectors whose entire orbit lies within ε of
that vector yields a fixed vector with the same error bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Set

namespace TopologyByExample.Banach

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [CompleteSpace V]

/-- Existence and uniqueness of a point of minimum squared norm in a nonempty
closed convex subset of a Hilbert space. -/
theorem exists_unique_norm_sq_min {S : Set V} (hn : S.Nonempty) (hc : IsClosed S)
    (hv : Convex ℝ S) :
    ∃ z ∈ S, (∀ w ∈ S, ‖z‖ ^ 2 ≤ ‖w‖ ^ 2) ∧ ∀ w ∈ S, ‖w‖ ^ 2 = ‖z‖ ^ 2 → w = z := by
  obtain ⟨z, hz, he⟩ := exists_norm_eq_iInf_of_complete_convex hn hc.isComplete hv 0
  have hm (w : V) (hw : w ∈ S) : ‖z‖ ^ 2 ≤ ‖w‖ ^ 2 := by
    have h : ‖0 - z‖ ≤ ‖0 - w‖ := he.trans_le
      (ciInf_le ⟨0, forall_mem_range.mpr fun _ ↦ norm_nonneg _⟩ (⟨w, hw⟩ : S))
    rw [zero_sub, zero_sub, norm_neg, norm_neg] at h
    exact pow_le_pow_left₀ (norm_nonneg _) h _
  refine ⟨z, hz, hm, fun w hw hwe ↦ ?_⟩
  have h := hm _ (hv hw hz (by norm_num : 0 ≤ (1 / 2 : ℝ)) (by norm_num : 0 ≤ (1 / 2 : ℝ))
    (by norm_num))
  rw [← smul_add, norm_smul_of_nonneg (by norm_num : 0 ≤ (1 / 2 : ℝ))] at h
  by_contra hn
  have hp := pow_pos (norm_sub_pos_iff.mpr hn) 2
  linarith [parallelogram_law_with_norm ℝ w z]

/-- If an orthogonal action moves a vector by at most ε then there is a fixed
vector at distance at most ε. -/
theorem StrongLinearAction.exists_fixed_of_small_orbit {G : Type*} [Group G]
    [TopologicalSpace G] (π : StrongLinearAction G V) {v : V} {ε : ℝ}
    (h : ∀ g, ‖π.act g v - v‖ ≤ ε) : ∃ w : V, ‖w - v‖ ≤ ε ∧ ∀ g, π.act g w = w := by
  let S := ⋂ g, (π.act g) ⁻¹' closedBall v ε
  have hm (x : V) : x ∈ S ↔ ∀ g, ‖π.act g x - v‖ ≤ ε := by
    simp only [S, mem_iInter, mem_preimage, mem_closedBall, dist_eq_norm]
  have hc : IsClosed S :=
    isClosed_iInter fun g ↦ isClosed_closedBall.preimage (π.act g).continuous
  have hv : Convex ℝ S := convex_iInter fun g ↦
    (convex_closedBall v ε).linear_preimage (π.act g).toLinearMap
  obtain ⟨w, hw, -, hu⟩ := exists_unique_norm_sq_min ⟨v, (hm v).mpr h⟩ hc hv
  refine ⟨w, by simpa only [π.one_act] using (hm w).mp hw 1, fun g ↦ hu _ ?_ ?_⟩
  · exact (hm _).mpr fun k ↦ by rw [← π.mul_act]; exact (hm w).mp hw _
  · rw [LinearIsometry.norm_map]

end TopologyByExample.Banach
