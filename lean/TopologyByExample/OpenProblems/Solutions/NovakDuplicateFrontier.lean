/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Spaces.NovakTightness
import TopologyByExample.Theorems.DuplicateCovering
import TopologyByExample.Theorems.PairDensity

/-!
# A countably compact anticompact space of weight above the continuum

The Alexandroff duplicate of Novák's space retains countable compactness and
anticompactness. Every dense subset contains the entire isolated outer layer,
whose cardinality is the power set cardinal of the continuum. The weight is
at least the density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.NovakDuplicateFrontier

open Cardinals

/-- TBE-OP-10925 is witnessed by the Alexandroff duplicate of Novák's space. -/
theorem op10925 : FrontierMined.Curated100Frontier10925 := by
  refine ⟨AlexandroffDuplicate NovakSpace.Carrier, inferInstance,
    AlexandroffDuplicate.anticompactSpace_iff.mpr NovakSpace.anticompactSpace,
    AlexandroffDuplicate.countablyCompactSpace_iff.mpr inferInstance, fun hw ↦ ?_⟩
  have h := SmallDensity.duplicate ((density_le_weight _).trans (weight_le_continuum_iff.mpr hw))
  rw [NovakSpace.cardinal_carrier] at h
  exact (Cardinal.cantor _).not_ge h

end TopologyByExample.OpenProblems.Solutions.NovakDuplicateFrontier
