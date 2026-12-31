/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Codes
public import TopologyByExample.Theorems.FlagConeCode

/-!
# The link of vertex five

The second orbit of minimal vertices has thirty neighbours per vertex.
Their links require twenty-four reductions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.FlagCone

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

/-- Reduction of the link of vertex five to an octahedron. -/
def starFive : Description :=
  ⟨5, (1935, 7278, 7679), [427871, 447375, 497678, 517776, 542720, 567477, 583520,
    597275, 617276, 627377, 647079, 657270, 667371, 677274, 297476, 707279, 277579,
    747277, 237273, 757379, 207971, 777219, 731979, 717879]⟩

set_option maxRecDepth 10000 in
theorem starFive_valid : starFive.valid sphere = true := by decide +kernel

end TopologyByExample.FinitePoset.SmallOrders.Seifert
