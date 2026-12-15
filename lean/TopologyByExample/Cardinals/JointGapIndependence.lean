/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Cardinals.CoreCoverage
public import TopologyByExample.Cardinals.GapUnion

/-!
# Opposite answers under certified hypotheses for 1010 profiles

The same pair of hypotheses works for every member of `gapRanks`. Under
ℵ_ω ≤ 𝔠 each has an infinite Hausdorff witness. Under CH none does.

Each hypothesis has a closed first-order sentence, a proof of its
equivalence to that hypothesis in the ambient universe of sets, and a
countable transitive model of ZFC satisfying the sentence. The implications
for realisation are Lean theorems. The package `SplitByConsistentHypotheses`
makes no assertion of first-order independence for a sentence expressing
realisation itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing

namespace TopologyByExample.Cardinals.Coverage

/-- The two certified hypotheses give opposite answers for this profile. -/
def gapRank_split {r : Rank8} (hr : r ∈ gapRanks) :
    SplitByConsistentHypotheses (Realised r) where
  pos := aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})
  neg := (𝔠 : Cardinal.{0}) = aleph 1
  posConsistent := continuumGeAlephOmegaIndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos h := gapRanks_realised (lt_of_lt_of_le
    (aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 6)) h) hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, hrank⟩
    exact (strict_independence_gapRanks hr).2 h X hrank

/-- The entire list is realised under one hypothesis and omitted under the other. -/
theorem gapRanks_all_or_none :
    (aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}) → ∀ r ∈ gapRanks, Realised r) ∧
      ((𝔠 : Cardinal.{0}) = aleph 1 → ∀ r ∈ gapRanks, ¬ Realised r) :=
  ⟨fun h _ hr ↦ (gapRank_split hr).of_pos h, fun h _ hr ↦ (gapRank_split hr).not_of_neg h⟩

assert_standard_axioms gapRank_split
assert_standard_axioms gapRanks_all_or_none

end TopologyByExample.Cardinals.Coverage
