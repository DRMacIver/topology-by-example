/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Codes
public import TopologyByExample.Theorems.FlagConeCode

/-!
# The link of vertex zero

The vertex has twenty-eight neighbours. The reductions leave opposite
pairs 16 and 78, 35 and 77, 76 and 79.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.FlagCone

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

/-- Reduction of the link of vertex zero to an octahedron. -/
def starZero : Description :=
  ⟨0, (1678, 3577, 7679), [411615, 423514, 463330, 481630, 493335, 507576, 527877,
    567477, 587971, 617276, 647970, 657270, 697471, 721635, 701679, 747177, 147871,
    157779, 717879, 757630, 337678, 307677]⟩

set_option maxRecDepth 10000 in
theorem starZero_valid : starZero.valid sphere = true := by decide +kernel

end TopologyByExample.FinitePoset.SmallOrders.Seifert
