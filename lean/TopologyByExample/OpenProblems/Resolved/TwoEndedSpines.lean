/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.TwoEndedSpines
public import TopologyByExample.Theorems.TinyBundle009

/-!
# Pseudonormality and pseudocompactness with uncountable extent

The private ends of the two-ended cofinite spines form an uncountable
closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TwoEndedSpines

open FrontierMined TopologyByExample.TwoEndedSpines

/-- TBE-OP-11288. A pseudocompact pseudonormal space can have uncountable extent. -/
theorem triple138 : RankedTriple0138 :=
  ⟨Space, inferInstance, not_countableExtent_of_exists_closed_discrete_continuum_le
    closed_discrete_continuum, pseudocompact, pseudonormal⟩

end TopologyByExample.OpenProblems.Resolved.TwoEndedSpines
