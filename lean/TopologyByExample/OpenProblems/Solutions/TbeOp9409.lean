/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.PositiveDispersionCantor

/-!
# TBE-OP-9409

TBE-OP-9409 has a positive answer: the part of positive height of `CompactDispersionCantor` has a
dispersion point, is σ-compact and weakly locally compact, and is not pseudocompact. The proof uses
`TopologyByExample.Spaces.PositiveDispersionCantor`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9409

/-- TBE-OP-9409 has a positive answer: the part of positive height of `CompactDispersionCantor`
has a dispersion point, is σ-compact and weakly locally compact, and is not pseudocompact. -/
theorem curated100Frontier9409 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9409 :=
  ⟨PositiveDispersionCantor, inferInstance, PositiveDispersionCantor.hasDispersionPoint,
    ⟨PositiveDispersionCantor.sigmaCompactSpace,
      PositiveDispersionCantor.weaklyLocallyCompactSpace⟩,
    PositiveDispersionCantor.notPseudocompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9409
