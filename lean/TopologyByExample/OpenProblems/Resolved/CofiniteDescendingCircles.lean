/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.ForbiddenTriples.LocalPaths
import TopologyByExample.Spaces.CofiniteDescendingCircles
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cofinite fibres for TBE-OP-11338 and TBE-OP-11344

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.CofiniteDescendingCirclesSolution

open CofiniteDescendingCircles

/-- The neighbourhood contractions imply LC¹ but no simply connected open basis exists. -/
public theorem op11338 : FrontierMined.RankedTriple0376 :=
  ⟨Space, inferInstance, Classical.byContradiction (ForbiddenTriples.a5_3 Space lc),
    not_localSimple, inferInstance⟩

/-- The same T₁ space has LC without a contractible open basis. -/
public theorem op11344 : FrontierMined.RankedTriple0401 :=
  ⟨Space, inferInstance, lc, not_localContractible, inferInstance⟩

assert_standard_axioms op11338
assert_standard_axioms op11344

end TopologyByExample.OpenProblems.Solutions.CofiniteDescendingCirclesSolution
