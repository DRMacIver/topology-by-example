/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Theorems.DispersionCardinality

/-!
# The cardinality bound at rank 165

A countable dispersion set in a hereditarily Lindelöf space bounds
its cardinality by the continuum, strictly below the proposed minimum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-11295 is refuted by the continuum bound and Cantor's theorem. -/
public theorem rankedDispersionBound : ¬ FrontierMined.RankedTriple0165 := by
  rintro ⟨X, t, h, hd, hl⟩
  exact h ((DispersionCardinality.cardinality (X := X)).trans_lt (Cardinal.cantor _))

end TopologyByExample.OpenProblems.Solutions
