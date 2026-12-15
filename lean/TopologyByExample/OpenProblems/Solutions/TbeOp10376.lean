/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CocompactRat

/-!
# A homogeneous compact space that is not core-compact (TBE-OP-10376)

The rationals with the cocompact-complement topology (`TopologyByExample.CocompactRat`) are
homogeneous and compact, hence weakly locally compact, but not core-compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10376

/-- `Curated100Frontier10376` holds: the rationals with the cocompact-complement topology are
homogeneous and compact (so weakly locally compact) but not core-compact. -/
theorem curated100Frontier10376 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10376 :=
  ⟨CocompactRat, inferInstance, CocompactRat.homogeneousSpace, inferInstance,
    CocompactRat.not_coreCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10376
