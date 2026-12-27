/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupHomeomorphism
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity

/-!
# An analytic limit of finite interpolations

Choose the sizes of successive perturbations so that their sum never
exceeds one half. Each stabilised value survives in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

/-- Size allowed for the next perturbation. -/
noncomputable def size (n : ℕ) : ℝ := (1 / 2) ^ n * (1 / 4)

/-- Combined bound for the first finitely many perturbations. -/
noncomputable def total (n : ℕ) : ℝ := ∑ i ∈ Finset.range n, size i

theorem size_pos (n : ℕ) : 0 < size n := by
  unfold size
  positivity

theorem sum_size : HasSum size (1 / 2) := by
  have h := (hasSum_geometric_of_lt_one (r := 1 / 2) (by norm_num) (by norm_num)).mul_right
    (1 / 4 : ℝ)
  norm_num at h
  exact h

theorem total_succ (n : ℕ) : total (n + 1) = total n + size n := Finset.sum_range_succ _ _

theorem total_le (n : ℕ) : total n ≤ 1 / 2 :=
  (sum_size.summable.sum_le_tsum (Finset.range n) (fun i _ ↦ (size_pos i).le)).trans_eq
    sum_size.tsum_eq

/-- An analytic perturbation of the identity realising all the values
at which the interpolation stabilises. -/
theorem limit {g : ℕ → ℝ ≃ₜ ℝ} (h₀ : ∀ x, g 0 x = x)
    (hs : ∀ n, Bound (size n) (fun x ↦ g (n + 1) x - g n x)) :
    ∃ h : ℝ ≃ₜ ℝ, AnalyticOnNhd ℝ h univ ∧ AnalyticOnNhd ℝ h.symm univ ∧
      ∀ x y, (∀ᶠ n in atTop, g n x = y) → h x = y := by
  have hb := Bound.tsum hs sum_size
  obtain ⟨h, he⟩ := hb.homeo le_rfl
  obtain ⟨ha, hi⟩ := hb.inverse le_rfl he
  refine ⟨h, ha, hi, fun x y hxy ↦ ?_⟩
  have ht := (Bound.summable hs sum_size.summable x).hasSum.tendsto_sum_nat
  have hu : ∀ᶠ n in atTop, (∑ i ∈ Finset.range n, (g (i + 1) x - g i x)) = y - x := by
    filter_upwards [hxy] with n hn
    rw [Finset.sum_range_sub (fun i ↦ g i x), hn, h₀]
  rw [he, tendsto_nhds_unique_of_eventuallyEq ht tendsto_const_nhds hu, add_sub_cancel]

end TopologyByExample.BernsteinGroup
