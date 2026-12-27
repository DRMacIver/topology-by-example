/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MinimalPowers.Equivalence
public import TopologyByExample.OpenProblems.Resolved.MeasurableIndependence

/-!
# The two model implications for minimal countable powers (TBE-OP-0479)

These use the same model hypotheses as the discrete realcompactness problem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.MinimalPowers

open Set Forcing TopologicalGroups Resolved.LeastUniverse Resolved.MeasurableIndependence

/-- Without Grothendieck universes, the countable power is always minimal. -/
theorem op0479_of_noUniverse :
    (¬∃ U : ZFSet.{0}, IsUniverseIn univ U) →
      DikranjanHePengMinimalCountablyCompactOmegaPowerMinimal :=
  fun h ↦ op0479_iff.mpr (belowMeasurable_of_noUniverse h)

/-- A supercompact cardinal suffices for failure of minimality of the countable power. -/
theorem op0479_not_of_supercompact :
    (∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) →
      ¬DikranjanHePengMinimalCountablyCompactOmegaPowerMinimal :=
  fun h hm ↦ op4886_not_of_supercompact h (discreteSpacesRealcompact_iff.mpr (op0479_iff.mp hm))

end TopologyByExample.OpenProblems.Solutions.MinimalPowers
