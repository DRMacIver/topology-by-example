/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Phases
public import Mathlib.Tactic.LinearCombination

/-!
# Straight segments in the classes

Two points constructed using the same affine branches have coordinate sequences
whose convex combinations give the coordinates along their joining segment.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

private theorem wave_mix {x y a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : a + b = 1) {p : Plane} {i : ℕ}
    (hx : ∃ s : unitInterval, x = slot p i s) (hy : ∃ t : unitInterval, y = slot p i t) :
    wave (a * x + b * y) = a * wave x + b * wave y := by
  obtain ⟨s, rfl⟩ := hx
  obtain ⟨t, rfl⟩ := hy
  let u : unitInterval := ⟨a * s.val + b * t.val, by
    constructor
    · exact add_nonneg (mul_nonneg ha s.prop.1) (mul_nonneg hb t.prop.1)
    · exact (add_le_add (mul_le_of_le_one_right ha s.prop.2)
        (mul_le_of_le_one_right hb t.prop.2)).trans_eq hab⟩
  have he : a * slot p i s + b * slot p i t = slot p i u := by
    unfold slot u
    simp only
    linear_combination (start (scale i * coord (i + 2) p)) * hab
  rw [he, wave_slot, wave_slot, wave_slot]

private theorem coord_mix {p x y : Plane} {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : a + b = 1) (hx : ∀ i, ∃ s : unitInterval, coord i x = slot p i s)
    (hy : ∀ i, ∃ s : unitInterval, coord i y = slot p i s) (i : ℕ) :
    coord i (a • x + b • y) = a * coord i x + b * coord i y := by
  induction i using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more i hi hj =>
    apply mul_left_cancel₀ (scale_pos i).ne'
    have h := coord_eq i (a • x + b • y)
    rw [hi, hj, wave_mix ha hb hab (hx _) (hy _)] at h
    linear_combination a * coord_eq i x + b * coord_eq i y - h

/-- Every class contains a segment whose endpoint first coordinates differ by 1/8. -/
theorem class_segment (p : Plane) :
    ∃ x y : Plane, x ≠ y ∧ segment ℝ x y ⊆ {z | Rel p z} := by
  obtain ⟨x, hpx, hx, hx'⟩ := prescribe p 0 0
  obtain ⟨y, hpy, hy, hy'⟩ := prescribe p 0 1
  refine ⟨x, y, ?_, ?_⟩
  · intro h
    have he : slot p 0 0 = slot p 0 1 := by rw [← hx, ← hy, h]
    have hs := congrArg wave he
    rw [wave_slot, wave_slot] at hs
    norm_num at hs
  · rintro _ ⟨a, b, ha, hb, hab, rfl⟩ i
    have h := coord_mix ha hb hab (fun j ↦ hx' j (Nat.zero_le j))
      (fun j ↦ hy' j (Nat.zero_le j)) i
    rw [h, abs_le]
    have he := congrArg (fun r ↦ r * coord i p) hab
    have h1 := abs_le.mp (hpx i)
    have h2 := abs_le.mp (hpy i)
    constructor <;> nlinarith [mul_le_mul_of_nonneg_left h1.1 ha,
      mul_le_mul_of_nonneg_left h1.2 ha, mul_le_mul_of_nonneg_left h2.1 hb,
      mul_le_mul_of_nonneg_left h2.2 hb]

end TopologyByExample.OpenProblems.Solutions.TbeOp1608
