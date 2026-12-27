/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubicalHouseData

/-!
# A collapsed box without free edges: the finite checks

The kernel checks the conditions of `CubicalHouseData`: the steps are collapses, and at each
code of the resulting complex the local datum is compatible with the complex.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


namespace TopologyByExample.OpenProblems.Resolved.CubicalHouse

public theorem checkTable_eq : checkTable = true := by decide +kernel

public theorem checkSteps_eq : checkSteps = true := by decide +kernel

public theorem checkLayer_zero : checkLayer 0 = true := by decide +kernel

public theorem checkLayer_one : checkLayer 1 = true := by decide +kernel

public theorem checkLayer_two : checkLayer 2 = true := by decide +kernel

public theorem checkLayer_three : checkLayer 3 = true := by decide +kernel

public theorem checkLayer_four : checkLayer 4 = true := by decide +kernel


end TopologyByExample.OpenProblems.Resolved.CubicalHouse
