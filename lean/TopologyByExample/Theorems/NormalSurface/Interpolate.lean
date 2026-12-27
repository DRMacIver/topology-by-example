/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Slit
public import TopologyByExample.Theorems.NormalSurface.Average
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Choosing the width at a sequence of horizontal positions

Interpolate the desired small positive values by a uniformly convergent
sum of continuous functions. Adding the distance to the closed sequence
keeps the interpolant positive away from its prescribed zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

open Metric

variable {a : ℝ} {x : ℕ → ℝ}

/-- Separate a term from the rest of a convergent injective sequence. -/
theorem spike (h : Tendsto x atTop (𝓝 a)) (hi : Function.Injective x)
    (ha : ∀ n, x n ≠ a) (n : ℕ) :
    ∃ f : C(ℝ, ℝ), f a = 0 ∧ f (x n) = 1 ∧ (∀ i, i ≠ n → f (x i) = 0) ∧
      ∀ y, f y ∈ Icc (0 : ℝ) 1 := by
  let y (i : ℕ) := if i = n then a else x i
  have hy : Tendsto y atTop (𝓝 a) :=
    h.congr' ((eventually_gt_atTop n).mono fun i he ↦ (ite_eq_right he.ne').symm)
  have hn : x n ∉ insert a (range y) := by
    rintro (he | ⟨i, he⟩)
    · exact ha n he
    by_cases e : i = n
    · exact ha n (he.symm.trans (ite_eq_left e))
    exact e (hi ((ite_eq_right e).symm.trans he))
  obtain ⟨f, h₀, h₁, hb⟩ := exists_continuous_zero_one_of_isClosed
    hy.isCompact_insert_range.isClosed (isClosed_singleton (x := x n))
    (Set.disjoint_singleton_right.mpr hn)
  refine ⟨f, h₀ (mem_insert _ _), h₁ (mem_singleton _), ?_, hb⟩
  exact fun i he ↦ h₀ (Or.inr ⟨i, ite_eq_right he⟩)

theorem interpolate (h : Tendsto x atTop (𝓝 a)) (hi : Function.Injective x)
    (ha : ∀ n, x n ≠ a) (v : ℕ → ℝ) (hp : ∀ n, 0 < v n) (hb : ∀ n, v n ≤ Chart.weight n) :
    ∃ w : Pin a, ∀ n, w.w (x n) = v n := by
  choose f h₀ h₁ h₂ hf using spike h hi ha
  let K := insert a (range x)
  let g (y : ℝ) := ∑' n, v n * f n y
  have hnn (i y) : 0 ≤ v i * f i y := mul_nonneg (hp i).le (hf i y).1
  have hc : Continuous g := by
    apply continuous_tsum (f := fun i y ↦ v i * f i y)
      (fun i ↦ continuous_const.mul (f i).continuous) Chart.summable_weight
    intro i y
    rw [Real.norm_of_nonneg (hnn i y)]
    exact (mul_le_of_le_one_right (hp i).le (hf i y).2).trans (hb i)
  have he (i) : g (x i) = v i := by
    unfold g
    rw [tsum_eq_single i, h₁, mul_one]
    intro j hj
    rw [h₂ j i (Ne.symm hj), mul_zero]
  let w (y : ℝ) := g y + infDist y K
  have hw (i) : w (x i) = v i := by
    unfold w
    rw [he, infDist_zero_of_mem (show x i ∈ K from
      Or.inr (mem_range_self i)), add_zero]
  refine ⟨⟨w, hc.add (continuous_infDist_pt K), ?_, ?_⟩, hw⟩
  · have hr : a ∈ K := mem_insert _ _
    simp only [w, g, h₀, mul_zero, tsum_zero, infDist_zero_of_mem hr, add_zero]
  intro y hy
  by_cases hmem : y ∈ K
  · obtain ⟨i, rfl⟩ := hmem.resolve_left hy
    exact (hp i).trans_eq (hw i).symm
  have ht : 0 < infDist y K :=
    (h.isCompact_insert_range.isClosed.notMem_iff_infDist_pos
      ⟨a, mem_insert _ _⟩).mp hmem
  exact add_pos_of_nonneg_of_pos (tsum_nonneg fun i ↦ hnn i y) ht

end TopologyByExample.NormalSurface
