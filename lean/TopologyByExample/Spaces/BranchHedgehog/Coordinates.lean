/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Words
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# A family of functions detecting tips of arms

The k-th function vanishes up to the threshold k/(k+1)
and takes value one at the tip. On an arm belonging to a
branch, the corresponding digit chooses the threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- The last point on the initial interval where the k-th function vanishes. -/
def level (k : ℕ) : I :=
  ⟨1 - 1 / ((k : ℝ) + 1), by
    refine ⟨sub_nonneg.mpr ?_, sub_le_self _ (by positivity)⟩
    exact (div_le_iff₀ (by positivity)).mpr (by simp)⟩

theorem tendsto_level : Tendsto level atTop (𝓝 1) := by
  apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
  change Tendsto (fun n : ℕ ↦ 1 - 1 / ((n : ℝ) + 1)) atTop (𝓝 (1 : ℝ))
  simpa only [sub_zero] using (tendsto_const_nhds (x := (1 : ℝ))).sub
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))

/-- The function which vanishes up to `k / (k + 1)` and then rises linearly to one. -/
def slope (k : ℕ) (t : I) : ℝ := max 0 (((k : ℝ) + 1) * t.val - k)

theorem continuous_slope (k : ℕ) : Continuous (slope k) := by unfold slope; fun_prop

theorem slope_mono (k : ℕ) : Monotone (slope k) := by
  intro s t h
  exact max_le_max le_rfl (sub_le_sub (mul_le_mul_of_nonneg_left h (by positivity)) le_rfl)

@[simp] theorem slope_zero (k : ℕ) : slope k 0 = 0 := by
  simp [slope]

@[simp] theorem slope_one (k : ℕ) : slope k 1 = 1 := by
  simp [slope]

theorem slope_level (k : ℕ) : slope k (level k) = 0 := by
  have h : ((k : ℝ) + 1) * (1 - 1 / ((k : ℝ) + 1)) - k = 0 := by
    field_simp
    ring
  exact (congrArg (max 0) h).trans (max_self _)

theorem slope_le (k : ℕ) (t : I) : slope k t ≤ t.val := by
  have h := mul_le_of_le_one_right (Nat.cast_nonneg (α := ℝ) k) t.property.2
  exact max_le t.property.1 (by linarith)

open Classical in
/-- The coordinate of a branch on the arm of a word, zero unless the word is an
initial segment of the branch. -/
def along (h : Branch) (w : Word) (t : I) : ℝ :=
  if w ∈ range (cut h) then slope (reading h w) t else 0

theorem along_on (h : Branch) {w : Word} (hw : w ∈ range (cut h)) (t : I) :
    along h w t = slope (reading h w) t := ite_eq_left hw

theorem along_off (h : Branch) {w : Word} (hw : w ∉ range (cut h)) (t : I) :
    along h w t = 0 := ite_eq_right hw

theorem continuous_along (h : Branch) (w : Word) : Continuous (along h w) := by
  by_cases hw : w ∈ range (cut h)
  · exact (continuous_slope _).congr (fun t ↦ (along_on h hw t).symm)
  exact continuous_const.congr (fun t ↦ (along_off h hw t).symm)

theorem along_mono (h : Branch) (w : Word) : Monotone (along h w) := by
  intro s t hst
  by_cases hw : w ∈ range (cut h)
  · rw [along_on _ hw, along_on _ hw]
    exact slope_mono _ hst
  rw [along_off _ hw, along_off _ hw]

@[simp] theorem along_zero (h : Branch) (w : Word) : along h w 0 = 0 := by
  by_cases hw : w ∈ range (cut h)
  · exact (along_on _ hw _).trans (slope_zero _)
  exact along_off _ hw _

theorem along_le (h : Branch) (w : Word) (t : I) : along h w t ≤ t.val := by
  by_cases hw : w ∈ range (cut h)
  · exact (along_on _ hw _).le.trans (slope_le _ _)
  exact (along_off _ hw _).le.trans t.property.1

end TopologyByExample.BranchHedgehog
