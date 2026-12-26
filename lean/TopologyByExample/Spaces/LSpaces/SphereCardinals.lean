/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LSpaces.SphereSubsets
public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Cardinals.StandardCompact
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.LindelofCharacterBound

/-!
# Cardinal invariants of the resolved sphere

Under CH uncountability, failure of second countability and separability
give the exact three uncountable cardinal invariants below.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FilippovSphere

open Cardinal Cardinals TopologicalSpace

variable (h : continuum.{0} = aleph 1)

/-- Every point has a countable local base. -/
theorem firstCountableTopology : FirstCountableTopology (Space h) := by
  have := perfectlyNormalSpace h
  exact firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- The sphere has the cardinality of the continuum. -/
theorem cardinality : #(Space h) = 𝔠 := by
  have := firstCountableTopology h
  have := t2Space h
  refine le_antisymm CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof ?_
  exact h.le.trans (aleph_one_le_iff.mpr (aleph0_lt_mk_iff.mpr (uncountable h)))

/-- The sphere is separable. -/
theorem density_eq : density (Space h) = ℵ₀ := by
  have := hereditarilySeparableSpace h
  exact density_eq_aleph0_iff.mpr CompactHausdorff.hereditarilySeparable_separable

/-- The resolved sphere has weight the continuum. -/
theorem weight_eq : weight (Space h) = 𝔠 := by
  have := t2Space h
  refine le_antisymm ?_ (h.le.trans (aleph_one_le_iff.mpr ?_))
  · simpa only [density_eq h, two_power_aleph0] using weight_le_two_pow_density (Space h)
  · exact (aleph0_le_weight _).lt_of_ne (fun e ↦ not_secondCountableTopology h
      (weight_eq_aleph0_iff.mp e.symm))

/-- Its network weight is also the continuum by compactness. -/
theorem networkWeight_eq : networkWeight (Space h) = 𝔠 := by
  have := t2Space h
  exact (Standard.weight_eq_networkWeight_of_compact _).symm.trans (weight_eq h)

end TopologyByExample.FilippovSphere
