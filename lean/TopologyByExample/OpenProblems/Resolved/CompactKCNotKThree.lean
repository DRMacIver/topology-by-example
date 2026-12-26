/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.InjectiveMADTests

/-!
# TBE-OP-11341. A compact KC space failing the compact Hausdorff subspace test

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

/-- Compactness suffices for the first compact test, while infinity is isolated
in every compact Hausdorff subspace containing it. -/
public theorem compactKCNotKThree : FrontierMined.RankedTriple0390 :=
  ⟨InjectiveMAD.Compactification, inferInstance, inferInstance, InjectiveMAD.not_kThree,
    InjectiveMAD.kcSpace⟩

end TopologyByExample.OpenProblems.Resolved
