/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.Bounds
public import TopologyByExample.Theorems.AlphaProductsPowers
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.Transversal.Profile.Count

/-!
# The three remaining joint profiles

Any example of α₂ without α₁ gives the second gap on taking a
countable power. This puts one further constraint on the spectrum
of profiles in a fixed model of set theory.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.Profile

/-- The first gap forces both dichotomies. -/
def gapOne : Bits := (false, true, true, true, true, true, true)

/-- The second gap forces the partial dichotomy alone. -/
def gapTwo : Bits := (false, false, true, true, true, false, true)

/-- The choice of the full dichotomy in the fourth gap. -/
def fourthFull : Bits := (false, false, false, false, true, true, false)

/-- Attainability at a point. -/
def Occurs (s : Bits) : Prop := Possible (alpha s) (full s) (partialDichotomy s)

/-- Local and global realisability agree in ZFC. -/
theorem occurs_iff_space (s : Bits) :
    Occurs s ↔ ∃ (X : Type) (_ : TopologicalSpace X), (∀ k, Space k X ↔ alpha s k) ∧
      (FullTransversalDichotomy X ↔ full s) ∧
      (PartialTransversalDichotomy X ↔ partialDichotomy s) := by
  constructor
  · intro h
    obtain ⟨t, -, -, -, he⟩ := Possible.almostDiscrete h
    exact ⟨ℕ, t, he⟩
  rintro ⟨X, t, he, hf, hp⟩
  obtain ⟨Y, v, y, he', hf', hp'⟩ := global_point X
  exact ⟨Y, v, y, fun k ↦ (he' k).trans (he k), hf'.trans hf, hp'.trans hp⟩

/-- Exact existence condition for the first gap. -/
theorem gapOne_iff :
    Occurs gapOne ↔ ∃ (X : Type) (_ : TopologicalSpace X), Space .half X ∧ ¬Space .one X := by
  rw [occurs_iff_space]
  constructor
  · rintro ⟨X, t, he, -, -⟩
    exact ⟨X, t, (he .half).mpr rfl, fun h ↦ Bool.false_ne_true ((he .one).mp h)⟩
  rintro ⟨X, t, hh, hn⟩
  have ht := two_three (half_two hh)
  refine ⟨X, t, ?_, iff_of_true (space_half_iff_two_full.mp hh).2 rfl,
    iff_of_true (space_three_iff_four_partial.mp ht).2 rfl⟩
  intro k
  cases k
  · exact iff_of_false hn Bool.false_ne_true
  · exact iff_of_true hh rfl
  · exact iff_of_true (half_two hh) rfl
  · exact iff_of_true ht rfl
  · exact iff_of_true (three_four ht) rfl

/-- To realise the second gap it suffices that α₂ fail to imply α₁.
The countable power eliminates α₁.₅ while retaining α₂. -/
theorem gapTwo_iff :
    Occurs gapTwo ↔ ∃ (X : Type) (_ : TopologicalSpace X), Space .two X ∧ ¬Space .one X := by
  rw [occurs_iff_space]
  constructor
  · rintro ⟨X, t, he, -, -⟩
    exact ⟨X, t, (he .two).mpr rfl, fun h ↦ Bool.false_ne_true ((he .one).mp h)⟩
  rintro ⟨X, t, h, hn⟩
  have ht : Space .two (ℕ → X) := two_power_nat_iff.mpr h
  have hh : ¬ Space .half (ℕ → X) := mt half_power_nat_iff.mp hn
  have hf : ¬ FullTransversalDichotomy (ℕ → X) :=
    fun h ↦ hh (space_half_iff_two_full.mpr ⟨ht, h⟩)
  refine ⟨ℕ → X, inferInstance, ?_, iff_of_false hf Bool.false_ne_true,
    iff_of_true (space_three_iff_four_partial.mp (two_three ht)).2 rfl⟩
  intro k
  cases k
  · exact iff_of_false (mt one_half hh) Bool.false_ne_true
  · exact iff_of_false hh Bool.false_ne_true
  · exact iff_of_true ht rfl
  · exact iff_of_true (two_three ht) rfl
  · exact iff_of_true (three_four (two_three ht)) rfl

/-- The first gap cannot be the only one of the three additional profiles. -/
theorem gapTwo_of_gapOne (h : Occurs gapOne) : Occurs gapTwo := by
  obtain ⟨X, t, hh, hn⟩ := gapOne_iff.mp h
  exact gapTwo_iff.mpr ⟨X, t, half_two hh, hn⟩

/-- The remaining choice at the fourth gap. -/
theorem fourthFull_iff : Occurs fourthFull ↔
    ∃ (X : Type) (_ : TopologicalSpace X),
      Space .four X ∧ FullTransversalDichotomy X ∧ ¬ Space .three X := by
  rw [occurs_iff_space]
  constructor
  · rintro ⟨X, t, he, hf, -⟩
    exact ⟨X, t, (he .four).mpr rfl, hf.mpr rfl,
      fun h ↦ Bool.false_ne_true ((he .three).mp h)⟩
  rintro ⟨X, t, h, hf, hn⟩
  have hp : ¬ PartialTransversalDichotomy X :=
    fun p ↦ hn (space_three_iff_four_partial.mpr ⟨h, p⟩)
  refine ⟨X, t, ?_, iff_of_true hf rfl, iff_of_false hp Bool.false_ne_true⟩
  intro k
  cases k
  · exact iff_of_false (mt (fun h ↦ two_three (half_two (one_half h))) hn) Bool.false_ne_true
  · exact iff_of_false (mt (fun h ↦ two_three (half_two h)) hn) Bool.false_ne_true
  · exact iff_of_false (mt two_three hn) Bool.false_ne_true
  · exact iff_of_false hn Bool.false_ne_true
  · exact iff_of_true h rfl

end TopologyByExample.Alpha.Transversal.Profile
