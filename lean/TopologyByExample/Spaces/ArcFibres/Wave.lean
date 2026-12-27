/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Turns
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Algebra.Field.Periodic

/-!
# Small-window surjectivity and crookedness

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Real

/-- A periodic excursion over the whole unit interval. -/
def wave (p s : ℝ) : I :=
  ⟨(cos (2 * π * (s / p)) + 1) / 2, by
    obtain ⟨h, h'⟩ := cos_mem_Icc (2 * π * (s / p))
    exact ⟨by linarith, by linarith⟩⟩

theorem wave_continuous (p : ℝ) : Continuous (wave p) :=
  ((continuous_cos.comp (continuous_const.mul (continuous_id.div_const p))).add
    continuous_const |>.div_const _).subtype_mk _

theorem wave_periodic {p : ℝ} (hp : 0 < p) : Function.Periodic (wave p) p := by
  intro x
  apply Subtype.ext
  simp only [wave, add_div, div_self hp.ne', mul_add, mul_one, cos_add_two_pi]

theorem wave_surjective {p : ℝ} (hp : 0 < p) : Function.Surjective (wave p) := by
  have h₀ : wave p 0 = 1 := by
    apply Subtype.ext
    simp [wave]
  have h₁ : wave p (p / 2) = 0 := by
    apply Subtype.ext
    have he : 2 * π * (p / 2 / p) = π := by field_simp
    simp [wave, he]
  intro x
  obtain ⟨z, -, hz⟩ := intermediate_value_Icc' (half_pos hp).le
    (wave_continuous p).continuousOn (show x ∈ Icc _ _ by
      rw [h₁, h₀]
      exact ⟨unitInterval.nonneg x, unitInterval.le_one x⟩)
  exact ⟨z, hz⟩

/-- A crooked oscillation attaining every value within a prescribed distance of each
point of the unit interval. -/
theorem exists_oscillation {r : ℝ} (h : 0 < r) (hr : r ≤ 1) :
    ∃ v : C(I, I), Crooked r v ∧ ∀ a y : I, ∃ b : I, dist b a ≤ r / 2 ∧ v b = y := by
  obtain ⟨f, hf₀, hf₁, hf⟩ := exists_crooked h
  let p := r / 2
  have hp : 0 < p := half_pos h
  let g : C(I, I) := ⟨fun s ↦ wave p s.val, (wave_continuous p).comp continuous_subtypeVal⟩
  refine ⟨f.comp g, hf.comp g.continuous, fun a y ↦ ?_⟩
  obtain ⟨u, -, hu⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 from zero_le_one)
    f.continuous.continuousOn (show y ∈ Icc _ _ by
      rw [hf₀, hf₁]
      exact ⟨unitInterval.nonneg y, unitInterval.le_one y⟩)
  let l := max 0 (a.val - p)
  have h₁ : l ≤ a.val := max_le a.property.1 (sub_le_self _ hp.le)
  have h₂ : l + p ≤ 1 := by
    rw [← le_sub_iff_add_le]
    exact max_le (by unfold p; linarith) (by linarith [a.property.2])
  obtain ⟨x, hx⟩ := wave_surjective hp u
  obtain ⟨z, ⟨hz, hz'⟩, he⟩ := (wave_periodic hp).exists_mem_Ico hp x l
  let b : I := ⟨z, (le_max_left _ _).trans hz, hz'.le.trans h₂⟩
  refine ⟨b, ?_, ?_⟩
  · change |z - a.val| ≤ p
    exact abs_le.mpr ⟨by linarith [show a.val - p ≤ l from le_max_right _ _], by linarith⟩
  · change f (wave p z) = y
    rwa [← he, hx]

end TopologyByExample.ArcFibres
