/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactExtraction

/-!
# Excluding βℕ and injective convergent sequences

The closed points of the Kolmogorov quotient of an infinite compact subset
provide the required sequentially discrete witness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined CompactHausdorff

/-- Excluding βℕ and injective convergent sequences gives the same existence
question as excluding βℕ and imposing sequential discreteness. -/
public theorem op7214_iff_op7112 : Curated100Frontier7214 ↔ Curated100Frontier7112 := by
  constructor
  · rintro ⟨X, t, ha, hb, hn⟩
    obtain ⟨Y, t', f, hf, hc, hi, hs⟩ := exists_sequentiallyDiscrete_compact ha hn
    refine ⟨Y, t', hs, fun h ↦ infinite_univ (h.finite_of_isCompact _ isCompact_univ), ?_⟩
    rintro ⟨⟨g, hg⟩⟩
    exact hb ⟨⟨f ∘ g, hf.comp hg⟩⟩
  · rintro ⟨X, t, hs, ha, hb⟩
    exact ⟨X, t, ha, hb, sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Resolved
