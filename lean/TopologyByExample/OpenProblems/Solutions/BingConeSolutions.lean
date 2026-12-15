/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.BingExampleHCone

/-!
# The cone over Bing's Example H: contractible, perfectly normal, not metacompact

Bing's Example H is perfectly normal, but neither metacompact nor countably tight. The uniform
cone over a space is contractible, and it is perfectly normal exactly when its base is. The base
sits in the cone as a closed subspace. Metacompactness passes to closed subspaces and countable
tightness to all subspaces, so the cone over Example H is contractible, hence simply connected,
and perfectly normal, but neither metacompact nor countably tight. No set-theoretic hypothesis is
used.

This answers TBE-OP-7342, 7590, 10965 and 11048 positively.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BingCone

open FrontierMined BingExampleHCone

/-- TBE-OP-7342. The cone over Bing's Example H is contractible and perfectly normal but not
metacompact. -/
theorem op7342 : Curated100Frontier7342 :=
  ⟨Space, inferInstance, contractibleSpace, perfectlyNormalSpace, not_metacompactSpace⟩

/-- TBE-OP-7590. The cone over Bing's Example H is perfectly normal and simply connected but not
metacompact. -/
theorem op7590 : Curated100Frontier7590 :=
  ⟨Space, inferInstance, perfectlyNormalSpace, simplyConnectedSpace, not_metacompactSpace⟩

/-- TBE-OP-10965. The cone over Bing's Example H is contractible and perfectly normal but not
countably tight. -/
theorem op10965 : Curated100Frontier10965 :=
  ⟨Space, inferInstance, contractibleSpace, perfectlyNormalSpace, not_countablyTightSpace⟩

/-- TBE-OP-11048. The cone over Bing's Example H is perfectly normal and simply connected but not
countably tight. -/
theorem op11048 : Curated100Frontier11048 :=
  ⟨Space, inferInstance, perfectlyNormalSpace, simplyConnectedSpace, not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.BingCone
