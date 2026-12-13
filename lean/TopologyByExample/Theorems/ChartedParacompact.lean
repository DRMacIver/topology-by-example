/-
Copyright (c) 2026 The Formal Conjectures Authors, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Formal Conjectures Authors, David R. MacIver
-/
module

public import Mathlib.Geometry.Manifold.ChartedSpace
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions

/-!
# Hereditary paracompactness of charted spaces

Adapted from OpenAI's OAI.Topology.Foundations.ChartedSpaceParacompact
(see LICENSING.md). We weaken compactness to σ-compactness and use the
open-subspace criterion to cover arbitrary subspaces.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.CompactHausdorff

/-- A σ-compact Hausdorff space charted over a locally compact second-countable
model is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace_of_chartedSpace (H M : Type*)
    [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    [SecondCountableTopology H] [LocallyCompactSpace H] [SigmaCompactSpace M] [T2Space M] :
    HereditarilyParacompactSpace M := by
  apply hereditarilyParacompactSpace_iff_open_paracompact.mpr
  intro U hU
  let : SecondCountableTopology M := ChartedSpace.secondCountable_of_sigmaCompact H M
  let : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace H M
  let : LocallyCompactSpace U := hU.locallyCompactSpace
  let : SigmaCompactSpace U := inferInstance
  infer_instance

end TopologyByExample.CompactHausdorff
