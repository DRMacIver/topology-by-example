/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalTree

/-!
# Cardinality obstructions for countably compact normal F-spaces

The power of aleph one rules out cardinality aleph one outright. Under either
of two cardinal arithmetic assumptions we obtain stronger exclusions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremalTree

open Cardinal CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] [NormalSpace X]
  [CountablyCompactSpace X] [FSpace X]

/-- No normal countably compact Hausdorff F-space has cardinality aleph one. -/
theorem ne_aleph_one : #X ≠ ℵ₁ := by
  intro h
  have : Infinite X := aleph0_le_mk_iff.mp ((aleph0_le_aleph 1).trans_eq h.symm)
  exact (cantor _).not_ge ((power_aleph_one_le (X := X)).trans_eq h)

/-- If the power of aleph one exceeds the continuum, spaces of size at most the
continuum are finite. -/
theorem finite_of_power_ne (h : (2 : Cardinal.{0}) ^ aleph 1 ≠ continuum)
    (hc : #X ≤ 𝔠) : Finite X := by
  by_contra hi
  have : Infinite X := not_finite_iff_infinite.mp hi
  have hlt : continuum.{0} < 2 ^ aleph 1 := by
    refine lt_of_le_of_ne ?_ h.symm
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero (aleph0_le_aleph 1)
  have hlt' := lift_lt.mpr hlt
  rw [lift_continuum, lift_power, lift_aleph, lift_ofNat, Ordinal.lift_one] at hlt'
  exact hlt'.not_ge (power_aleph_one_le.trans hc)

/-- Under equality of the pseudointersection number and continuum the lower bound
agrees with the bound for compact Hausdorff F-spaces. -/
theorem finite_of_p_eq (h : pseudoIntersectionNumber = continuum)
    (hc : #X < 2 ^ 𝔠) : Finite X := by
  by_contra hi
  have : Infinite X := not_finite_iff_infinite.mp hi
  have hb := power_p_le (X := X)
  rw [h, lift_power, lift_ofNat, lift_continuum] at hb
  exact hc.not_ge hb

end TopologyByExample.ExtremalTree
