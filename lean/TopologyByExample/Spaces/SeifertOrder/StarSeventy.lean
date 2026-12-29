/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Codes
public import TopologyByExample.Theorems.FlagConeCode

/-!
# The link of vertex seventy

The first orbit of maximal vertices has twenty-six neighbours per vertex.
The link of the representative reduces to three pairs of opposite vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.FlagCone

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

/-- Twenty inverse edge subdivisions at the vertex numbered seventy. -/
def starSeventy : Description :=
  ⟨70, (841, 5764, 6568), [31718, 42438, 53527, 62511, 104168, 110225, 150007, 160009,
    171809, 180809, 243807, 250802, 273508, 356564, 386468, 76441, 6541, 394157, 26857,
    96557]⟩

set_option maxRecDepth 10000 in
theorem starSeventy_valid : starSeventy.valid sphere = true := by decide +kernel

end TopologyByExample.FinitePoset.SmallOrders.Seifert
