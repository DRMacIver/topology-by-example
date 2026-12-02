/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathlessConeRegular
public import TopologyByExample.Theorems.PathlessConeConnected
public import TopologyByExample.Theorems.PathlessConeDowker
public import TopologyByExample.Spaces.RudinStatements
public import TopologyByExample.Theorems.NormalCountablyMetacompact

/-!
# The lexicographic cone over Rudin's Dowker space

This completely regular Hausdorff connected space has only constant paths.
It is neither normal nor locally connected nor countably metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample

/-- The uniform pathless-height cone over Rudin's original Dowker space. -/
def LexicographicDowkerCone := PathlessCone RudinDowker.Space

namespace LexicographicDowkerCone

instance : TopologicalSpace LexicographicDowkerCone :=
  inferInstanceAs (TopologicalSpace (PathlessCone RudinDowker.Space))

instance : T2Space LexicographicDowkerCone :=
  inferInstanceAs (T2Space (PathlessCone RudinDowker.Space))

instance : CompletelyRegularSpace LexicographicDowkerCone :=
  inferInstanceAs (CompletelyRegularSpace (PathlessCone RudinDowker.Space))

instance : ConnectedSpace LexicographicDowkerCone :=
  inferInstanceAs (ConnectedSpace (PathlessCone RudinDowker.Space))

instance : TotallyPathDisconnectedSpace LexicographicDowkerCone :=
  inferInstanceAs (TotallyPathDisconnectedSpace (PathlessCone RudinDowker.Space))

instance : Nontrivial LexicographicDowkerCone :=
  inferInstanceAs (Nontrivial (PathlessCone RudinDowker.Space))

/-- A closed positive slab and the Dowker obstruction prevent normality. -/
theorem not_normalSpace : ¬NormalSpace LexicographicDowkerCone :=
  PathlessCone.not_normalSpace RudinDowker.not_countablyParacompactSpace

/-- The closed copy of Rudin's space prevents countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace LexicographicDowkerCone := by
  apply PathlessCone.not_countablyMetacompactSpace
  intro h
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

/-- The open cylinder reflects local connectedness to the nondiscrete Rudin space. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace LexicographicDowkerCone := by
  intro h
  let : LocallyConnectedSpace (PathlessCone RudinDowker.Space) := h
  let : LocallyConnectedSpace RudinDowker.Space := PathlessCone.locallyConnectedSpace_of
  let : DiscreteTopology RudinDowker.Space := discreteTopology_of_locallyConnectedSpace
  exact RudinDowker.not_scatteredSpace inferInstance

/-- A nondegenerate height fibre prevents biconnectedness. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace LexicographicDowkerCone :=
  PathlessCone.not_biconnectedSpace

end LexicographicDowkerCone
end TopologyByExample
