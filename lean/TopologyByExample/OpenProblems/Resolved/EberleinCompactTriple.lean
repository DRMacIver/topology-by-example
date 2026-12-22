/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Completely normal Eberlein compacta

The Corson compact case applies since every Eberlein compactum is Corson compact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.EberleinCompactTriple

open CompactHausdorff

/-- The negative consistency direction of TBE-OP-4840. -/
public theorem not_op4840 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ FrontierMined.ChFrontier39NotHparAndT5AndEberlein := by
  rintro ⟨X, t, hc, ht, hn, hcn, he⟩
  have : CorsonCompactSpace X := eberleinCompact_corsonCompact
  exact hn (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

end TopologyByExample.OpenProblems.Resolved.EberleinCompactTriple
