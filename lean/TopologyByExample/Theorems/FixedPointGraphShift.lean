/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# A controlled shift of the points of a graph

Translate along the real coordinate by a displacement depending on the
base, tapering linearly to zero a third of a unit away from the graph.
The displacement along each fibre has Lipschitz constant at most 3/4.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

private def graphShift (c d u : ℝ) : ℝ :=
  u + max (1 - 3 * |u - c|) 0 * d

private theorem graphShift_outside {c : ℝ} (hc : |c| ≤ 1 / 6) (d : ℝ)
    {u : ℝ} (hu : 1 / 2 ≤ |u|) : graphShift c d u = u := by
  have h : 1 - 3 * |u - c| ≤ 0 := by linarith [abs_sub_abs_le_abs_sub u c]
  rw [graphShift, max_eq_right h, zero_mul, add_zero]

private theorem graphShift_bound (c d u : ℝ) : dist (graphShift c d u) u ≤ |d| := by
  rw [Real.dist_eq, graphShift, add_sub_cancel_left, abs_mul,
    abs_of_nonneg (le_max_right _ _)]
  exact mul_le_of_le_one_left (abs_nonneg _) (max_le
    (sub_le_self _ (mul_nonneg (by norm_num) (abs_nonneg _))) zero_le_one)

private theorem graphShift_bijective {c d : ℝ} (hc : |c| ≤ 1 / 6) (hd : |d| ≤ 1 / 4) :
    Function.Bijective (graphShift c d) := by
  constructor
  · intro x y h
    by_contra hxy
    have he : x - y = (max (1 - 3 * |y - c|) 0 - max (1 - 3 * |x - c|) 0) * d := by
      rw [sub_mul]
      unfold graphShift at h
      linarith
    have hb : |max (1 - 3 * |y - c|) 0 - max (1 - 3 * |x - c|) 0| ≤ 3 * |x - y| := by
      refine (abs_max_sub_max_le_abs _ _ _).trans ?_
      rw [sub_sub_sub_cancel_left, ← mul_sub, abs_mul, abs_of_nonneg (by norm_num : (0:ℝ) ≤ 3)]
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      simpa only [sub_sub_sub_cancel_right] using abs_abs_sub_abs_le_abs_sub (x - c) (y - c)
    have hl : |x - y| ≤ 3 * |x - y| * (1 / 4) := by
      exact (congrArg abs he).trans_le ((abs_mul _ _).trans_le
        (mul_le_mul hb hd (abs_nonneg _) (by positivity)))
    linarith [abs_pos.mpr (sub_ne_zero.mpr hxy)]
  · intro y
    rcases le_or_gt (1 / 2) |y| with hy | hy
    · exact ⟨y, graphShift_outside hc d hy⟩
    have hf : Continuous (graphShift c d) := by unfold graphShift; fun_prop
    have hm : y ∈ Icc (graphShift c d (-(1 / 2))) (graphShift c d (1 / 2)) := by
      rw [graphShift_outside hc d (by norm_num), graphShift_outside hc d (by norm_num)]
      exact ⟨(abs_lt.mp hy).1.le, (abs_lt.mp hy).2.le⟩
    obtain ⟨x, -, hx⟩ := intermediate_value_Icc (by norm_num : -(1 / 2 : ℝ) ≤ 1 / 2)
      hf.continuousOn hm
    exact ⟨x, hx⟩

/-- An isotopy that shifts the graph of s by v along each real fibre.
All motion is in that coordinate, stays within the prescribed bound,
and has support in the half-unit strip. -/
theorem graph_shift_isotopy {E : Type*} [MetricSpace E] [ProperSpace E] [Nonempty E]
    {s v : E → ℝ} (hs : Continuous s) (hv : Continuous v)
    (h₁ : ∀ z, |s z| ≤ 1 / 6) (h₂ : ∀ z, |v z| ≤ 1 / 4) :
    ∃ H : Isotopy (ℝ × E), (∀ t p, (H.map t p).2 = p.2) ∧
      (∀ t p, dist (H.map t p).1 p.1 ≤ |v p.2|) ∧
      (∀ t p, 1 / 2 ≤ |p.1| ∨ v p.2 = 0 → H.map t p = p) ∧
      ∀ u z, u = s z ∨ v z = 0 → H.map 1 (u, z) = (u + v z, z) := by
  let f (t : I) (p : ℝ × E) := (graphShift (s p.2) (t * v p.2) p.1, p.2)
  have hf : Continuous fun p : I × (ℝ × E) ↦ f p.1 p.2 := by unfold f graphShift; fun_prop
  have h₀ (p) : f 0 p = p := by simp [f, graphShift]
  have ht (t : I) (z : E) : |(t : ℝ) * v z| ≤ |v z| := by
    rw [abs_mul, abs_of_nonneg t.property.1]
    exact mul_le_of_le_one_left (abs_nonneg _) t.property.2
  have hb (t : I) : Function.Bijective (f t) := by
    have h (z : E) := graphShift_bijective (h₁ z) ((ht t z).trans (h₂ z))
    constructor
    · rintro ⟨x, z⟩ ⟨y, w⟩ he
      obtain rfl : z = w := congrArg Prod.snd he
      exact Prod.ext ((h z).injective (congrArg Prod.fst he)) rfl
    · rintro ⟨y, z⟩
      obtain ⟨x, hx⟩ := (h z).surjective y
      exact ⟨(x, z), Prod.ext hx rfl⟩
  have hd (t : I) (p : ℝ × E) : dist (f t p).1 p.1 ≤ |v p.2| :=
    (graphShift_bound _ _ _).trans (ht t p.2)
  have hm (t : I) (p : ℝ × E) : dist (f t p) p ≤ 1 / 4 := by
    rw [Prod.dist_eq]
    exact max_le ((hd t p).trans (h₂ _)) ((dist_self p.2).trans_le (by norm_num))
  obtain ⟨H, hH⟩ := Isotopy.exists_of_bounded f hf h₀ hb hm
  refine ⟨H, fun t p ↦ by rw [hH], fun t p ↦ by rw [hH]; exact hd t p,
    fun t p h ↦ ?_, fun u z h ↦ ?_⟩
  · rw [hH]
    rcases h with h | h
    · exact Prod.ext (graphShift_outside (h₁ _) _ h) rfl
    · simp [f, graphShift, h]
  · rw [hH]
    rcases h with rfl | h <;> simp [f, graphShift, *]

end TopologyByExample.FixedPointIndex
