/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Transition
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Positivity

/-!
# Averaging countably many heights

Use a convex combination with every coefficient positive. The domain
of the average is exactly the union of the domains of the summands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

namespace Chart

theorem bot (f : Chart) (x : ℝ) : Tendsto (fun y ↦ f.z ⟨x, y⟩) atBot (𝓝 0) := by
  refine tendsto_order.mpr ⟨fun _ h ↦ Eventually.of_forall fun _ ↦ h.trans (f.pos _), ?_⟩
  intro a ha
  obtain ⟨b, h, hb⟩ := exists_between (lt_min ha zero_lt_one)
  obtain ⟨y, hy⟩ := f.onto x b ⟨h, (lt_min_iff.mp hb).2⟩
  exact (eventually_le_atBot y).mono fun _ hl ↦
    (f.mono x hl).trans_lt (hy.trans_lt (lt_min_iff.mp hb).1)

theorem top (f : Chart) (x : ℝ) : Tendsto (fun y ↦ f.z ⟨x, y⟩) atTop (𝓝 1) := by
  refine tendsto_order.mpr ⟨?_, fun _ h ↦ Eventually.of_forall fun _ ↦ (f.bound _).trans_lt h⟩
  intro a ha
  obtain ⟨b, hb, h⟩ := exists_between (max_lt ha zero_lt_one)
  obtain ⟨y, hy⟩ := f.onto x b ⟨(max_lt_iff.mp hb).2, h⟩
  exact (eventually_ge_atTop y).mono fun _ hl ↦
    ((max_lt_iff.mp hb).1.trans_eq hy.symm).trans_le (f.mono x hl)

/-- Positive coefficients summing to one. -/
def weight (n : ℕ) : ℝ := 1 / 2 / 2 ^ n

theorem weight_pos (n : ℕ) : 0 < weight n := by unfold weight; positivity

theorem summable_weight : Summable weight := summable_geometric_two' 1

theorem total_weight : ∑' n, weight n = 1 := tsum_geometric_two' 1

variable (F : ℕ → Chart)

/-- A single system of heights for the countable union. -/
def avg (p : Point) := ∑' i, weight i * (F i).z p

theorem minor (p : Point) (i : ℕ) : weight i * (F i).z p ≤ weight i :=
  mul_le_of_le_one_right (weight_pos i).le ((F i).bound p)

theorem majorant (p : Point) (i : ℕ) : ‖weight i * (F i).z p‖ ≤ weight i := by
  rw [Real.norm_of_nonneg (mul_pos (weight_pos i) ((F i).pos p)).le]
  exact minor F p i

theorem series (p : Point) : Summable fun i ↦ weight i * (F i).z p :=
  summable_weight.of_norm_bounded (majorant F p)

theorem avg_pos (p : Point) : 0 < avg F p :=
  (series F p).tsum_pos (fun i ↦ (mul_pos (weight_pos i) ((F i).pos p)).le) 0
    (mul_pos (weight_pos 0) ((F 0).pos p))

theorem avg_bound (p : Point) : avg F p ≤ 1 :=
  ((series F p).tsum_le_tsum (minor F p) summable_weight).trans_eq total_weight

theorem avg_mem (p : Point) : avg F p < 1 ↔ ∃ i, p ∈ (F i).domain := by
  constructor
  · intro h
    by_contra! hn
    have he (i) : (F i).z p = 1 :=
      ((F i).bound p).antisymm (le_of_not_gt (hn i))
    simp only [avg, he, mul_one, total_weight, lt_self_iff_false] at h
  rintro ⟨i, hi⟩
  have h : weight i * (F i).z p < weight i := mul_lt_of_lt_one_right (weight_pos i) hi
  exact ((series F p).tsum_lt_tsum (minor F p) h summable_weight).trans_eq total_weight

theorem avg_mono (x : ℝ) : Monotone (fun y ↦ avg F ⟨x, y⟩) := by
  intro a b h
  exact (series F _).tsum_le_tsum
    (fun i ↦ mul_le_mul_of_nonneg_left ((F i).mono x h) (weight_pos i).le) (series F _)

theorem avg_strict (x y y' : ℝ) (h : y < y') (hy : avg F ⟨x, y⟩ < 1) :
    avg F ⟨x, y⟩ < avg F ⟨x, y'⟩ := by
  obtain ⟨j, hj⟩ := (avg_mem F _).mp hy
  exact (series F _).tsum_lt_tsum
    (fun i ↦ mul_le_mul_of_nonneg_left ((F i).mono x h.le) (weight_pos i).le)
    (mul_lt_mul_of_pos_left ((F j).strict x _ _ h hj) (weight_pos j)) (series F _)

theorem continuous_avg {X : Type*} [TopologicalSpace X] {p : X → Point}
    (h : ∀ i, Continuous ((F i).z ∘ p)) : Continuous (avg F ∘ p) :=
  continuous_tsum (f := fun i x ↦ weight i * (F i).z (p x))
    (fun i ↦ continuous_const.mul (h i)) summable_weight (fun i x ↦ majorant F (p x) i)

end Chart

end TopologyByExample.NormalSurface
