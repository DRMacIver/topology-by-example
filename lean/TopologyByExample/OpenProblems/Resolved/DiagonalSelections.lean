/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.DoubledRationalDiagonal

/-!
# A k-Rothberger space with a Gδ diagonal

The line with doubled rationals fails metacompactness despite these
two properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.DiagonalSelections

open FrontierMined

/-- TBE-OP-11416. A Gδ diagonal and the k-Rothberger property do not imply
metacompactness. -/
public theorem doubled : RankedTriple0665 :=
  ⟨LineWithDoubledRationals, inferInstance, LineWithDoubledRationals.isGδ_diagonal,
    LineWithDoubledRationals.kRothberger, LineWithDoubledRationals.not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Resolved.DiagonalSelections
