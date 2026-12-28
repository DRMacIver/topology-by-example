/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Spaces.PseudoArcDiagonal

/-!
# Lysko's question on the pseudo-arc square

A retraction onto the diagonal gives a continuous idempotent binary
operation on the pseudo-arc, hence a projection by the local winding
obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- Affirmative answer to TBE-OP-1630. -/
theorem lysko : Opit2Ch18To37.LyskoPseudoArcSquareRetractionOntoDiagonalTrivial :=
  fun _ hr hd hi => PseudoArcConstruction.diagonal_retraction hr hd hi

end TopologyByExample.OpenProblems.Resolved
