/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsAxesNegative

/-!
# Separating finite powers from the countable power at α₄

When the pseudo-intersection number is maximal, the finite powers of
one countable almost discrete space are all strongly Fréchet–Urysohn.
Its countable power still has countable strong fan tightness while
failing both sequentiality and α₄.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Alpha.Axes

open CardinalCharacteristics

/-- The separation of finite powers from the countable power. -/
theorem realize (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ T1Space X ∧ AlmostDiscreteSpace X ∧
      StronglyFrechetUrysohn X ∧ ¬Space .three X ∧
      (∀ m : ℕ, StronglyFrechetUrysohn (Fin m → X)) ∧
      FanTightness .one (ℕ → X) ∧ ¬Space .four (ℕ → X) ∧ ¬SequentialSpace (ℕ → X) := by
  obtain ⟨I, P, H⟩ := exists_complete h
  exact ⟨Point P, inferInstance, inferInstance, inferInstance, almostDiscrete P, strong H,
    not_three H, finite_power H, power H, not_four_power H, not_sequential_power H⟩

variable (h : towerNumber = 𝔠)

/-- A family of supports under the tower-number assumption. -/
def family :=
  (exists_complete (pseudoIntersectionNumber_eq_continuum_of_t_eq_c h)).choose_spec.choose

/-- The chosen supports meet all the conditions of the construction. -/
theorem complete_family : Complete (family h) :=
  (exists_complete (pseudoIntersectionNumber_eq_continuum_of_t_eq_c h)).choose_spec.choose_spec

/-- The space used for the example. -/
abbrev Example := Point (family h)

end TopologyByExample.Alpha.Axes
