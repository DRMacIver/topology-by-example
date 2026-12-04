/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosPublicationResults
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.Dowker

/-!
# The complete arc space over Nyikos's diamond Dowker space

Under the diamond principle, applying `CompleteArcSpace` to Nyikos's diamond Dowker space yields
a Hausdorff, completely normal, connected, arc-connected, locally path-connected, locally
arc-connected space that is neither countably metacompact nor perfectly normal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open OrdinalCombinatorics

/-- The complete arc space over Nyikos's diamond Dowker space. -/
abbrev NyikosArcSpace (hdiam : Diamond) : Type := CompleteArcSpace (NyikosDowker.Space hdiam)

namespace NyikosArcSpace

/-- `NyikosArcSpace hdiam` is nonempty. -/
theorem nonempty (hdiam : Diamond) : Nonempty (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is nontrivial. -/
theorem nontrivial (hdiam : Diamond) : Nontrivial (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is Hausdorff. -/
theorem t2Space (hdiam : Diamond) : T2Space (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is completely normal. -/
theorem completelyNormalSpace (hdiam : Diamond) : CompletelyNormalSpace (NyikosArcSpace hdiam) :=
  inferInstance

/-- `NyikosArcSpace hdiam` is not countably metacompact. -/
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (NyikosArcSpace hdiam) :=
  CompleteArcSpace.not_countablyMetacompactSpace_of_not
    (NyikosDowker.physical_not_countablyMetacompactSpace _ _)

/-- `NyikosArcSpace hdiam` is not perfectly normal. -/
theorem not_perfectlyNormalSpace (hdiam : Diamond) :
    ¬PerfectlyNormalSpace (NyikosArcSpace hdiam) := by
  refine CompleteArcSpace.not_perfectlyNormalSpace_of_not fun h ↦ ?_
  let := h
  exact NyikosDowker.physical_not_countablyParacompactSpace
    (NyikosDowker.diamondEnumeration hdiam) (NyikosDowker.diamondLadders hdiam) inferInstance

/-- `NyikosArcSpace hdiam` is connected. -/
theorem connectedSpace (hdiam : Diamond) : ConnectedSpace (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is preconnected. -/
theorem preconnectedSpace (hdiam : Diamond) : PreconnectedSpace (NyikosArcSpace hdiam) :=
  inferInstance

/-- `NyikosArcSpace hdiam` is locally path connected. -/
theorem locallyPathConnectedSpace (hdiam : Diamond) :
    LocallyPathConnectedSpace (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is arc connected. -/
theorem arcConnectedSpace (hdiam : Diamond) : ArcConnectedSpace (NyikosArcSpace hdiam) :=
  inferInstance

/-- `NyikosArcSpace hdiam` is locally arc connected. -/
theorem locallyArcConnectedSpace (hdiam : Diamond) :
    LocallyArcConnectedSpace (NyikosArcSpace hdiam) := inferInstance

end NyikosArcSpace

end TopologyByExample
