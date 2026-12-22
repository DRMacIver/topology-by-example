/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThreeDimension
public import TopologyByExample.Theorems.ThreeMotion
public import TopologyByExample.Theorems.ThreePaths
public import TopologyByExample.Theorems.PairBumps
public import TopologyByExample.Theorems.PairHeight
import Mathlib.Topology.Metrizable.Urysohn

/-!
# A three-point extension of the space of unordered pairs

Adding three singleton path components gives a compact space of covering
dimension at most three while retaining the torsion in the fundamental group
of the original component. Compactly supported motions of the unordered
pairs extend to the new space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.ThreePointPairs

/-- A continuous height on unordered pairs with compact sublevel sets. -/
def height := HilbertPairs.exists_height.choose

/-- The three-point extension using this height. -/
abbrev Space := ThreeTips.Space height

attribute [local instance] HilbertPairs.hausdorff HilbertPairs.locallyCompact
  HilbertPairs.secondCountable HilbertPairs.aspherical

theorem nonempty : Nonempty Space := ⟨ThreeTips.tip height none⟩

theorem t1 : T1Space Space := inferInstance

theorem compact : CompactSpace Space :=
  ThreeTips.compact height HilbertPairs.exists_height.choose_spec.2

theorem dimension : FiniteDimensionalSpace Space := ThreeTips.dimension height

theorem orbits : FinitelyManyOrbitsSpace Space :=
  ThreeTips.orbits height HilbertPairs.exists_height.choose_spec.1 HilbertPairs.compact_motion

theorem aspherical : AsphericalSpace Space :=
  ThreeTips.aspherical height HilbertPairs.exists_height.choose_spec.1

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ HilbertPairs.not_torsionFreeFundamentalGroup
    (ThreeTips.torsionFree height HilbertPairs.exists_height.choose_spec.1)

end TopologyByExample.ThreePointPairs
