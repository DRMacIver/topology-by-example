/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.SingleFan

/-!
# Single selections of compact covers and relative compactness

Diamond gives a fan whose isolated points form a relatively compact
set too large for any countable family of compact subsets to cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.SingleFan

open FrontierMined OrdinalCombinatorics TopologyByExample.Coloured

/-- TBE-OP-11303. Under diamond the k-Rothberger property and σ-relative
compactness together need not imply σ-compactness. -/
theorem triple190 (h : Diamond) : RankedTriple0190 :=
  ⟨Single.Space h, inferInstance, Single.kRothberger, not_sigmaCompact, sigmaRelative⟩

end TopologyByExample.OpenProblems.Resolved.SingleFan
