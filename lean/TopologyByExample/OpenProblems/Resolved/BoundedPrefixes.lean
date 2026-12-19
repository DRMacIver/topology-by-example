/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.BoundedPrefixes

/-!
# Two separations for para-Lindelöf spaces

Countable covers of the bounded prefix space have locally finite refinements,
although a particular uncountable cover has no point-finite open refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BoundedPrefixes

open FrontierMined TopologyByExample.BoundedPrefixes

/-- TBE-OP-11283. Countable paracompactness and para-Lindelöfness do not give paracompactness. -/
theorem triple96 : RankedTriple0096 :=
  ⟨Space, inferInstance, countablyParacompact, paraLindelof, fun _ ↦
    not_metacompact inferInstance⟩

/-- TBE-OP-11297. The same example is countably metacompact. -/
theorem triple168 : RankedTriple0168 := by
  have := countablyParacompact
  exact ⟨Space, inferInstance, inferInstance, not_metacompact, paraLindelof⟩

end TopologyByExample.OpenProblems.Resolved.BoundedPrefixes
