/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.IsolatedDuplicates

/-!
# Semiregularity and core-compactness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-10577. Isolated duplicates of the Hofmann–Lawson space give the example. -/
theorem isolatedDuplicates : FrontierMined.Curated100Frontier10577 :=
  ⟨IsolatedDuplicates.Space, inferInstance, inferInstance, inferInstance,
    IsolatedDuplicates.not_weaklyLocallyCompact⟩

end TopologyByExample.OpenProblems.Resolved
