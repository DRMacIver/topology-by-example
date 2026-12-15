/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerMixed

/-!
# Mixed Classic Six profiles

The lower and upper gaps supply intermediate levels on opposite sides
of the continuum. Each profile below requires both kinds of intermediate
values in the displayed witnesses. CH rules out every listed rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace LargePower.Mixed

/-- The first part of the sorted list of mixed sums. -/
def firstRecipes : List SumRecipe := [
  ((.part 0, []), [.niem 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.niem 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.niem 0]),
  ((.apex 0, [.part 1]), [.niem 0]),
  ((.part 0, []), [.sig 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.sig 0]),
  ((.part 0, []), [.pr 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.pr 0]),
  ((.beth .niem1, [.part 0]), [.sig 0]),
  ((.beth .niem1, [.beth (.fortCantNext 0), .apex 0]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.dense 0]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 0]), [.sig 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.sig 0]),
  ((.apex 0, [.part 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.pr 0]),
  ((.apex 0, [.part 1]), [.pr 0]),
  ((.beth .niem1, [.beth (.punctNext 0), .apex 0]), [.sig 0]),
  ((.beth .niem1, [.apex 0, .part 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.dense 0]), [.sig 0]),
  ((.dense 0, [.part 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 0]), [.sig 0]),
  ((.dense 0, [.apex 0, .part 1]), [.sig 0]),
  ((.beth (.starFanNext 0), [.dense 0]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 1]), [.sig 0]),
  ((.apex 0, [.dense 1]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.apex 0, .dense 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 1]), [.sig 0]),
  ((.dense 0, [.apex 1, .part 2]), [.sig 0]),
  ((.beth .bernBetaN, [.dense 0]), [.sig 0]),
  ((.beth (.punctNext 0), [.apex 0, .dense 1]), [.sig 0]),
  ((.apex 0, [.dense 1, .part 2]), [.sig 0]),
  ((.beth (.sig0 1), [.part 0]), [.niem 0]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.niem 0]),
  ((.sig 0, [.part 1]), [.niem 0]),
  ((.sig 0, [.apex 1, .part 2]), [.niem 0]),
  ((.part 0, []), [.fort 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.fort 0]),
  ((.part 0, []), [.disc 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0]),
  ((.beth .niem1, [.part 0]), [.disc 0]),
  ((.beth .niem1, [.beth (.fortCantNext 0), .apex 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.dense 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 0]), [.disc 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.fort 0]),
  ((.apex 0, [.part 1]), [.fort 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0]),
  ((.apex 0, [.part 1]), [.disc 0]),
  ((.beth .niem1, [.beth (.punctNext 0), .apex 0]), [.disc 0]),
  ((.beth .niem1, [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.dense 0]), [.disc 0]),
  ((.dense 0, [.part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 0]), [.disc 0]),
  ((.dense 0, [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.starFanNext 0), [.dense 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 1]), [.disc 0]),
  ((.apex 0, [.dense 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.apex 0, .dense 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 1]), [.disc 0]),
  ((.dense 0, [.apex 1, .part 2]), [.disc 0]),
  ((.beth .bernBetaN, [.dense 0]), [.disc 0]),
  ((.beth (.punctNext 0), [.apex 0, .dense 1]), [.disc 0]),
  ((.apex 0, [.dense 1, .part 2]), [.disc 0]),
  ((.beth (.sig0 1), [.part 0]), [.fort 0]),
  ((.beth (.sig0 1), [.part 0]), [.disc 0]),
  ((.beth (.katDenseSubEq 1), [.part 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.kat 0]), [.disc 0]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.fort 0]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.katDenseSubEq 1), [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.kat 0]), [.disc 0]),
  ((.kat 0, [.part 1]), [.disc 0]),
  ((.kat 0, [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.sig0CantNext 1), [.kat 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.apex 0, .kat 1]), [.disc 0]),
  ((.beth (.punctNext 1), [.kat 0]), [.disc 0]),
  ((.kat 0, [.apex 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.apex 0, .kat 1]), [.disc 0]),
  ((.apex 0, [.kat 1, .part 2]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.kat 1, .wide 1]), [.disc 0]),
  ((.sig 0, [.part 1]), [.fort 0]),
  ((.sig 0, [.part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 0]), [.disc 0]),
  ((.tail 0, [.part 1]), [.disc 0]),
  ((.beth .niem1, [.sig 0, .part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.kat 1, .wide 1]), [.disc 0]),
  ((.kat 1, [.wide 1, .part 2]), [.disc 0]),
  ((.sig 0, [.kat 0, .part 1]), [.disc 0]),
  ((.tail 0, [.kat 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 0, .kat 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .kat 1]), [.disc 0]),
  ((.sig 0, [.apex 1, .part 2]), [.fort 0]),
  ((.sig 0, [.apex 1, .part 2]), [.disc 0]),
  ((.tail 0, [.apex 1, .part 2]), [.disc 0]),
  ((.sig 0, [.kat 0, .apex 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 0, .kat 1]), [.disc 0]),
  ((.tail 0, [.kat 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .kat 1]), [.disc 0]),
  ((.sig 0, [.kat 1, .part 2]), [.disc 0]),
  ((.sig 0, [.kat 1, .apex 1, .part 2]), [.disc 0]),
  ((.beth (.sig0CantNext 1), [.sig 0, .kat 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .apex 1, .kat 2]), [.disc 0]),
  ((.beth (.punctNext 1), [.sig 0, .kat 1]), [.disc 0]),
  ((.sig 0, [.kat 1, .apex 2, .part 3]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .apex 1, .kat 2]), [.disc 0])
]

/-- The second part of the sorted list of mixed sums. -/
def lastRecipes : List SumRecipe := [
  ((.sig 0, [.apex 1, .kat 2, .part 3]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .wide 1]), [.disc 0]),
  ((.kat 0, [.wide 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.kat 0, .wide 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 1, .kat 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .wide 1]), [.disc 0]),
  ((.sig 0, [.wide 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.kat 0, .wide 1]), [.disc 0]),
  ((.kat 0, [.wide 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 1]), [.disc 0]),
  ((.tail 1, [.part 2]), [.disc 0]),
  ((.sig 1, [.kat 0, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 1, .kat 1]), [.disc 0]),
  ((.tail 1, [.kat 1, .part 2]), [.disc 0]),
  ((.tail 1, [.kat 2]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 1, .kat 2]), [.disc 0]),
  ((.tail 1, [.apex 2, .part 3]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 1, .kat 2]), [.disc 0]),
  ((.tail 1, [.kat 2, .part 3]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 1, .kat 0, .wide 2]), [.disc 0]),
  ((.sig 0, [.kat 1, .wide 2]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .kat 1, .wide 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 1, .kat 0, .wide 2]), [.disc 0]),
  ((.sig 1, [.kat 0, .wide 2, .part 3]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .kat 1, .wide 2]), [.disc 0]),
  ((.sig 0, [.kat 1, .wide 2, .part 3]), [.disc 0]),
  ((.beth (.fort 1), [.part 0]), [.disc 0]),
  ((.beth (.fort 1), [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.fort 1), [.sig 0, .part 1]), [.disc 0]),
  ((.beth (.fort 1), [.sig 0, .apex 1, .part 2]), [.disc 0]),
  ((.fort 0, [.part 1]), [.disc 0]),
  ((.fort 0, [.apex 1, .part 2]), [.disc 0]),
  ((.sig 1, [.fort 0, .part 2]), [.disc 0]),
  ((.sig 1, [.fort 0, .apex 2, .part 3]), [.disc 0]),
  ((.part 0, []), [.sig 0, .niem 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.sig 0, .niem 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.sig 0, .niem 1]),
  ((.apex 0, [.part 1]), [.sig 0, .niem 1]),
  ((.part 0, []), [.sig 1, .niem 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.sig 1, .niem 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.sig 1, .niem 0]),
  ((.apex 0, [.part 1]), [.sig 1, .niem 0]),
  ((.part 0, []), [.disc 0, .niem 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .niem 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .niem 1]),
  ((.apex 0, [.part 1]), [.disc 0, .niem 1]),
  ((.part 0, []), [.fort 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.fort 0, .sig 1]),
  ((.part 0, []), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .sig 1]),
  ((.part 0, []), [.disc 0, .pr 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .pr 1]),
  ((.beth .niem1, [.part 0]), [.disc 0, .sig 1]),
  ((.beth .niem1, [.beth (.fortCantNext 0), .apex 0]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.dense 0]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 0]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.fort 0, .sig 1]),
  ((.apex 0, [.part 1]), [.fort 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .sig 1]),
  ((.apex 0, [.part 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .pr 1]),
  ((.apex 0, [.part 1]), [.disc 0, .pr 1]),
  ((.beth .niem1, [.beth (.punctNext 0), .apex 0]), [.disc 0, .sig 1]),
  ((.beth .niem1, [.apex 0, .part 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.dense 0]), [.disc 0, .sig 1]),
  ((.dense 0, [.part 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.dense 0, .apex 0]), [.disc 0, .sig 1]),
  ((.dense 0, [.apex 0, .part 1]), [.disc 0, .sig 1]),
  ((.beth (.starFanNext 0), [.dense 0]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 1]), [.disc 0, .sig 1]),
  ((.apex 0, [.dense 1]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.apex 0, .dense 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.dense 0, .apex 1]), [.disc 0, .sig 1]),
  ((.dense 0, [.apex 1, .part 2]), [.disc 0, .sig 1]),
  ((.beth .bernBetaN, [.dense 0]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0, .dense 1]), [.disc 0, .sig 1]),
  ((.apex 0, [.dense 1, .part 2]), [.disc 0, .sig 1]),
  ((.beth (.sig0 1), [.part 0]), [.disc 0, .niem 1]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.disc 0, .niem 1]),
  ((.sig 0, [.part 1]), [.disc 0, .niem 1]),
  ((.sig 0, [.apex 1, .part 2]), [.disc 0, .niem 1]),
  ((.part 0, []), [.disc 0, .fort 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .fort 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .fort 1]),
  ((.apex 0, [.part 1]), [.disc 0, .fort 1]),
  ((.beth (.sig0 1), [.part 0]), [.disc 0, .fort 1]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.disc 0, .fort 1]),
  ((.sig 0, [.part 1]), [.disc 0, .fort 1]),
  ((.sig 0, [.apex 1, .part 2]), [.disc 0, .fort 1]),
  ((.part 0, []), [.disc 0, .sig 1, .niem 2]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .sig 1, .niem 2]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .sig 1, .niem 2]),
  ((.apex 0, [.part 1]), [.disc 0, .sig 1, .niem 2]),
  ((.part 0, []), [.disc 0, .sig 2, .niem 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .sig 2, .niem 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .sig 2, .niem 1]),
  ((.apex 0, [.part 1]), [.disc 0, .sig 2, .niem 1]),
  ((.part 0, []), [.disc 0, .fort 1, .sig 2]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .fort 1, .sig 2]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .fort 1, .sig 2]),
  ((.apex 0, [.part 1]), [.disc 0, .fort 1, .sig 2])
]

/-- Disjoint sums using the two intermediate ranges. -/
def recipes : List SumRecipe := firstRecipes ++ lastRecipes

end LargePower.Mixed

/-- Profiles realised with both gaps present. -/
def mixedPowerRanks : List Rank8 := LargePower.Mixed.recipes.map LargePower.Mixed.rank

/-- The 207 profiles are strictly ordered by key and all contradict the CH rule. -/
theorem mixedPowerRanks_summary :
    mixedPowerRanks.length = 207 ∧ isStrictlySorted (mixedPowerRanks.map Rank8.key) = true ∧
      mixedPowerRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem mixedPowerRanks_length : mixedPowerRanks.length = 207 :=
  mixedPowerRanks_summary.1

theorem mixedPowerRanks_nodup : mixedPowerRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key mixedPowerRanks mixedPowerRanks_summary.2.1

theorem mixedPowerRanks_not_ch {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    r.isChRule = false := by
  simpa using List.all_eq_true.mp mixedPowerRanks_summary.2.2 r hr

/-- The same hypotheses suffice for every listed rank. -/
theorem mixedPowerRanks_realised (h : LargePower.MixedHyp) {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨p, -, rfl⟩ := List.mem_map.mp hr
  exact LargePower.Mixed.rank_realised h p

/-- Every listed profile has opposite outcomes under the two hypotheses. -/
theorem strict_independence_mixedPowerRanks {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    (LargePower.MixedHyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ mixedPowerRanks_realised h hr,
    fun h X _ _ _ ↦ gapProfile_not_realised_of_ch h (mixedPowerRanks_not_ch hr) X⟩

assert_standard_axioms mixedPowerRanks_realised
assert_standard_axioms strict_independence_mixedPowerRanks

end TopologyByExample.Cardinals
