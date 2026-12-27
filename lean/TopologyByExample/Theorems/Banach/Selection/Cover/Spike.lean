/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Cover.Array
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Sparse arrays in the property C test

The greatest possible value of an entry in row n is 1/(n+1).
A choice of one label per row attains this bound and therefore
belongs to the convex Gδ of arrays with unbounded rescaled entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.BanachCK

namespace TopologyByExample.Banach.CoverSelection

variable {ι : Type*} [TopologicalSpace ι]

/-- The rescaled mass at one label cannot exceed the budget of its row. -/
theorem mass_le {z : Grid ι} (hz : z ∈ Rows ι) (n : ℕ) (i : ι) :
    mass z n i ≤ n + 1 := by
  simpa using hz.2 n {i}

/-- The rows uniformly decay to zero in the original coordinates. -/
theorem entry_le {z : Grid ι} (hz : z ∈ Rows ι) (n : ℕ) (i : ι) :
    z (n, i) ≤ 1 / (n + 1 : ℝ) := by
  have hp : (0 : ℝ) < n + 1 := by positivity
  have hh := mass_le hz n i
  unfold mass at hh
  rw [le_div_iff₀ hp]
  apply le_of_mul_le_mul_left _ hp
  rw [mul_one]
  convert hh using 1
  ring

variable [DiscreteTopology ι] [DecidableEq ι]

/-- The point with one label of maximal mass in each row. -/
def spike (i : ℕ → ι) : Grid ι :=
  C0.ofCofinite (fun p ↦ if p.2 = i p.1 then 1 / (p.1 + 1 : ℝ) else 0) (by
    refine C0.tendsto_cofinite_zero_iff_finite.mpr fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hε)
    refine ((finite_Iio N).image fun n ↦ (n, i n)).subset ?_
    rintro ⟨n, j⟩ hj
    by_cases he : j = i n
    · subst j
      refine ⟨n, mem_Iio.mpr (lt_of_not_ge fun hn ↦ ?_), rfl⟩
      have hle : ε ≤ 1 / (n + 1 : ℝ) := by
        simpa [Real.norm_eq_abs, abs_of_nonneg (by positivity : (0 : ℝ) ≤ n + 1)]
          using hj
      exact (hN n hn).not_ge hle
    · exact (hε.not_ge (by simpa [he] using hj)).elim)

/-- Coordinates of the sparse array. -/
theorem spike_apply (i : ℕ → ι) (n : ℕ) (j : ι) :
    spike i (n, j) = if j = i n then 1 / (n + 1 : ℝ) else 0 := rfl

/-- Rescaling recovers the whole row budget. -/
theorem mass_spike (i : ℕ → ι) (n : ℕ) (j : ι) :
    mass (spike i) n j = if j = i n then (n + 1 : ℝ) else 0 := by
  rw [mass, spike_apply]
  split
  · have hp : (0 : ℝ) < n + 1 := by positivity
    field_simp
  · simp

/-- Every choice of labels supplies a point of the target. -/
theorem spike_mem (i : ℕ → ι) : spike i ∈ Target ι := by
  refine ⟨⟨fun p ↦ ?_, fun n s ↦ ?_⟩, fun r ↦ ?_⟩
  · obtain ⟨n, j⟩ := p
    rw [spike_apply]
    split <;> positivity
  · simp_rw [mass_spike]
    rw [Finset.sum_ite_eq']
    split <;> [exact le_rfl; positivity]
  · obtain ⟨n, hn⟩ := exists_nat_gt r
    exact ⟨n, i n, by rw [mass_spike, ite_eq_left rfl]; linarith⟩

end TopologyByExample.Banach.CoverSelection
