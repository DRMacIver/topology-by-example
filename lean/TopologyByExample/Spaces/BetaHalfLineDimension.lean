/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.StoneCechDimension

/-!
# Covering dimension of the Stone–Čech remainder of the half-line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.BetaHalfLineRemainder

/-- The dimension bound for the half-line passes to its compactification and closed remainder. -/
theorem dimAtMostOne : DimAtMostOneSpace Space := by
  have : EmbeddableInRealLine HalfLine := ⟨_, IsEmbedding.subtypeVal⟩
  have hd : DimAtMostOneSpace HalfLine := PolishSpaces.embeddableInRealLine_dimAtMostOne
  exact ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding
    isOpen_range_stoneCechUnit.isClosed_compl.isClosedEmbedding_subtypeVal
    (coveringDimLe_stoneCech hd.out)⟩

end TopologyByExample.BetaHalfLineRemainder
