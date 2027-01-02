/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.TamePieces.Square

/-!
# The square of a space with piecewise translations

The square of the coarse punctured Cantor group answers a question on spaces with periodic
homeomorphisms. The space is studied in `Spaces.TamePieces.Square`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.

Reorganised as a thin adapter to the library by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.TamePieces

open TopologyByExample.TamePieces

/-- **TBE-OP-11650.** There is a homogeneous T₀ space with uncountably many homeomorphisms, all of
them periodic and with fixed points, that is not doubly transitive. -/
public theorem op11650 : FrontierMined.HomeomorphismObstructionRowMUA11650 :=
  ⟨Q, inferInstance, inferInstance, not_countableHomeomorphismGroup_Q, inferInstance,
    inferInstance, not_two_Q, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.TamePieces
