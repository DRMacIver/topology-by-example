/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosPublicationResults
public import TopologyByExample.Theorems.CompleteBernsteinSpace
public import TopologyByExample.Theorems.Dowker

/-!
# The complete Bernstein space over Nyikos's diamond Dowker space

Under the diamond principle, applying `CompleteBernsteinSpace` to Nyikos's diamond Dowker space
yields a Hausdorff, completely normal, connected, locally connected, totally path disconnected
space that is neither countably metacompact nor perfectly normal (and neither biconnected nor
strongly connected).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open OrdinalCombinatorics

/-- The complete Bernstein space over Nyikos's diamond Dowker space. -/
abbrev NyikosBernsteinSpace (hdiam : Diamond) : Type :=
  CompleteBernsteinSpace (NyikosDowker.Space hdiam)

namespace NyikosBernsteinSpace

/-- `NyikosBernsteinSpace hdiam` is nonempty. -/
theorem nonempty (hdiam : Diamond) : Nonempty (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is nontrivial. -/
theorem nontrivial (hdiam : Diamond) : Nontrivial (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is Hausdorff. -/
theorem t2Space (hdiam : Diamond) : T2Space (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is completely normal. -/
theorem completelyNormalSpace (hdiam : Diamond) :
    CompletelyNormalSpace (NyikosBernsteinSpace hdiam) :=
  inferInstance

/-- `NyikosBernsteinSpace hdiam` is not countably metacompact. -/
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (NyikosBernsteinSpace hdiam) :=
  CompleteBernsteinSpace.not_countablyMetacompactSpace_of_not
    (NyikosDowker.physical_not_countablyMetacompactSpace _ _)

/-- `NyikosBernsteinSpace hdiam` is not perfectly normal. -/
theorem not_perfectlyNormalSpace (hdiam : Diamond) :
    ¬PerfectlyNormalSpace (NyikosBernsteinSpace hdiam) := by
  refine CompleteBernsteinSpace.not_perfectlyNormalSpace_of_not fun h ↦ ?_
  let := h
  exact NyikosDowker.physical_not_countablyParacompactSpace
    (NyikosDowker.diamondEnumeration hdiam) (NyikosDowker.diamondLadders hdiam) inferInstance

/-- `NyikosBernsteinSpace hdiam` is connected. -/
theorem connectedSpace (hdiam : Diamond) : ConnectedSpace (NyikosBernsteinSpace hdiam) :=
  inferInstance

/-- `NyikosBernsteinSpace hdiam` is preconnected. -/
theorem preconnectedSpace (hdiam : Diamond) : PreconnectedSpace (NyikosBernsteinSpace hdiam) :=
  inferInstance

/-- `NyikosBernsteinSpace hdiam` is locally connected. -/
theorem locallyConnectedSpace (hdiam : Diamond) :
    LocallyConnectedSpace (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace (hdiam : Diamond) :
    TotallyPathDisconnectedSpace (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is not strongly connected. -/
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (NyikosBernsteinSpace hdiam) :=
  CompleteBernsteinSpace.not_stronglyConnectedSpace

/-- `NyikosBernsteinSpace hdiam` is not biconnected. -/
theorem not_biconnectedSpace (hdiam : Diamond) :
    ¬BiconnectedSpace (NyikosBernsteinSpace hdiam) :=
  CompleteBernsteinSpace.not_biconnectedSpace

end NyikosBernsteinSpace

end TopologyByExample
