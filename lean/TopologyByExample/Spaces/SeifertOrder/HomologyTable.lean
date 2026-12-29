/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.HomologyPoints
public import TopologyByExample.Spaces.SeifertOrder.HomologyEdges
public import TopologyByExample.Spaces.SeifertOrder.HomologyFaces
public import TopologyByExample.Spaces.SeifertOrder.HomologyCells

/-!
# The five levels of the augmented chain complex

The data and checks for the eighty-vertex complex come from the archived
finite-space computation. The homology calculation is split by chain length.

The original work was written by Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
The split into modules was made by Codex under the same direction.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option maxRecDepth 8192

namespace Free80

/-- The certificate. -/
def cert : FCert := ⟨13, [lv0, lv1, lv2, lv3, lv4]⟩

end Free80

end TopologyByExample.FinitePoset.HomologyCert
