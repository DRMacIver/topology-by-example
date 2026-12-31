/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Square
public import TopologyByExample.Theorems.CantorCopiesRothberger

/-!
# Cantor copies in the square and its reflection

The old copy of the square contains a Cantor set.
So does its image in the Hausdorff reflection, ruling
out projective Rothberger selection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

theorem cantor_base : ContainsCantorSet Base :=
  ⟨edge, (continuous_edge.isClosedEmbedding edge_injective).isEmbedding⟩

theorem cantor : ContainsCantorSet Square :=
  cantor_base.embedding square.old_open.isEmbedding

theorem not_projective_rothberger : ¬ ProjectivelyRothberger Square :=
  fun h ↦ cantor_base.not_rothberger
    (h Base square.project square.continuous_project square.section_old.surjective)

end TopologyByExample.BoundaryGerms
