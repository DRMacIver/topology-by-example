/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase

/-!
# The open long ray has no sigma-locally finite base

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenLongRay

/-- No closed tail of the open long ray has a sigma-locally finite base. -/
theorem not_sigmaLocallyFiniteBase_Ici (a : OpenLongRay) : ¬ SigmaLocallyFiniteBase (Ici a) := by
  intro h
  let : CountablyCompactSpace (Ici a) :=
    isCountablyCompact_iff_countablyCompactSpace.1 (isCountablyCompact_Ici _)
  let : SecondCountableTopology (Ici a) :=
    secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
  exact not_compactSpace_of_noMaxOrder (X := Ici a) LindelofSpace.compactSpace

end TopologyByExample.OpenLongRay
