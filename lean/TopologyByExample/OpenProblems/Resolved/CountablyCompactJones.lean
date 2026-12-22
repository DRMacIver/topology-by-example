/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.CountablyCompactChains

/-!
# Countably compact levels in the double Jones construction

For a continuous real function on the corkscrew, record the values at all levels
simultaneously. This gives a map of the level space into a countable product of lines.
The images of the two gluing sets are compact. When those sets have no disjoint
neighbourhoods, their images meet, forcing equality of the values at the ideal ends.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CountablyCompactJones

open FrontierMined

/-- TBE-OP-11688. Use the Franklin–Rajagopalan plank as level space. -/
public theorem op11688 : GeneralObstructionRowMUA11688 :=
  ⟨FranklinRajagopalanChain, inferInstance, inferInstance,
    FranklinRajagopalanChain.not_completelyRegularSpace, FranklinRajagopalanChain.separableSpace,
    inferInstance⟩

/-- TBE-OP-11701. Vaughan's space gives first countable levels. -/
public theorem op11701 : GeneralObstructionRowMUA11701 :=
  ⟨VaughanChain, inferInstance, inferInstance, VaughanChain.not_completelyRegularSpace,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.CountablyCompactJones
