/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Codes
public import TopologyByExample.Theorems.FlagConeCode

/-!
# The link of vertex seventy-five

The last orbit has thirty-two neighbours per vertex. After restoring
twenty-six edges we are left with an octahedron.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.FlagCone

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

/-- Reduction of the link of the last representative. -/
def starLast : Description :=
  ⟨75, (8, 4859, 5460), [31836, 72437, 120802, 135059, 160009, 180836, 200105, 235944,
    240437, 270805, 280906, 300001, 324854, 330004, 360806, 374446, 394860, 20848,
    460044, 40059, 440005, 10054, 55954, 500006, 90060, 65960]⟩

set_option maxRecDepth 10000 in
theorem starLast_valid : starLast.valid sphere = true := by decide +kernel

end TopologyByExample.FinitePoset.SmallOrders.Seifert
