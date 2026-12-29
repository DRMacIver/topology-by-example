/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Codes
public import TopologyByExample.Theorems.FlagConeCode

/-!
# The links at the first intermediate level

These six orbits comprise all vertices at height one. Each link is a
suspension of a polygon. The reductions verify the required charts
directly on the comparability graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.FlagCone

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

/-- Descriptions at representatives of the second level. -/
def starEdges : List Description :=
  [⟨10, (207, 5155, 7677), [687370, 707341, 417377, 737755]⟩,
   ⟨11, (206, 5578, 5763), [687370, 707357, 407674, 735755, 747663, 766355]⟩,
   ⟨12, (208, 4754, 6079), [697471, 716074, 407674, 746076, 756054, 766047]⟩,
   ⟨25, (608, 5257, 6278), [687073, 705773, 735762, 775262]⟩,
   ⟨30, (1, 4652, 4878), [754846, 774852]⟩,
   ⟨35, (5, 4979, 5861), [647079, 657270, 707279, 714258, 726179, 425878, 764961, 784958]⟩]

set_option maxRecDepth 10000 in
theorem starEdges_valid : starEdges.all (Description.valid sphere) = true := by decide +kernel

end TopologyByExample.FinitePoset.SmallOrders.Seifert
