/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Spaces.EllentuckNormality

/-!
# Failure of metacompactness in the Ellentuck space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.Ellentuck

/-- The closed separable supersets subspace excludes metacompactness. -/
theorem not_metacompactSpace : ¬ MetacompactSpace Ellentuck := by
  intro h
  let := h
  let : MetacompactSpace oddSupersets :=
    isClosed_oddSupersets.isClosedEmbedding_subtypeVal.metacompactSpace
  let : LindelofSpace oddSupersets := lindelofSpace_of_separableSpace_of_metacompactSpace
  have hc : Countable relativeChoices :=
    (isClosed_relativeChoices.isLindelof.countable inferInstance).to_subtype
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
    (continuum_le_relativeChoices.trans (@Cardinal.mk_le_aleph0 relativeChoices hc))

end TopologyByExample.Ellentuck
