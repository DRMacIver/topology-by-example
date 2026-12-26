/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubePush

/-!
# Sliding one coordinate of the Hilbert cube

A piecewise linear homeomorphism of the interval `[-1, 1]` fixes the end points and takes a given
interior point `a` to another one `a'`. It moves no point by more than `|a' - a|`, and it depends
continuously on `a` and `a'`. If `a` and `a'` are functions of the other coordinates, we get a
homeomorphism of the Hilbert cube.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

private noncomputable def slide (a a' t : ℝ) : ℝ :=
  -1 + (min t a + 1) * ((a' + 1) / (a + 1)) + (max t a - a) * ((1 - a') / (1 - a))

private theorem slide_of_le {a a' t : ℝ} (h : t ≤ a) :
    slide a a' t = -1 + (t + 1) * ((a' + 1) / (a + 1)) := by
  rw [slide, min_eq_left h, max_eq_right h]
  ring

private theorem slide_of_ge {a a' t : ℝ} (ha : |a| < 1) (h : a ≤ t) :
    slide a a' t = 1 - (1 - t) * ((1 - a') / (1 - a)) := by
  have ha := abs_lt.1 ha
  have h1 : a + 1 ≠ 0 := by linarith
  have h2 : 1 - a ≠ 0 := by linarith
  rw [slide, min_eq_right h, max_eq_left h]
  field_simp
  ring

private theorem slide_self {a a' : ℝ} (ha : |a| < 1) : slide a a' a = a' := by
  have ha := abs_lt.1 ha
  have h1 : a + 1 ≠ 0 := by linarith
  rw [slide_of_le le_rfl]
  field_simp
  ring

private theorem slide_low {a a' t : ℝ} (ha : |a| < 1) (ha' : |a'| < 1) (ht : -1 ≤ t)
    (h : t ≤ a) : -1 ≤ slide a a' t ∧ slide a a' t ≤ a' := by
  have ha := abs_lt.1 ha
  have ha' := abs_lt.1 ha'
  have h1 : 0 < a + 1 := by linarith
  rw [slide_of_le h, ← mul_div_assoc]
  constructor
  · have : 0 ≤ (t + 1) * (a' + 1) / (a + 1) :=
      div_nonneg (mul_nonneg (by linarith) (by linarith)) h1.le
    linarith
  · have : (t + 1) * (a' + 1) / (a + 1) ≤ a' + 1 := by
      rw [div_le_iff₀ h1, mul_comm]
      exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    linarith

private theorem slide_high {a a' t : ℝ} (ha : |a| < 1) (ha' : |a'| < 1) (ht : t ≤ 1)
    (h : a ≤ t) : a' ≤ slide a a' t ∧ slide a a' t ≤ 1 := by
  rw [slide_of_ge ha h, ← mul_div_assoc]
  have ha := abs_lt.1 ha
  have ha' := abs_lt.1 ha'
  have h1 : 0 < 1 - a := by linarith
  constructor
  · have : (1 - t) * (1 - a') / (1 - a) ≤ 1 - a' := by
      rw [div_le_iff₀ h1, mul_comm]
      exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    linarith
  · have : 0 ≤ (1 - t) * (1 - a') / (1 - a) :=
      div_nonneg (mul_nonneg (by linarith) (by linarith)) h1.le
    linarith

private theorem slide_mem {a a' : ℝ} (ha : |a| < 1) (ha' : |a'| < 1) (t : Seg) :
    slide a a' t ∈ Icc (-1 : ℝ) 1 := by
  have h2 := abs_lt.1 ha'
  rcases le_total (t : ℝ) a with h | h
  · have := slide_low ha ha' t.property.1 h
    exact ⟨this.1, by linarith⟩
  · have := slide_high ha ha' t.property.2 h
    exact ⟨by linarith, this.2⟩

private theorem slide_slide {a a' : ℝ} (ha : |a| < 1) (ha' : |a'| < 1) (t : Seg) :
    slide a' a (slide a a' t) = t := by
  have h1 := abs_lt.1 ha
  have h2 := abs_lt.1 ha'
  have h3 : a + 1 ≠ 0 := by linarith
  have h4 : 1 - a ≠ 0 := by linarith
  have h5 : a' + 1 ≠ 0 := by linarith
  have h6 : 1 - a' ≠ 0 := by linarith
  rcases le_total (t : ℝ) a with h | h
  · rw [slide_of_le (slide_low ha ha' t.property.1 h).2, slide_of_le h]
    field_simp
    ring
  · rw [slide_of_ge ha' (slide_high ha ha' t.property.2 h).1, slide_of_ge ha h]
    field_simp
    ring

private theorem abs_slide_sub_le {a a' : ℝ} (ha : |a| < 1) (t : Seg) :
    |slide a a' t - t| ≤ |a' - a| := by
  have h1 := abs_lt.1 ha
  have h3 : 0 < a + 1 := by linarith
  have h4 : 0 < 1 - a := by linarith
  have ht := t.property
  rcases le_total (t : ℝ) a with h | h
  · have h5 : slide a a' t - t = (t + 1) / (a + 1) * (a' - a) := by
      rw [slide_of_le h]
      field_simp
      ring
    rw [h5, abs_mul, abs_of_nonneg (div_nonneg (by linarith [ht.1]) h3.le)]
    exact mul_le_of_le_one_left (abs_nonneg _) ((div_le_one h3).2 (by linarith))
  · have h5 : slide a a' t - t = (1 - t) / (1 - a) * (a' - a) := by
      rw [slide_of_ge ha h]
      field_simp
      ring
    rw [h5, abs_mul, abs_of_nonneg (div_nonneg (by linarith [ht.2]) h4.le)]
    exact mul_le_of_le_one_left (abs_nonneg _) ((div_le_one h4).2 (by linarith))

private theorem continuous_slide {j : ℕ} {α α' : Cube → ℝ} (hα : Continuous α)
    (hα' : Continuous α') (h1 : ∀ x, |α x| < 1) (h1' : ∀ x, |α' x| < 1) :
    Continuous fun x : Cube ↦
      (update x j ⟨slide (α x) (α' x) (x j), slide_mem (h1 x) (h1' x) _⟩ : Cube) := by
  refine continuous_id.update j (Continuous.subtype_mk ?_ _)
  have h2 : Continuous fun x : Cube ↦ (x j : ℝ) := continuous_subtypeVal.comp (continuous_apply j)
  have h3 (x) : α x + 1 ≠ 0 := by linarith [(abs_lt.1 (h1 x)).1]
  have h4 (x) : 1 - α x ≠ 0 := by linarith [(abs_lt.1 (h1 x)).2]
  exact (continuous_const.add (((h2.min hα).add continuous_const).mul
    ((hα'.add continuous_const).div (hα.add continuous_const) h3))).add
    (((h2.max hα).sub hα).mul ((continuous_const.sub hα').div (continuous_const.sub hα) h4))

/-- One coordinate can be moved, by an amount which depends on the other coordinates. -/
theorem exists_slide {j : ℕ} {α α' : Cube → ℝ} (hα : Continuous α) (hα' : Continuous α')
    (h1 : ∀ x, |α x| < 1) (h1' : ∀ x, |α' x| < 1) (h2 : ∀ x s, α (update x j s) = α x)
    (h2' : ∀ x s, α' (update x j s) = α' x) {δ : ℝ} (hδ : ∀ x, |α' x - α x| ≤ δ) :
    ∃ m : Cube ≃ₜ Cube, (∀ x, ∀ i ≠ j, m x i = x i) ∧ (∀ x, |(m x j : ℝ) - x j| ≤ δ) ∧
      ∀ x, (x j : ℝ) = α x → (m x j : ℝ) = α' x := by
  refine ⟨{
    toFun := fun x ↦ update x j ⟨slide (α x) (α' x) (x j), slide_mem (h1 x) (h1' x) _⟩
    invFun := fun x ↦ update x j ⟨slide (α' x) (α x) (x j), slide_mem (h1' x) (h1 x) _⟩
    left_inv := fun x ↦ ?_
    right_inv := fun x ↦ ?_
    continuous_toFun := continuous_slide hα hα' h1 h1'
    continuous_invFun := continuous_slide hα' hα h1' h1 }, fun x i hi ↦ update_of_ne hi _ _,
    fun x ↦ ?_, fun x hx ↦ ?_⟩
  · simp only [h2, h2', update_self, update_idem]
    rw [update_eq_iff]
    exact ⟨Subtype.ext (slide_slide (h1 x) (h1' x) _), fun _ _ ↦ rfl⟩
  · simp only [h2, h2', update_self, update_idem]
    rw [update_eq_iff]
    exact ⟨Subtype.ext (slide_slide (h1' x) (h1 x) _), fun _ _ ↦ rfl⟩
  · change |((update x j _ : Cube) j : ℝ) - x j| ≤ δ
    rw [update_self]
    exact (abs_slide_sub_le (h1 x) _).trans (hδ x)
  · change ((update x j _ : Cube) j : ℝ) = α' x
    rw [update_self]
    change slide (α x) (α' x) (x j) = α' x
    rw [hx]
    exact slide_self (h1 x)

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
