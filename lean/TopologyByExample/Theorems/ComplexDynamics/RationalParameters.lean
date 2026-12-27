/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczExamples
public import TopologyByExample.Theorems.UnicriticalOrbits
import TopologyByExample.Theorems.FiniteOrbits
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import Mathlib.Algebra.GCDMonoid.IntegrallyClosed
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.UniqueFactorizationDomain.Nat

/-!
# Rational parameters with finite critical orbit

For a finite critical orbit the parameter is integral. A rational
parameter is then an integer, and the real trace leaves only three
possibilities. Of these, only minus two is strictly preperiodic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set

namespace TopologyByExample

/-- An integer-valued rational is the only kind of rational
algebraic integer in any field of characteristic zero. -/
theorem exists_int_of_isIntegral_ratCast {K : Type*} [Field K] [CharZero K]
    {q : ℚ} (hq : IsIntegral ℤ (q : K)) : ∃ n : ℤ, (n : ℚ) = q := by
  have hi : IsIntegral ℤ q :=
    IsIntegral.tower_bot_of_field (B := K) (by simpa using hq)
  obtain ⟨n, hn⟩ := (isIntegrallyClosed_iff ℚ).mp (inferInstance : IsIntegrallyClosed ℤ) hi
  exact ⟨n, by simpa using hn⟩

/-- Postcritically finite quadratic parameters are algebraic integers. -/
theorem isIntegral_of_finite_quadraticPostcriticalSet {c : ℂ}
    (hc : (quadraticPostcriticalSet c).Finite) : IsIntegral ℤ c := by
  have hf := finite_range_iterate_iff.mpr (finite_quadraticPostcriticalSet_iff.mp hc)
  exact (isIntegral_iff_of_finite_unicritical_orbit (c := c) (z := 0) one_lt_two hf).mpr
    isIntegral_zero

/-- The complete list of rational quadratic parameters with finite
critical orbit. -/
theorem finite_quadraticPostcriticalSet_rat_iff {q : ℚ} :
    (quadraticPostcriticalSet q).Finite ↔ q = -2 ∨ q = -1 ∨ q = 0 := by
  constructor
  · intro h
    obtain ⟨n, rfl⟩ := exists_int_of_isIntegral_ratCast
      (isIntegral_of_finite_quadraticPostcriticalSet h)
    have hm := mem_mandelbrotSet_of_finite_postcriticalSet h
    have hb := ofReal_mem_mandelbrotSet_iff (c := n) |>.mp (by simpa using hm)
    have hl : -2 ≤ n := by exact_mod_cast hb.1
    have hu : n < 1 := by exact_mod_cast (show (n : ℝ) < 1 by linarith [hb.2])
    have he : n = -2 ∨ n = -1 ∨ n = 0 := by lia
    exact_mod_cast he
  · rintro (rfl | rfl | rfl)
    · simpa using neg_two_mem_quadraticMisiurewiczSet.1
    · rw [finite_quadraticPostcriticalSet_iff, not_injective_iterate_iff]
      refine ⟨0, 2, two_pos, ?_⟩
      change quadraticMap _ (quadraticMap _ 0) = 0
      norm_num [quadraticMap, MLC.f]
    · rw [finite_quadraticPostcriticalSet_iff, not_injective_iterate_iff]
      refine ⟨0, 1, one_pos, ?_⟩
      change quadraticMap _ 0 = 0
      simp [quadraticMap, MLC.f]

/-- The only rational Misiurewicz parameter is the left endpoint
of the real trace. -/
theorem ratCast_mem_quadraticMisiurewiczSet_iff {q : ℚ} :
    (q : ℂ) ∈ quadraticMisiurewiczSet ↔ q = -2 := by
  constructor
  · intro h
    rcases finite_quadraticPostcriticalSet_rat_iff.mp h.1 with he | rfl | rfl
    · exact he
    · apply False.elim
      apply h.2
      exact ⟨1, by norm_num [quadraticMap, MLC.f]⟩
    · exact False.elim (h.2 ⟨0, by simp⟩)
  · rintro rfl
    simpa using neg_two_mem_quadraticMisiurewiczSet

end TopologyByExample
