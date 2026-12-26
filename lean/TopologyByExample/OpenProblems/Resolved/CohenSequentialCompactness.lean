/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Model
import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Profiles
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Small compact Hausdorff spaces which fail sequential compactness

The binary branch space for TBE-OP-5935 in the Cohen model witnesses TBE-OP-4836.
Hereditary separability gives countable tightness, so it also witnesses TBE-OP-4522.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined Forcing.SmallSplitting

/-- The positive consistency direction of TBE-OP-4836. -/
public theorem hereditarilySeparable_not_seqCompact_of_cohen (h : CohenHypothesis) :
    ChFrontier35CardLeCAndNotSeqCompactAndHsep := by
  obtain ⟨X, t, hc, ht, hx, hn, -, -, hs, -⟩ := op5935 h
  exact ⟨X, t, hc, ht, hx, hn, hs⟩

/-- The positive consistency direction of TBE-OP-4522. -/
public theorem countablyTight_not_seqCompact_of_cohen (h : CohenHypothesis) :
    ChFrontier02CardLeCAndCountTightAndNotSeqCompact := by
  obtain ⟨X, t, hc, ht, hx, hn, hs⟩ := hereditarilySeparable_not_seqCompact_of_cohen h
  exact ⟨X, t, hc, ht, hx, CompactHausdorff.hereditarilySeparable_countablyTight, hn⟩

end TopologyByExample.OpenProblems.Resolved
