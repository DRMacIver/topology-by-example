/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith

/-!
# Positive Lipschitz error bounds for open neighbourhoods of the diagonal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.Banach.Frechet

variable {F : Type*} [PseudoMetricSpace F]

/-- A continuous error bound with Lipschitz constant at most a half.
Three successive comparisons will fit in the given neighbourhood. -/
theorem exists_tolerance {U : Set (F × F)} (ho : IsOpen U) (hd : ∀ y, (y, y) ∈ U) :
    ∃ r : F → ℝ, Continuous r ∧ (∀ y, 0 < r y) ∧
      (∀ y z, 2 * (r y - r z) ≤ dist y z) ∧
      ∀ y u v, dist y u < 3 * r y → dist y v < 3 * r y → (u, v) ∈ U := by
  rcases eq_empty_or_nonempty Uᶜ with h | h
  · exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_lt_one, fun _ _ ↦ by simp,
      fun _ _ _ _ _ ↦ by simp [compl_empty_iff.mp h]⟩
  let r (y : F) := infDist (y, y) Uᶜ / 4
  have hp (y) : 0 < r y := div_pos
    ((ho.isClosed_compl.notMem_iff_infDist_pos h).mp (not_not.mpr (hd y))) (by norm_num)
  refine ⟨r, ((continuous_infDist_pt Uᶜ).comp (continuous_id.prodMk continuous_id)).div_const _,
    hp, fun y z ↦ ?_, fun y u v hu hv ↦ ?_⟩
  · have hb := infDist_le_infDist_add_dist (s := Uᶜ) (x := (y, y)) (y := (z, z))
    rw [Prod.dist_eq, max_self] at hb
    unfold r
    linarith [dist_nonneg (x := y) (y := z)]
  · refine not_not.mp (notMem_of_dist_lt_infDist (s := Uᶜ) (x := (y, y)) (y := (u, v)) ?_)
    rw [Prod.dist_eq]
    refine (max_lt hu hv).trans ?_
    have hpos := hp y
    unfold r at *
    linarith

/-- Error control after approximating both projections of a tube. -/
theorem mem_of_three_steps {U : Set (F × F)} {r : F → ℝ}
    (hl : ∀ y z, 2 * (r y - r z) ≤ dist y z)
    (hc : ∀ y u v, dist y u < 3 * r y → dist y v < 3 * r y → (u, v) ∈ U)
    {x y u v : F} (hxy : dist x y < r y) (hx : dist x u < r x)
    (hy : dist y v < r y) : (u, v) ∈ U := by
  have hp := dist_nonneg.trans_lt hxy
  apply hc y
  · linarith [hl x y, dist_triangle y x u, dist_comm y x]
  · linarith

end TopologyByExample.Banach.Frechet
