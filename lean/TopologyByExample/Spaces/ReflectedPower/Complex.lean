/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Bundle
public import TopologyByExample.Spaces.ReflectedPower.Homology
public import TopologyByExample.Spaces.PermutedPower.Complex
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Euler characteristic of the reflected-base bundle

Permuting product cells preserves their dimensions. The alternating
cell count therefore multiplies across the bundle, and each of the
eighteen manifolds contributes at least two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open CWComplexes CWOctagon Module
open PermutedPower (Fibre)

local notation "M" => PairedPlanes.Space

attribute [local instance] base_t2 PairedPlanes.compact PairedPlanes.cw PairedPlanes.t2

theorem t2 : T2Space Space := FlatBundle.t2 base_cover

/-- Euler characteristic of the reflected base. -/
def baseEuler : ℤ := 2 + (finrank ℚ (SingularHomology ℚ Base 2) : ℤ)

/-- Product of the Euler characteristics of the base and the fibre. -/
def totalEuler : ℤ := baseEuler * PermutedPower.baseEuler ^ 17

theorem compact : CompactSpace Space := by
  obtain ⟨hc, hw⟩ := base_finite
  obtain ⟨d, hd⟩ := exists_paved M
  exact FlatBundle.compact base_cover (hd.power 17)

theorem finite : CWComplexSpace Space ∧ HasEuler Space totalEuler := by
  obtain ⟨hc, hw⟩ := base_finite
  obtain ⟨d, hd⟩ := exists_paved M
  have ha (g : Deck) (x : Fibre) : powerLevel d (g • x) = powerLevel d x :=
    powerLevel_perm d (ρ g)⁻¹ x
  exact FlatBundle.finite base_cover (hd.power 17) ha base_euler
    (powerEuler PairedPlanes.euler 17)

theorem cw : CWComplexSpace Space := finite.1

theorem euler : HasEuler Space totalEuler := finite.2

theorem large : 1 < totalEuler := by
  have hb : 1 < baseEuler := by unfold baseEuler; omega
  have hf : 1 < PermutedPower.baseEuler := by unfold PermutedPower.baseEuler; omega
  exact one_lt_mul_of_lt_of_le hb (one_le_pow₀ hf.le)

theorem not_rational : ¬RationallyAcyclicSpace Space :=
  fun _ ↦ large.ne' (euler.unique HasEulerOver.of_acyclic)

theorem not_eulerZero : ¬EulerCharacteristicZeroSpace Space :=
  fun h ↦ (zero_lt_one.trans large).ne' ((HasEulerOver.zero_iff euler).mp h)

assert_standard_axioms compact
assert_standard_axioms finite
assert_standard_axioms large

end TopologyByExample.TriangleGroups.Reflected
