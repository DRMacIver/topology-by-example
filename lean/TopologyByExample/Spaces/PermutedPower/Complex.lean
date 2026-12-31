/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Base
public import TopologyByExample.Theorems.FlatBundle.Powers
public import TopologyByExample.Spaces.TrianglePair.Homology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The CW structure and Euler characteristic of the permuted power bundle

The common label permutes the product cells of the fibre, preserving
the sum of their dimensions. Each base cell thus contributes a copy of
the fibre cell decomposition, shifted by its dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover
local notation "M" => PairedPlanes.Space

open CWComplexes CWOctagon Module

attribute [local instance] PairedPlanes.compact PairedPlanes.cw PairedPlanes.t2

theorem t2 : T2Space Space := FlatBundle.t2 PairedPlanes.covering

/-- The Euler characteristic of the base manifold. -/
def baseEuler : ℤ := 2 + (finrank ℚ (SingularHomology ℚ M 2) : ℤ)

theorem compact : CompactSpace Space := by
  obtain ⟨d, hd⟩ := exists_paved M
  exact FlatBundle.compact PairedPlanes.covering (hd.power 17)

/-- The alternating cell count is the product of the counts for the
eighteen copies of the base manifold. -/
theorem finite : CWComplexSpace Space ∧ HasEuler Space (baseEuler ^ 18) := by
  obtain ⟨d, hd⟩ := exists_paved M
  have h : HasEuler M baseEuler := PairedPlanes.euler
  have ha (g : Gamma) (x : Fibre) : powerLevel d (g • x) = powerLevel d x :=
    powerLevel_perm d (ρ g)⁻¹ x
  rw [show 18 = 17 + 1 from rfl, pow_succ']
  exact FlatBundle.finite PairedPlanes.covering (hd.power 17) ha h (powerEuler h 17)

theorem cw : CWComplexSpace Space := finite.1

theorem euler : HasEuler Space (baseEuler ^ 18) := finite.2

theorem large : 1 < baseEuler ^ 18 := by
  apply one_lt_pow₀
  · unfold baseEuler
    omega
  decide

theorem not_rational : ¬RationallyAcyclicSpace Space :=
  fun _ ↦ large.ne' (euler.unique HasEulerOver.of_acyclic)

theorem not_eulerZero : ¬EulerCharacteristicZeroSpace Space :=
  fun h ↦ (zero_lt_one.trans large).ne' ((HasEulerOver.zero_iff euler).mp h)

assert_standard_axioms compact
assert_standard_axioms finite

end TopologyByExample.TriangleGroups.PermutedPower
