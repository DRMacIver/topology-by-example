/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# TBE-OP-6007 and TBE-OP-6008

The homeomorphism groups of Rudin's Dowker space and of its realcompactification are not
topological groups in the compact-open topology. The construction and proof are in
`TopologyByExample.Spaces.RudinBoxHomeomorphisms`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RudinCompactOpen

/-- TBE-OP-6007: the compact-open homeomorphism group of Rudin's Dowker space is not a
topological group. -/
theorem dowker_disproved : ¬ CompactOpenQuestions.CompactOpenGroupRudinDowkerSpace :=
  RudinDowker.not_compactOpenHomeoGroup

/-- TBE-OP-6008: the compact-open homeomorphism group of Rudin's realcompactification is not a
topological group. -/
theorem realcompactification_disproved :
    ¬ CompactOpenQuestions.CompactOpenGroupRudinRealcompactification :=
  RudinRealcompactification.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.RudinCompactOpen
