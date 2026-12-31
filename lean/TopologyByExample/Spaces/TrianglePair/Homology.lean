/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Manifold
public import TopologyByExample.Spaces.TrianglePair.Complex
public import TopologyByExample.Theorems.TriangleGroups.Integral

/-!
# Integral homology of the triangle fibre product four-manifold

The free action with finitely many chamber orbits and perfect deck group
identifies the integral homology by the chamber resolution. In particular
the Euler characteristic is positive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PairedPlanes

open Letters CWComplexes Module

attribute [local instance] pathConnected compact cw aspherical

/-- The deck group is infinite and perfect, and the same group gives
the fundamental group at each point. -/
theorem deckGroup : Infinite Gamma ∧ Group.IsPerfect Gamma ∧
    ∀ x : Space, Nonempty (Gamma ≃* FundamentalGroup Space x) :=
  ⟨gamma_infinite, gamma_perfect, fun x ↦ ⟨fundamentalGroup x⟩⟩

/-- Integral homology is torsion-free, with the positive-degree groups
concentrated in degrees two and four and the fourth group infinite cyclic. -/
theorem homology : Dual.Homology Space := by
  obtain ⟨x⟩ := nonempty
  exact integral_homology Signature.first.infinite Signature.second.infinite x
    (fundamentalGroup x)

theorem trivial_first : TrivialFirstHomologySpace Space := homology.first

theorem torsionFree : TorsionFreeHomologySpace Space := homology.torsionFree

theorem not_rational : ¬RationallyAcyclicSpace Space := homology.not_rational

theorem euler : HasEuler Space (2 + (finrank ℚ (SingularHomology ℚ Space 2) : ℤ)) :=
  homology.euler

theorem not_eulerZero : ¬EulerCharacteristicZeroSpace Space := homology.not_eulerZero

assert_standard_axioms manifold
assert_standard_axioms homogeneous
assert_standard_axioms compact
assert_standard_axioms cw
assert_standard_axioms aspherical
assert_standard_axioms deckGroup
assert_standard_axioms homology
assert_standard_axioms euler

end TopologyByExample.TriangleGroups.PairedPlanes
