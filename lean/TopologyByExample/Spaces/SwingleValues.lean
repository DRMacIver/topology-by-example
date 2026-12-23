/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Theorems.DenseFilterCountable

/-!
# Countable dense sets in the Swingle expansions

The filters of the Swingle expansions have countable members. So the local and global expansions are
separable and have countable dispersion sets, and the global expansions are countably tight.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace Swingle

variable (D : Type) [TopologicalSpace D] [Nonempty D] [SeparableSpace D] [T2Space D]
  [TotallyDisconnectedSpace D]

theorem separableSpace_local : SeparableSpace (Local D) :=
  (graphData D).separableSpace_of_countable _ ((graphData D).mem_tails 0) (countable_tails D)

theorem separableSpace_global : SeparableSpace (Global D) :=
  (graphData D).separableSpace_of_countable _ ((graphData D).mem_tails 0) (countable_tails D)

theorem countablyTightSpace_global : CountablyTightSpace (Global D) :=
  (graphData D).countablyTightSpace_of_countable ((graphData D).mem_tails 0) (countable_tails D)

theorem hasCountableDispersionSet_local : HasCountableDispersionSet (Local D) :=
  (graphData D).hasCountableDispersionSet_of_countable _ Subset.rfl ((graphData D).mem_tails 0)
    (countable_tails D)

theorem hasCountableDispersionSet_global : HasCountableDispersionSet (Global D) :=
  (graphData D).hasCountableDispersionSet_of_countable _ (subset_univ _)
    ((graphData D).mem_tails 0) (countable_tails D)

end Swingle

local instance : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace

theorem SwingleArensLocal.separableSpace : SeparableSpace SwingleArensLocal :=
  Swingle.separableSpace_local _

theorem SwingleArensLocal.hasCountableDispersionSet : HasCountableDispersionSet SwingleArensLocal :=
  Swingle.hasCountableDispersionSet_local _

theorem SwingleArensGlobal.separableSpace : SeparableSpace SwingleArensGlobal :=
  Swingle.separableSpace_global _

theorem SwingleArensGlobal.hasCountableDispersionSet :
    HasCountableDispersionSet SwingleArensGlobal :=
  Swingle.hasCountableDispersionSet_global _

theorem SwingleArensGlobal.countablyTightSpace : CountablyTightSpace SwingleArensGlobal :=
  Swingle.countablyTightSpace_global _

theorem SwingleScottLocal.separableSpace : SeparableSpace SwingleScottLocal :=
  Swingle.separableSpace_local _

theorem SwingleScottLocal.hasCountableDispersionSet : HasCountableDispersionSet SwingleScottLocal :=
  Swingle.hasCountableDispersionSet_local _

theorem SwingleScottGlobal.separableSpace : SeparableSpace SwingleScottGlobal :=
  Swingle.separableSpace_global _

theorem SwingleScottGlobal.hasCountableDispersionSet :
    HasCountableDispersionSet SwingleScottGlobal :=
  Swingle.hasCountableDispersionSet_global _

theorem SwingleScottGlobal.countablyTightSpace : CountablyTightSpace SwingleScottGlobal :=
  Swingle.countablyTightSpace_global _

theorem SwinglePowerLocal.separableSpace : SeparableSpace SwinglePowerLocal :=
  Swingle.separableSpace_local _

theorem SwinglePowerLocal.hasCountableDispersionSet : HasCountableDispersionSet SwinglePowerLocal :=
  Swingle.hasCountableDispersionSet_local _

theorem SwinglePowerGlobal.separableSpace : SeparableSpace SwinglePowerGlobal :=
  Swingle.separableSpace_global _

theorem SwinglePowerGlobal.hasCountableDispersionSet :
    HasCountableDispersionSet SwinglePowerGlobal :=
  Swingle.hasCountableDispersionSet_global _

theorem SwinglePowerGlobal.countablyTightSpace : CountablyTightSpace SwinglePowerGlobal :=
  Swingle.countablyTightSpace_global _

end TopologyByExample
