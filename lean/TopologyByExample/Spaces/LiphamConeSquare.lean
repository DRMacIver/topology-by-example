/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiphamConeWitnesses
public import TopologyByExample.Theorems.LindelofPowers
public import TopologyByExample.Theorems.PlanarBaireTransfers

/-!
# The square of the cone blow-up over the Sorgenfrey line

The closed fibre gives a closed copy of the Sorgenfrey plane in the square.
The Baire property of the blow-up is in the imported `PlanarBaireTransfers`.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.LiphamCone.SorgenfreyCone

/-- The square fails to be Lindelöf even though the blow-up itself is Lindelöf. -/
theorem not_lindelofSquare : ¬ LindelofSquare SorgenfreyCone := by
  intro h
  have hf := ConeBlowUp.isClosedEmbedding_fibre
    (p := LiphamDoubled.planarPoint) (D := SorgenfreyLine)
  exact SorgenfreyLine.not_lindelofSpace_prod (hf.prodMap hf).LindelofSpace

end TopologyByExample.LiphamCone.SorgenfreyCone

end
