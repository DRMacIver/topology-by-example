/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.Theorems.LocallyCompactReductions

/-!
# Local compactness and perfect normality

The two questions coincide, since a locally compact metacompact perfectly normal space is
paracompact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace Topology Set

namespace TopologyByExample.OpenProblems.Resolved.TallCovering

open FrontierMined

/-- TBE-OP-7587 and TBE-OP-7006 coincide by Tall's theorem on the quotient. -/
public theorem equivalent : Curated100Frontier7587 ↔ Curated100Frontier7006 := by
  constructor
  · rintro ⟨X, t, hl, hp, hn⟩
    exact ⟨X, t, hl, hp, fun _ ↦ hn inferInstance⟩
  rintro ⟨X, t, hl, hp, hn⟩
  have : GDeltaSpace X := GDeltaSpace.of_perfectlyNormal
  exact ⟨X, t, hl, hp,
    fun _ ↦ hn paracompactSpace_of_locallyCompact_gdelta_metacompact⟩

end TopologyByExample.OpenProblems.Resolved.TallCovering
