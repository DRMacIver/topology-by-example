/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.UltrafilterOpens

/-!
# An uncountable set with an ultrafilter of open sets

The space is `TopologyByExample.UltrafilterReals`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterOpens

open UltrafilterReals

/-- The space of real numbers with the members of an ultrafilter as nonempty open sets. -/
theorem op11559 : FrontierMined.HomeomorphismObstructionRowMUA11559 :=
  ⟨UltrafilterReals, inferInstance, inferInstance, not_compactOpenHomeoGroup, inferInstance,
    inferInstance, ⟨fun D _ hc hd _ _ ↦ (not_separableSpace ⟨D, hc, hd⟩).elim⟩, inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.UltrafilterOpens
