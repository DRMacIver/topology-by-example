/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Theorems.CompactGDeltaCoherence

/-!
# Coherence with Gδ points and unique sequential limits under CH

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11366. Under CH, no space witnesses the proposed conjunction. -/
theorem noIncoherentGDelta (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬FrontierMined.RankedTriple0514 := by
  rintro ⟨X, _, hn, hg, hu⟩
  exact hn (CompactGDelta.coherent_ch ch hg)

end TopologyByExample.OpenProblems.Resolved
