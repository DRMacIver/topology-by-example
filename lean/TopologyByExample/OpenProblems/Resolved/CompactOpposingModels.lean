/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Theorems.CompactSequenceClosure

/-!
# Opposing models for two compact Hausdorff existence questions

The sequence-closure argument in Model 12 applies to every completely normal
compactum. Under MA(ℵ₁), Szentmiklóssy's theorem applies to every hereditarily
separable compactum. These give the opposite sides to the diamond examples.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompactOpposingModels

open FrontierMined CompactHausdorff

/-- Model 12 excludes completely normal nonsequentially compact witnesses to TBE-OP-1343. -/
public theorem not_op1343 (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ ChZfcBoundary05NotSeqCompactAndT5 := by
  rintro ⟨X, t, hc, ht, hn, hcn⟩
  exact hn (seqCompact_of_pfa_tower_coloring h.1 h.2.1 h.2.2)

/-- MA(ℵ₁) rules out the failure of perfect normality in TBE-OP-4997. -/
public theorem not_op4997 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    ¬ CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable := by
  rintro ⟨X, t, hc, hs, hn, ht⟩
  exact hn (maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal h)

end TopologyByExample.OpenProblems.Resolved.CompactOpposingModels
