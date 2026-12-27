/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveDimension
public import TopologyByExample.Theorems.ProjectivePseudo
public import TopologyByExample.Axioms.RothbergerTower

/-!
# The discrete σ-compact threshold and consequences of the tower number

Projective σ-compactness is equivalent to countability on a discrete
space. At the first uncountable cardinal the projective γ threshold
can be stated in terms of the tower number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

open CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The projective σ-compact property forces countability on a discrete space. -/
theorem ProjectivelySigmaCompact.countable_of_discrete [DiscreteTopology X]
    (h : ProjectivelySigmaCompact X) : Countable X :=
  (h.functionallyCountable_of_small h.hurewicz.menger.small_discrete).countable_of_discrete

/-- If the tower number is above ℵ₁, all spaces of size ℵ₁ are projectively γ. -/
theorem ProjectivelyGamma.of_aleph_one (ht : ¬ towerNumber = aleph 1)
    (h : #X = aleph 1) : ProjectivelyGamma X := by
  apply of_small
  have hp := aleph_one_le_pseudoIntersectionNumber.lt_of_ne fun he ↦
    ht (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp he.symm)
  rw [h]
  simpa using lift_lt.{0, u}.mpr hp

/-- When the tower number is ℵ₁, discrete projectively γ spaces are countable. -/
theorem ProjectivelyGamma.countable_of_discrete (ht : towerNumber = aleph 1)
    [DiscreteTopology X] (h : ProjectivelyGamma X) : Countable X := by
  have hs := discrete_iff.mp h
  rw [pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mpr ht, lift_aleph,
    Ordinal.lift_one] at hs
  exact mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp hs)

end TopologyByExample
