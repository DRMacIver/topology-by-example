/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.BernsteinMichaelLine

/-!
# A Lindelöf submetrizable space without the countable chain condition (TBE-OP-11044)

The real line with the points of a Bernstein set made isolated
(`TopologyByExample.BernsteinMichaelLine.Pt`) is Lindelöf and submetrizable, and its uncountably
many isolated points violate the countable chain condition.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11044

/-- TBE-OP-11044: there is a Lindelöf submetrizable space that does not satisfy the countable
chain condition. -/
theorem curated100Frontier11044 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11044 :=
  ⟨BernsteinMichaelLine.Pt, inferInstance, BernsteinMichaelLine.lindelofSpace,
    BernsteinMichaelLine.submetrizableSpace, BernsteinMichaelLine.not_ccc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11044
