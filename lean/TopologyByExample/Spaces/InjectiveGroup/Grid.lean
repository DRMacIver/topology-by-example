/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Limit
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.Linarith

/-!
# Uniform thresholds

Uniform grids with mesh tending to zero give an average with exactly the
desired mass below every threshold in the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

/-- An indicator of comparison with a threshold. -/
def cut (s t : ℝ) : ℝ := if s < t then 1 else 0

theorem cut_mem (s t : ℝ) : cut s t ∈ Icc 0 1 := by
  unfold cut
  split <;> simp

theorem cut_mono {s t u : ℝ} (h : t ≤ u) : cut s t ≤ cut s u := by
  unfold cut
  split_ifs with a b <;> first | simp | exact (b (a.trans_le h)).elim

namespace Mean

/-- Average over the mesh `1 / (n + 1)` in the unit interval. -/
def grid (n : ℕ) : Mean ℝ where
  form := {
    toFun := fun f ↦ (∑ i ∈ Finset.range (n + 1), f (i / (n + 1 : ℝ))) / (n + 1 : ℝ)
    map_add' := by
      intro f g
      simp only [Pi.add_apply, Finset.sum_add_distrib, add_div]
    map_smul' := by
      intro c f
      simp only [Pi.smul_apply, RingHom.id_apply, smul_eq_mul, ← Finset.mul_sum, mul_div_assoc] }
  bounds := by
    intro f a b h
    have hn : 0 < (n + 1 : ℝ) := by positivity
    change (∑ i ∈ Finset.range (n + 1), f (i / (n + 1 : ℝ))) / (n + 1 : ℝ) ∈ Icc a b
    rw [mem_Icc, le_div_iff₀ hn, div_le_iff₀ hn, mul_comm a, mul_comm b]
    constructor
    · simpa using Finset.sum_le_sum (s := Finset.range (n + 1))
        (fun i _ ↦ (h (i / (n + 1 : ℝ))).1)
    · simpa using Finset.sum_le_sum (s := Finset.range (n + 1))
        (fun i _ ↦ (h (i / (n + 1 : ℝ))).2)

theorem grid_cut (n : ℕ) {t : ℝ} (ht : t ∈ Icc 0 1) :
    grid n (fun s ↦ cut s t) = ⌈t * (n + 1 : ℝ)⌉₊ / (n + 1 : ℝ) := by
  have hn : 0 < (n + 1 : ℝ) := by positivity
  have hc : ⌈t * (n + 1 : ℝ)⌉₊ ≤ n + 1 := by
    rw [Nat.ceil_le, Nat.cast_add, Nat.cast_one]
    exact mul_le_of_le_one_left hn.le ht.2
  have he : (Finset.range (n + 1)).filter (fun i : ℕ ↦ i / (n + 1 : ℝ) < t) =
      Finset.range ⌈t * (n + 1 : ℝ)⌉₊ := by
    ext i
    simp only [Finset.mem_filter, Finset.mem_range, div_lt_iff₀ hn, ← Nat.lt_ceil]
    exact and_iff_right_of_imp fun h ↦ h.trans_le hc
  change (∑ i ∈ Finset.range (n + 1), cut (i / (n + 1 : ℝ)) t) / (n + 1 : ℝ) = _
  simp only [cut, ← Finset.sum_filter, he, Finset.sum_const, Finset.card_range,
    nsmul_eq_mul, mul_one]

/-- An average realizing all uniform threshold probabilities. -/
def uniform : Mean ℝ := limit grid

theorem uniform_cut {t : ℝ} (ht : t ∈ Icc 0 1) :
    uniform (fun s ↦ cut s t) = t := by
  apply limit_eq
  have h := tendsto_const_nhds (x := t) |>.add
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  rw [add_zero] at h
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h ?_ ?_
  · intro n
    dsimp only
    rw [grid_cut n ht, le_div_iff₀ (by positivity)]
    exact Nat.le_ceil _
  · intro n
    dsimp only
    rw [grid_cut n ht]
    change _ ≤ t + 1 / (n + 1 : ℝ)
    have hn : 0 < (n + 1 : ℝ) := by positivity
    rw [div_le_iff₀ hn, add_mul, div_mul_cancel₀ _ hn.ne']
    exact (Nat.ceil_lt_add_one (mul_nonneg ht.1 hn.le)).le

end Mean
end
end TopologyByExample.InjectiveGroup
