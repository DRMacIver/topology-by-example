/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.CompletelyNormalCoreCompact
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.SparseTwin047
import TopologyByExample.Theorems.TinyBundle020

/-!
# Replacing core compactness by local compactness

TBE-OP-10287 and TBE-OP-8961 have the same witnesses. Well-filteredness follows
from biconnectedness, so core compactness gives local compactness here.
For TBE-OP-10833 and TBE-OP-10737 the same argument uses the answer to
TBE-OP-10958 on completely normal spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- There is a biconnected core-compact space which is not pseudocompact if and only if there is
a biconnected locally compact one. -/
public theorem biconnectedCoreCompact_iff_locallyCompact_nonpseudocompact :
    Curated100Frontier10287 ↔ Curated100Frontier8961 := by
  constructor
  · rintro ⟨X, t, hb, hc, hp⟩
    have : WellFilteredSpace X := BiconnectedSpace.wellFilteredSpace
    exact ⟨X, t, hb, locallyCompactSpace_of_wellFiltered_of_coreCompact, hp⟩
  · rintro ⟨X, t, hb, hl, hp⟩
    exact ⟨X, t, hb, coreCompactSpace_of_locallyCompactSpace, hp⟩

/-- There is a completely normal locally compact space which is not radial if and only if there is
a completely normal core-compact one. -/
public theorem completelyNormalLocallyCompact_iff_coreCompact_nonradial :
    Curated100Frontier10833 ↔ Curated100Frontier10737 := by
  constructor
  · rintro ⟨X, t, hn, hl, hr⟩
    exact ⟨X, t, hn, coreCompactSpace_of_locallyCompactSpace, hr⟩
  · rintro ⟨X, t, hn, hc, hr⟩
    refine ⟨X, t, hn, ?_, hr⟩
    exact Classical.byContradiction fun h ↦
      CompletelyNormalCoreCompact.op10958 ⟨X, t, hn, hc, h⟩

end TopologyByExample.OpenProblems.Resolved
