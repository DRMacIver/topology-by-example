/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinStatements
public import TopologyByExample.Theorems.CompleteBernsteinSpace
public import TopologyByExample.Theorems.NormalCountablyMetacompact

/-!
# The complete Bernstein space over Rudin's Dowker space

Applying `CompleteBernsteinSpace` to Rudin's Dowker space yields a ZFC example of a Hausdorff,
normal, connected, locally connected, totally path disconnected space that is neither completely
normal nor countably metacompact (and neither biconnected nor strongly connected).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The complete Bernstein space over Rudin's Dowker space. -/
abbrev RudinBernsteinSpace : Type := CompleteBernsteinSpace RudinDowker.Space

namespace RudinBernsteinSpace

/-- `RudinBernsteinSpace` is nonempty. -/
theorem nonempty : Nonempty RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is nontrivial. -/
theorem nontrivial : Nontrivial RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is Hausdorff. -/
theorem t2Space : T2Space RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is normal. -/
theorem normalSpace : NormalSpace RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace RudinBernsteinSpace :=
  CompleteBernsteinSpace.not_completelyNormalSpace_of_not RudinDowker.not_completelyNormalSpace

/-- `RudinBernsteinSpace` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace RudinBernsteinSpace := by
  refine CompleteBernsteinSpace.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

/-- `RudinBernsteinSpace` is connected. -/
theorem connectedSpace : ConnectedSpace RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace RudinBernsteinSpace := inferInstance

/-- `RudinBernsteinSpace` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace RudinBernsteinSpace :=
  inferInstance

/-- `RudinBernsteinSpace` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace RudinBernsteinSpace :=
  CompleteBernsteinSpace.not_stronglyConnectedSpace

/-- `RudinBernsteinSpace` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace RudinBernsteinSpace :=
  CompleteBernsteinSpace.not_biconnectedSpace

end RudinBernsteinSpace

end TopologyByExample
