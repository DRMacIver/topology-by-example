/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.Spaces.DuncanSpaceHomeomorphisms

/-!
# Compact-open inversion on Duncan's space

Toggling membership of finitely many positive integers preserves asymptotic density
and defines an involutive homeomorphism. A compact set bounds each coordinate, so deleting a
sufficiently long block far out in the sequence escapes the compact set while keeping
the point in a prescribed neighbourhood. The proof is
`TopologyByExample.DuncanSpace.not_compactOpenHomeoGroup`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5972

/-- TBE-OP-5972. The compact-open homeomorphism group of Duncan's space
fails to have continuous inversion. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupDuncanSpace :=
  DuncanSpace.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5972
