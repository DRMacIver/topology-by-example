/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.Theorems.HomogeneousCurves

/-!
# The homogeneous contractible curve question

TBE-OP-5499 asks for a homogeneous contractible Polish space of covering dimension
at most one without an embedding into the real line. Every such space embeds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved



open FrontierMined in
/-- TBE-OP-5499 has a negative answer. -/
theorem not_homogeneous_contractible_curve_off_line :
    ¬ PolishSpacesRowMUA4x148ContractibleAndHomogeneousAndNotEmbeddableInRealLiH2D28B0 := by
  rintro ⟨X, _, _, _, _, hn, _, _⟩
  exact hn PolishSpaces.embeddableInRealLine_of_contractible_dimAtMostOne

end TopologyByExample.OpenProblems.Resolved
