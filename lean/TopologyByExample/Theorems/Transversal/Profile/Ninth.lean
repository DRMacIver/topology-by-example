/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.Number
public import TopologyByExample.Theorems.Transversal.Coded.Model

/-!
# The nine ZFC profiles and the exact size of the joint spectrum

After the construction of an escaping family, only the two gaps
at the top can change the spectrum. Either gap gives the second
gap on taking countable powers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha.Transversal.Profile

/-- The choice of the full dichotomy in the fourth gap is free in ZFC. -/
theorem fourthFull_zfc : Occurs fourthFull := by
  obtain ⟨t, -, -, -, -, h₄, hn, -, -, hf, -⟩ := Coded.exists_space
  exact fourthFull_iff.mpr ⟨ℕ, t, h₄, hf, hn⟩

/-- Equality of assignments is decidable, found in steps to keep the search short. -/
local instance : DecidableEq Bits := by
  letI : DecidableEq (Bool × Bool × Bool) := inferInstance
  letI : DecidableEq (Bool × Bool × Bool × Bool × Bool) := inferInstance
  exact inferInstanceAs (DecidableEq (Bool × Bool × Bool × Bool × Bool × Bool × Bool))

/-- The lower bound needs no extra hypothesis. -/
theorem nine_zfc : nine.card = 9 ∧ ∀ s ∈ nine, Occurs s := by
  refine ⟨card_nine, ?_⟩
  rw [nine_eq]
  intro s hs
  rcases Finset.mem_insert.mp hs with rfl | h
  · exact fourthFull_zfc
  exact mem_unconditional h

open Classical in
/-- Only the first two gaps contribute variable terms. -/
theorem exact_count :
    spectrum.card = 9 + (if Occurs gapOne then 1 else 0) +
      (if Occurs gapTwo then 1 else 0) := by
  rw [card_spectrum, ite_eq_left fourthFull_zfc]
  omega

/-- The two Laver principles determine the whole set of profiles. -/
theorem nine_laver (hp : LaverPrinciples) : spectrum = nine ∧ spectrum.card = 9 := by
  have he := spectrum_of_laver hp fourthFull_zfc
  exact ⟨he, he.symm ▸ card_nine⟩

theorem sharp_bounds :
    9 ≤ spectrum.card ∧ spectrum.card ≤ 11 ∧ (LaverPrinciples → spectrum.card = 9) := by
  refine ⟨?_, ?_, fun h ↦ (nine_laver h).2⟩ <;> rw [exact_count] <;> split_ifs <;> decide

theorem no_gapOne_iff : ¬ Occurs gapOne ↔
    ∀ (X : Type) [TopologicalSpace X], Space .half X → Space .one X := by
  rw [gapOne_iff]
  simp only [not_exists, not_and, not_not]

theorem no_gapTwo_iff : ¬ Occurs gapTwo ↔
    ∀ (X : Type) [TopologicalSpace X], Space .two X → Space .one X := by
  rw [gapTwo_iff]
  simp only [not_exists, not_and, not_not]

theorem nine_iff : spectrum.card = 9 ↔
    ∀ (X : Type) [TopologicalSpace X], Space .two X → Space .one X := by
  rw [← no_gapTwo_iff, exact_count]
  by_cases h₂ : Occurs gapTwo
  · simp [h₂]
    omega
  simp [h₂, mt gapTwo_of_gapOne h₂]

/-- A spectrum with ten elements is exactly the separation of two
universal implications. -/
theorem ten_iff : spectrum.card = 10 ↔
    (∀ (X : Type) [TopologicalSpace X], Space .half X → Space .one X) ∧
    ¬(∀ (X : Type) [TopologicalSpace X], Space .two X → Space .one X) := by
  rw [← no_gapOne_iff, ← no_gapTwo_iff, exact_count]
  by_cases h₁ : Occurs gapOne
  · simp [h₁, gapTwo_of_gapOne h₁]
  by_cases h₂ : Occurs gapTwo <;> simp [h₁, h₂]

theorem eleven_iff : spectrum.card = 11 ↔
    ¬(∀ (X : Type) [TopologicalSpace X], Space .half X → Space .one X) := by
  rw [← no_gapOne_iff, exact_count]
  by_cases h₁ : Occurs gapOne
  · simp [h₁, gapTwo_of_gapOne h₁]
  by_cases h₂ : Occurs gapTwo <;> simp [h₁, h₂]

end TopologyByExample.Alpha.Transversal.Profile
