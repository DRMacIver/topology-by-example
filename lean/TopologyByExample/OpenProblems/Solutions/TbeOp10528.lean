/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.KhalimskyOmegaOneNotMetacompact

/-!
# A locally relatively compact strongly connected space that is not metacompact (TBE-OP-10528)

The Khalimsky topology on `ω₁` is locally relatively compact and strongly connected but not
metacompact (`TopologyByExample.not_metacompactSpace_khalimskyOmegaOneOpen`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10528

/-- TBE-OP-10528 has a positive answer: the Khalimsky topology on `ω₁` is locally relatively
compact and strongly connected, but not metacompact. -/
theorem curated100Frontier10528 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10528 :=
  ⟨KhalimskyOmegaOneOpen, inferInstance, KhalimskyOmegaOneOpen.locallyRelativelyCompactSpace,
    KhalimskyOmegaOneOpen.stronglyConnectedSpace, not_metacompactSpace_khalimskyOmegaOneOpen⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10528
