/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.SeqCompactNonUrysohn
import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.UniformConeTransfers
import TopologyByExample.Theorems.TinyBundle039

/-!
# Connected countably compact examples by uniform cones

The uniform cone preserves countable compactness. Each base embeds, so failures of
complete regularity and of Urysohn separation persist in the respective cones.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.CountablyCompactCones

open FrontierMined Solutions.RegularNotCompletelyRegular Solutions.T2NotUrysohnSeqCompact

/-- TBE-OP-11664. Take the uniform cone over the deleted-square corkscrew. -/
public theorem op11664 : GeneralObstructionRowMUA11664 := by
  have := SquareCorkscrew.regularSpace
  have := SquareCorkscrew.seqCompactSpace
  exact ⟨UniformCone SquareCorkscrew.Corkscrew, inferInstance, inferInstance,
    fun _ ↦ SquareCorkscrew.not_completelyRegularSpace UniformCone.completelyRegularSpace_of,
    inferInstance, UniformCone.countablyCompactSpace_iff.mpr inferInstance⟩

/-- TBE-OP-11702. Take the uniform cone over the sequentially compact two-pole example. -/
public theorem op11702 : GeneralObstructionRowMUA11702 :=
  ⟨UniformCone Pt, inferInstance, inferInstance, fun _ ↦ not_t25Space UniformCone.t25Space_of,
    inferInstance, UniformCone.countablyCompactSpace_iff.mpr inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.CountablyCompactCones
