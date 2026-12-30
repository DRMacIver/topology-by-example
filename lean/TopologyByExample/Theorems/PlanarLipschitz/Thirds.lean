/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.SeriesCriterion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Geometric scales for the series criterion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

/-- Radii whose corresponding area estimates use disjoint regions. -/
def third (i : ℕ) : ℝ := (1 / 3 : ℝ) ^ i

theorem third_pos (i : ℕ) : 0 < third i := pow_pos (by norm_num) _

theorem third_le (i : ℕ) : third i ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

theorem third_step (i : ℕ) : 3 * third (i + 1) = third i := by
  unfold third
  rw [pow_succ]
  linarith

theorem third_tendsto : Tendsto third atTop (𝓝 0) :=
  (summable_scales third_pos fun i ↦ (third_step i).le).tendsto_atTop_zero

theorem third_cover : Ioc 0 1 ⊆ ⋃ i, Icc (third (i + 1)) (third i) := by
  intro x hx
  obtain ⟨i, hi, hi'⟩ := exists_nat_pow_near_of_lt_one hx.1 hx.2
    (show (0 : ℝ) < 1 / 3 by norm_num) (by norm_num)
  exact mem_iUnion.mpr ⟨i, hi.le, hi'⟩

end TopologyByExample.PlanarLipschitz
