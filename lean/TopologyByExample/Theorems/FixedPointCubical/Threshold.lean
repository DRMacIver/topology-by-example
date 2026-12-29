/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Apex
import Mathlib.Tactic.Linarith

/-!
# The wall is a zero level set

The upper and lower fillings give weak and strict inequalities for
the height. Its dependence on signed coordinates is Lipschitz.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep
open scoped Topology

namespace Apex

variable (A : Apex) {x y : Pt} {i : Axis} {b : Bits} {t : ℝ}

theorem le_height (x y : Pt) : A.height x - dist x y ≤ A.height y := by
  obtain ⟨b, hb, hu⟩ := A.attained x
  refine A.test.mp ⟨b, hb, fun i hi ↦ ?_⟩
  have hd := dist_le_pi_dist x y i
  rw [Real.dist_eq, abs_le] at hd
  have he := hu _ hi
  unfold num rise at *
  split_ifs at he ⊢ <;> linarith

theorem continuous : Continuous A.height := by
  refine Metric.continuous_iff.mpr (fun x ε he ↦ ⟨ε, he, fun y hy ↦ ?_⟩)
  rw [Real.dist_eq, abs_lt]
  have h := A.le_height x y
  rw [dist_comm] at h
  constructor <;> linarith [A.le_height y x]

theorem height_add (x : Pt) (t : ℝ) : A.height (x + t • A.rise) = A.height x + t := by
  apply le_antisymm
  · apply sub_le_iff_le_add.mp
    obtain ⟨b, hb, hu⟩ := A.attained (x + t • A.rise)
    exact A.test.mp ⟨b, hb, fun i hi ↦ sub_le_iff_le_add.mpr
      ((hu _ hi).trans_eq (A.num_add x t i))⟩
  · obtain ⟨b, hb, hu⟩ := A.attained x
    exact A.test.mp ⟨b, hb, fun i hi ↦ by rw [num_add]; exact add_le_add_left (hu i hi) _⟩

theorem fill_high (x : Pt) (i) :
    fill (dir 0 x) A.pref i = A.pref i ↔ 0 ≤ A.num x i := by
  simp only [fill, dir, Pi.zero_apply, side, num, rise]
  cases A.pref i <;> simp <;> split_ifs <;> simp <;> linarith

theorem fill_low (x : Pt) (i) :
    fill (dir 0 x) (neg A.pref) i = A.pref i ↔ 0 < A.num x i := by
  simp only [fill, dir, Pi.zero_apply, side, num, rise, neg_apply]
  cases A.pref i <;> simp <;> split_ifs <;> simp <;> linarith

theorem high (x : Pt) : A.mask (fill (dir 0 x) A.pref) ↔ 0 ≤ A.height x := by
  rw [← A.test]
  refine ⟨fun h ↦ ⟨_, h, fun i ↦ (A.fill_high x i).mp⟩, ?_⟩
  rintro ⟨b, hb, hu⟩
  apply A.inc.all hb
  intro i
  by_cases hi : b i = A.pref i
  · exact .inr ((A.fill_high _ i).mpr (hu i hi))
  rcases either_sign (fill (dir 0 x) A.pref i) (A.pref i) with h | h
  · exact .inr h
  exact .inl (h.trans ((either_sign _ _).resolve_left hi).symm)

theorem low (x : Pt) : A.mask (fill (dir 0 x) (neg A.pref)) ↔ 0 < A.height x := by
  constructor
  · intro h
    obtain ⟨i, hi, hu⟩ := A.min_axis x h
    exact ((A.fill_low x i).mp hi).trans_le (A.test.mp ⟨_, h, hu⟩)
  intro ht
  obtain ⟨b, hb, hu⟩ := A.attained x
  apply A.inc.all hb
  intro i
  by_cases hi : b i = A.pref i
  · exact .inr ((A.fill_low x i).mpr (ht.trans_le (hu i hi)))
  rcases either_sign (fill (dir 0 x) (neg A.pref) i) (A.pref i) with h | h
  · exact .inr h
  exact .inl (h.trans ((either_sign _ _).resolve_left hi).symm)

theorem wall (x : Pt) : A.mask.wall (dir 0 x) ↔ A.height x = 0 := by
  rw [A.inc.boundary, high, low, not_lt, and_comm, ← le_antisymm_iff]

end Apex

end TopologyByExample.FixedPointIndex.Cubical
