/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Codes
public import TopologyByExample.Theorems.FlagConeCode

/-!
# The links at the second intermediate level

The six representatives have ten or twelve neighbours. The coordinates
in the three pairs left after deleting the subdividing vertices give
three-dimensional charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.FlagCone

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

/-- Descriptions at representatives of the third level. -/
def starFaces : List Description :=
  [⟨40, (811, 1213, 7476), [21112, 41338, 61113, 380813]⟩,
   ⟨45, (634, 2236, 7779), [320102, 10222, 23422, 33436]⟩,
   ⟨50, (913, 1628, 7576), [1633, 331604, 41613, 62813]⟩,
   ⟨55, (1028, 1121, 7376), [12137, 21011, 372107, 61128, 71021, 92821]⟩,
   ⟨60, (918, 1228, 7175), [21239, 31836, 361806, 61828, 390912, 81812]⟩,
   ⟨65, (1618, 1727, 7072), [1635, 31718, 351605, 51627, 81827, 91617]⟩]

set_option maxRecDepth 10000 in
theorem starFaces_valid : starFaces.all (Description.valid sphere) = true := by decide +kernel

end TopologyByExample.FinitePoset.SmallOrders.Seifert
