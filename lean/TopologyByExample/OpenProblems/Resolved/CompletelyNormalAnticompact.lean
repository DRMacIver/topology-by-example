/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.CompactSequenceClosure
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact

/-!
# Compact subsets of completely normal sequentially discrete spaces

Under the hypotheses of Model 12, each such subset is sequentially compact
and sequentially discrete, hence finite.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompletelyNormalAnticompact

/-- Model 12 excludes the counterexample of TBE-OP-8693. -/
public theorem not_op8693 (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ FrontierMined.Curated100Frontier8693 := by
  rintro ⟨X, t, hn, hd, ha⟩
  have : T1Space X := SequentiallyDiscreteSpace.t1Space
  apply ha
  refine ⟨fun K hK ↦ ?_⟩
  have := isCompact_iff_compactSpace.mp hK
  have := SequentiallyDiscreteSpace.subtype K
  have := CompactHausdorff.seqCompact_of_pfa_tower_coloring (X := K) h.1 h.2.1 h.2.2
  exact Set.finite_coe_iff.mp SequentiallyDiscreteSpace.finite

end TopologyByExample.OpenProblems.Resolved.CompletelyNormalAnticompact
