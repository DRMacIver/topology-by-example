/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Closed discrete sets in first-countable normal spaces

The catalogue formulates the handbook question without its original additional
axiom. The predicates then agree after exchanging the two separation assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ClosedDiscreteGDeltaEquivalence

/-- TBE-OP-3720 and TBE-OP-2109 have the same unconditional statement. -/
theorem iff_handbook :
    PearlTopologyProceedings1.PearlD36NormalFirstCountableClosedDiscreteGDelta ↔
      EncyclopediaAndHandbook.MaNotChNormalFirstCountableClosedDiscreteGDelta :=
  ⟨fun h X _ ht hn ↦ h X hn ht, fun h X _ hn ht ↦ h X ht hn⟩

end TopologyByExample.OpenProblems.Resolved.ClosedDiscreteGDeltaEquivalence
