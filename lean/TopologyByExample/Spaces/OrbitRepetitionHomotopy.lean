/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionProjections
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Coordinate homotopies with different speeds

Finish the homotopy in coordinate n by time 1/(n+1). Every positive-time
tuple then agrees with the target off a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open scoped unitInterval
open ContinuousMap

/-- A clock that reaches the end at time 1/(n+1). -/
def clock (n : ℕ) (t : I) : I :=
  ⟨min 1 ((n + 1 : ℝ) * t.val), le_min zero_le_one
    (mul_nonneg (by positivity) t.property.1), min_le_left _ _⟩

theorem continuous_clock (n : ℕ) : Continuous (clock n) :=
  (continuous_const.min (continuous_const.mul continuous_subtypeVal)).subtype_mk _

theorem clock_zero (n : ℕ) : clock n 0 = 0 := Subtype.ext (by simp [clock])

theorem clock_one (n : ℕ) : clock n 1 = 1 := Subtype.ext (by simp [clock])

/-- At every positive time, all but finitely many clocks have finished. -/
theorem clock_done {t : I} (h : t ≠ 0) : ∃ N, ∀ n ≥ N, clock n t = 1 := by
  have ht : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 fun he ↦ h (Subtype.ext he.symm)
  obtain ⟨N, hn⟩ := exists_nat_gt (1 / (t : ℝ))
  refine ⟨N, fun n hN ↦ Subtype.ext (min_eq_left ?_)⟩
  apply (div_le_iff₀ ht).mp
  exact hn.le.trans ((Nat.cast_le.mpr hN).trans (le_add_of_nonneg_right zero_le_one))

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two maps are homotopic exactly when their coordinate maps are homotopic. -/
theorem homotopic_iff (f g : C(Y, Space X)) :
    Homotopic f g ↔ ∀ i, Homotopic
      ((⟨project i, continuous_project i⟩ : C(Space X, X)).comp f)
      ((⟨project i, continuous_project i⟩ : C(Space X, X)).comp g) := by
  constructor
  · exact fun h i ↦ (Homotopic.refl _).comp h
  intro h
  let H (i : ℕ) := (h i).some
  let u (p : I × Y) (i : ℕ) := H i (clock i p.1, p.2)
  have hu : Continuous u := continuous_pi fun i ↦ (H i).continuous.comp
    (((continuous_clock i).comp continuous_fst).prodMk continuous_snd)
  have h₀ (y : Y) : u (0, y) = (f y).val := by
    funext i
    simp only [u, clock_zero, Homotopy.apply_zero]
    rfl
  have h₁ (y : Y) : u (1, y) = (g y).val := by
    funext i
    simp only [u, clock_one, Homotopy.apply_one]
    rfl
  have hr (p : I × Y) : Repeats (u p) := by
    obtain ⟨t, y⟩ := p
    by_cases ht : t = 0
    · subst t
      rw [h₀]
      exact (f y).property
    obtain ⟨N, hn⟩ := clock_done ht
    apply (g y).property.modify (finite_Iio N)
    intro i hi
    simp only [u, hn i (not_lt.mp hi), Homotopy.apply_one]
    rfl
  exact ⟨⟨⟨fun p ↦ ⟨u p, hr p⟩, hu.subtype_mk hr⟩, fun y ↦ Subtype.ext (h₀ y),
    fun y ↦ Subtype.ext (h₁ y)⟩⟩

end TopologyByExample.OrbitRepetition
