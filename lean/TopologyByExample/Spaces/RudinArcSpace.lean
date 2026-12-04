/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinStatements
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.NormalCountablyMetacompact

/-!
# The complete arc space over Rudin's Dowker space

Applying `CompleteArcSpace` to Rudin's Dowker space yields a ZFC example of a Hausdorff, normal,
connected, arc-connected, locally path-connected, locally arc-connected space that is neither
completely normal nor countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The complete arc space over Rudin's Dowker space. -/
abbrev RudinArcSpace : Type := CompleteArcSpace RudinDowker.Space

namespace RudinArcSpace

/-- `RudinArcSpace` is nonempty. -/
theorem nonempty : Nonempty RudinArcSpace := inferInstance

/-- `RudinArcSpace` is nontrivial. -/
theorem nontrivial : Nontrivial RudinArcSpace := inferInstance

/-- `RudinArcSpace` is Hausdorff. -/
theorem t2Space : T2Space RudinArcSpace := inferInstance

/-- `RudinArcSpace` is normal. -/
theorem normalSpace : NormalSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace RudinArcSpace :=
  CompleteArcSpace.not_completelyNormalSpace_of_not RudinDowker.not_completelyNormalSpace

/-- `RudinArcSpace` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace RudinArcSpace := by
  refine CompleteArcSpace.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

/-- `RudinArcSpace` is connected. -/
theorem connectedSpace : ConnectedSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is arc connected. -/
theorem arcConnectedSpace : ArcConnectedSpace RudinArcSpace := inferInstance

/-- `RudinArcSpace` is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace RudinArcSpace := inferInstance

end RudinArcSpace

end TopologyByExample
