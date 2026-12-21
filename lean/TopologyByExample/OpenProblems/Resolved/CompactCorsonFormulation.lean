/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Resolved.CompactStarEquivalences

/-!
# The completely normal Corson question

Corson compactness already includes the compact Hausdorff hypotheses of the
three-property question, so the same enlargement by summands applies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.CompactCorsonFormulation

/-- TBE-OP-11104 is equivalent to the large disconnected profile TBE-OP-5798. -/
public theorem op11104_iff_op5798 :
    FrontierMined.Curated100Frontier11104 ↔
      CompactProfiles.CompactProfile0000000011111100010000000010 := by
  rw [← CompactStarEquivalences.op4813_iff_op5798]
  constructor
  · rintro ⟨X, t, hcn, hcor, hn⟩
    exact ⟨X, t, hcor.out.1, hcor.out.2.1, hn, hcn, hcor⟩
  · rintro ⟨X, t, -, -, hn, hcn, hcor⟩
    exact ⟨X, t, hcn, hcor, hn⟩

end TopologyByExample.OpenProblems.Resolved.CompactCorsonFormulation
