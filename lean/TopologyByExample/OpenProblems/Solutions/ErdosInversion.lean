/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.Spaces.CompleteErdosHomeomorphisms

/-!
# Compact-open inversion on the two Erdős spaces

Ordinary Erdős space is homogeneous by translation and meagre in itself. For complete
Erdős space it suffices to find one orbit escaping compact sets in every neighbourhood.
The proofs are `TopologyByExample.ErdosSpace.not_compactOpenHomeoGroup` and
`TopologyByExample.CompleteErdos.not_compactOpenHomeoGroup`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ErdosInversion

open CompactOpenQuestions

/-- TBE-OP-5974. Inversion fails on the homeomorphisms of rational Erdős space. -/
public theorem op5974 : ¬ CompactOpenGroupErdosSpace :=
  ErdosSpace.not_compactOpenHomeoGroup

/-- TBE-OP-5964. Inversion also fails on the homeomorphisms of complete Erdős space. -/
public theorem op5964 : ¬ CompactOpenGroupCompleteErdosSpace :=
  CompleteErdos.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.ErdosInversion
