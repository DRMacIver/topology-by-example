/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.IndependentSums
public import TopologyByExample.Cardinals.LargePowerMixedRecipes
public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.GapSums
public import TopologyByExample.Cardinals.RankedCubeWitness
public import TopologyByExample.Cardinals.BranchSums
public import TopologyByExample.Cardinals.SuccessorGaps
public import TopologyByExample.Cardinals.LargeContinuumWitness

/-!
# Classic Six profiles separated by hypotheses on the continuum

The same two hypotheses separate realisation from non-realisation for
all seven families of profiles. Merging the increasing lists of keys lets
a single strict-order check certify that no profile is repeated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Merge by recursion on a comparison budget so kernel reduction sees
each step directly. If the budget runs out, keep all remaining keys. -/
private def mergeKeys : Nat → List Nat → List Nat → List Nat
  | 0, xs, ys => xs ++ ys
  | _ + 1, [], ys => ys
  | _ + 1, x :: xs, [] => x :: xs
  | n + 1, x :: xs, y :: ys =>
    if x ≤ y then x :: mergeKeys n xs (y :: ys) else y :: mergeKeys n (x :: xs) ys

/-- The merge preserves multiplicities for every budget. -/
private theorem mergeKeys_perm (n : Nat) (xs ys : List Nat) :
    (mergeKeys n xs ys).Perm (xs ++ ys) := by
  induction n generalizing xs ys with
  | zero => exact List.Perm.refl _
  | succ n ih =>
    cases xs with
    | nil => exact List.Perm.refl _
    | cons x xs =>
      cases ys with
      | nil => simp [mergeKeys]
      | cons y ys =>
        rw [mergeKeys]
        split
        · exact (ih xs (y :: ys)).cons x
        · exact List.perm_cons_append_cons y (ih (x :: xs) ys)

/-- Replacing concatenation by repeated merging preserves every occurrence. -/
private theorem mergeLists_perm (n : Nat) (xss : List (List Nat)) :
    (xss.foldr (mergeKeys n) []).Perm xss.flatten := by
  induction xss with
  | nil => exact List.Perm.refl _
  | cons xs xss ih => exact (mergeKeys_perm n xs _).trans (ih.append_left xs)

/-- Profiles with at least one level strictly between ℵ₀ and the continuum. -/
def gapRanks : List Rank8 :=
  [condWitnessRanks, gapSums, RankedCube.gaps, branchGaps,
    successorGaps, topGaps, IndependentCube.gaps].flatten

private theorem mem_gapRanks {r : Rank8} :
    r ∈ gapRanks ↔ r ∈ condWitnessRanks ∨ r ∈ gapSums ∨ r ∈ RankedCube.gaps ∨
      r ∈ branchGaps ∨ r ∈ successorGaps ∨ r ∈ topGaps ∨ r ∈ IndependentCube.gaps := by
  simp only [gapRanks, List.flatten_cons, List.flatten_nil, List.append_nil, List.mem_append]

/-- Number of profiles from the seven lists. -/
theorem gapRanks_length : gapRanks.length = 1012 := by
  have he : IndependentCube.gaps.length = 2 := by decide
  have hc : RankedCube.gaps.length = 9 := by decide
  simp only [gapRanks, List.flatten_cons, List.flatten_nil, List.append_nil, List.length_append,
    condWitnessRanks_length, gapSums_length, hc, branchGaps_length, successorGaps_length,
    topGaps_length, he]

/-- The additional profiles with two gaps are distinct from all the earlier ones. -/
theorem mixed_append_gapRanks_nodup : (mixedPowerRanks ++ gapRanks).Nodup := by
  apply List.Nodup.of_map Rank8.key
  rw [gapRanks, ← List.flatten_cons, List.map_flatten]
  apply (mergeLists_perm 1219 _).nodup
  apply nodup_of_isStrictlySorted
  decide +kernel

/-- Every profile occurs just once in the combined list. -/
theorem gapRanks_nodup : gapRanks.Nodup :=
  (List.nodup_append.mp mixed_append_gapRanks_nodup).2.1

/-- The 677 gap witnesses and the 277 additional sums give 954 distinct profiles. -/
theorem condWitnessRanks_append_gapSums_nodup : (condWitnessRanks ++ gapSums).Nodup := by
  apply List.Nodup.of_append_left
    (l₂ := [RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps].flatten)
  rw [List.append_assoc]
  exact gapRanks_nodup

/-- Every member has a rank strictly between the first rank and that of the continuum. -/
theorem gapRanks_not_ch {r : Rank8} (hr : r ∈ gapRanks) : r.isChRule = false := by
  rcases mem_gapRanks.mp hr with hr | hr | hr | hr | hr | hr | hr
  · simpa using List.all_eq_true.mp condWitnessRanks_summary.2.2 r hr
  · exact gapSums_not_ch hr
  · have h : RankedCube.gaps.all (fun r ↦ !r.isChRule) = true := by decide +kernel
    simpa using List.all_eq_true.mp h r hr
  · exact branchGaps_not_ch hr
  · exact successorGaps_not_ch hr
  · exact topGaps_not_ch hr
  · have h : IndependentCube.gaps.all (fun r ↦ !r.isChRule) = true := by decide +kernel
    simpa using List.all_eq_true.mp h r hr

/-- All the profiles occur among infinite Hausdorff spaces when the continuum is large. -/
theorem gapRanks_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gapRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases mem_gapRanks.mp hr with hr | hr | hr | hr | hr | hr | hr
  · exact condWitnessRanks_realised h hr
  · exact gapSums_realised h hr
  · exact RankedCube.gaps_realised h hr
  · exact branchGaps_realised h hr
  · exact successorGaps_realised h hr
  · exact topGaps_realised h hr
  · exact IndependentCube.gaps_realised h hr

/-- The two consistent hypotheses give opposite answers for every profile in the list. -/
theorem strict_independence_gapRanks {r : Rank8} (hr : r ∈ gapRanks) :
    (aleph.{0} 6 < (𝔠 : Cardinal.{0}) →
      ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 →
      ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
        denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ gapRanks_realised h hr,
    fun hCH X _ _ _ ↦ gapProfile_not_realised_of_ch hCH (gapRanks_not_ch hr) X⟩

assert_standard_axioms gapRanks_length
assert_standard_axioms gapRanks_nodup
assert_standard_axioms strict_independence_gapRanks

end TopologyByExample.Cardinals
