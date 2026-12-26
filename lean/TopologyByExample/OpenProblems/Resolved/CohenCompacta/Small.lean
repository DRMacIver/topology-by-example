/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Model
import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Profiles
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Small compact Hausdorff spaces that fail sequential compactness

The Cohen model construction for TBE-OP-5935 uses binary branches as in §4 of
Alan Dow's *Set-Theoretic Update on Topology*. Its hereditarily separable compactum
witnesses TBE-OP-4836 and hence TBE-OP-4522.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.SmallCohenCompacta

open Forcing.SmallSplitting FrontierMined

/-- The Cohen compactum is hereditarily separable, has at most continuum many
points and fails sequential compactness. -/
public theorem op4836 (h : CohenHypothesis) :
    ChFrontier35CardLeCAndNotSeqCompactAndHsep := by
  obtain ⟨X, t, hc, h₂, hcard, hn, -, -, hs, -⟩ := op5935 h
  exact ⟨X, t, hc, h₂, hcard, hn, hs⟩

/-- The same space has countable tightness by hereditary separability. -/
public theorem op4522 (h : CohenHypothesis) :
    ChFrontier02CardLeCAndCountTightAndNotSeqCompact := by
  obtain ⟨X, t, hc, h₂, hcard, hn, hs⟩ := op4836 h
  exact ⟨X, t, hc, h₂, hcard, CompactHausdorff.hereditarilySeparable_countablyTight (h := hs), hn⟩

end TopologyByExample.OpenProblems.Resolved.SmallCohenCompacta
