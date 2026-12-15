/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BanachCategory
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Second-category topological groups are Baire (TBE-OP-10913)

A space admitting a topological group structure is homogeneous (left translations are
homeomorphisms), and by the Banach category theorem a homogeneous space of the second category
is a Baire space. Hence the answer to TBE-OP-10913 is negative.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10913

/-- TBE-OP-10913 has a negative answer: a topological group of the second category is a Baire
space. -/
theorem not_curated100Frontier10913 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10913 := by
  rintro ⟨X, _, ⟨⟨G, hG⟩⟩, hSec, hNB⟩
  have : HomogeneousSpace X :=
    ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩
  exact hNB (homogeneous_not_isMeagre_univ_baireSpace hSec)

end TopologyByExample.OpenProblems.Solutions.TbeOp10913
