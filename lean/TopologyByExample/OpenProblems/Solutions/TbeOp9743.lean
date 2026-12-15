/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen

/-!
# The Khalimsky topology on `ω₁` is not `σ`-compact (TBE-OP-9743)

The Khalimsky topology on the countable ordinals is locally relatively compact and strongly
connected (it is connected, locally connected and scattered), and it is not Lindelöf, hence not
`σ`-compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9743

/-- The Khalimsky topology on `ω₁` is not `σ`-compact. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace KhalimskyOmegaOneOpen := fun _ ↦
  KhalimskyOmegaOneOpen.not_lindelofSpace inferInstance

/-- `TBE-OP-9743`: there is a locally relatively compact, strongly connected space that is not
`σ`-compact. -/
theorem curated100Frontier9743 : OpenProblems.FrontierMined.Curated100Frontier9743 :=
  ⟨KhalimskyOmegaOneOpen, inferInstance,
    KhalimskyOmegaOneOpen.locallyRelativelyCompactSpace,
    KhalimskyOmegaOneOpen.stronglyConnectedSpace, not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9743
