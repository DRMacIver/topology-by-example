/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.FrechetCWBaire

/-!
# Fréchet–Urysohn CW-complexes are Baire spaces (TBE-OP-10875)

Every Fréchet–Urysohn CW-complex is a Baire space (`TopologyByExample.FrechetCWBaire.baireSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10875

/-- TBE-OP-10875 has a negative answer: every Fréchet–Urysohn CW-complex is a Baire space. -/
theorem not_curated100Frontier10875 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10875 := by
  rintro ⟨X, _, hcw, hf, hb⟩
  exact hb (FrechetCWBaire.baireSpace (X := X))

end TopologyByExample.OpenProblems.Solutions.TbeOp10875
