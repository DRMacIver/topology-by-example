/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.ParacompactRealcompactness
import TopologyByExample.Theorems.BelowMeasurable

/-!
# Realcompactness of the two-cardinal P-space

The two-cardinal P-space already used for TBE-OP-9241 is hereditarily
paracompact and Hausdorff. Its cardinality is below every measurable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TwoCardinalRealcompact

open FrontierMined

/-- The two-cardinal example is a realcompact nonradial P-space. -/
theorem op9249 : Curated100Frontier9249 :=
  (by
    have := OmegaOneOmegaTwoPSpace.hereditarilyParacompactSpace
    have := CompactHausdorff.hereditarilyParacompact_paracompact (X := OmegaOneOmegaTwoPSpace)
    exact ⟨OmegaOneOmegaTwoPSpace, inferInstance, OmegaOneOmegaTwoPSpace.pSpace,
      realcompactSpace_of_paracompact_of_belowMeasurable
        (BelowMeasurable.two_continuum OmegaOneOmegaTwoPSpace.card_le_two_pow_continuum),
      OmegaOneOmegaTwoPSpace.not_radialSpace⟩)

end TopologyByExample.OpenProblems.Solutions.TwoCardinalRealcompact
