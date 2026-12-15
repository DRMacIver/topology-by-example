/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.CompactOpen

/-!
# Compact-open inversion on the CDH scale space

The space is closed under finite changes of the coordinates of a sequence of natural numbers.
A neighbourhood fixes only an initial segment, whereas a compact set bounds each coordinate.
Changing one later coordinate gives the required escape from any compact test. The proof is
`TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_compactOpenHomeoGroup`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5975

/-- TBE-OP-5975. Compact-open inversion fails on this non-Polish CDH metric space. -/
public theorem disproved :
    ¬ CompactOpenQuestions.CompactOpenGroupFitzpatrickZhouCdhNonPolishMetric :=
  OpenProblemLiteratureSpaces.fitzpatrickZhou_not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5975
