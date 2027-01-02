/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.DihedralSpace.Space

/-!
# A compact space whose homeomorphisms are the maps `x ↦ ±x + k`

The space is `TopologyByExample.DihedralIntegers`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.DihedralSpace

open DihedralIntegers

/-- **A compact `T₁` space with a countable homeomorphism group containing elements of infinite
order, in which any two points are interchanged by a homeomorphism, and whose homeomorphism group is
not a topological group in the compact-open topology.** -/
public theorem op11558 : FrontierMined.HomeomorphismObstructionRowMUA11558 :=
  ⟨DihedralIntegers, inferInstance, inferInstance, inferInstance, not_torsionHomeomorphismGroup,
    not_compactOpenHomeoGroup, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.DihedralSpace
