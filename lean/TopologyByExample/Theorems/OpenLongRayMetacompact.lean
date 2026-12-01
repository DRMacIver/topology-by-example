/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.Metacompactness

/-!
# The open long ray is not metacompact

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.OpenLongRay

/-- A closed tail obstructs metacompactness of the open long ray. -/
theorem not_metacompactSpace : ¬ MetacompactSpace OpenLongRay := by
  intro h
  let := h
  let a : OpenLongRay := Classical.choice inferInstance
  let : MetacompactSpace (Ici a) :=
    isClosed_Ici.isClosedEmbedding_subtypeVal.metacompactSpace
  let : CountablyCompactSpace (Ici a) :=
    isCountablyCompact_iff_countablyCompactSpace.mp (isCountablyCompact_Ici a)
  exact not_compactSpace_of_noMaxOrder (X := Ici a)
    compactSpace_of_metacompactSpace_of_countablyCompactSpace

end TopologyByExample.OpenLongRay
