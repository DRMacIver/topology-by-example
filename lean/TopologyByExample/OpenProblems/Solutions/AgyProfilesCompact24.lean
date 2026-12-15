/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.OpenProblems.CompactProfiles
import all TopologyByExample.OpenProblems.Solutions.LargeSequentialProfiles

/-!
# Consistent existence under `◇` for large sequentially compact Hausdorff spaces

David R. MacIver's `LargeSequentialProfiles.twenty` and
`LargeSequentialProfiles.four` realize the rows under Jensen's diamond principle.
The two lemmas below read the individual positive and negative coordinates
from these rows. This supplies witnesses for twenty catalogue statements with
cardinality above the continuum, weight at most the continuum, countable
tightness and sequential compactness. The remaining four profiles are the
subjects of separate equivalence proofs.

The positive direction uses `diamondIndependentOfZFC`. The PFA exclusions use
consistency relative to a supercompact cardinal.

Antigravity (Gemini 4 Neon) wrote these proofs under Evgenii Pavlov's direction.
Codex (GPT-6) selected the unclaimed statements and edited the documentation.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesCompact24

open TopologyByExample TopologyByExample.OpenProblems.CompactProfiles
open TopologyByExample.OpenProblems.Solutions.LargeSequentialProfiles
open TopologyByExample.Slices.CompactHausdorff.Witnesses

private theorem prop_of_row {X : Type} [TopologicalSpace X] {w : ℕ}
    (hrow : studyRow X = fun i : Fin 28 ↦ w.testBit i.val) (j : Fin 28)
    (hb : w.testBit j.val = true) : studyProperty X j :=
  @of_decide_eq_true (studyProperty X j) (Classical.propDecidable _) ((congrFun hrow j).trans hb)

private theorem not_prop_of_row {X : Type} [TopologicalSpace X] {w : ℕ}
    (hrow : studyRow X = fun i : Fin 28 ↦ w.testBit i.val) (j : Fin 28)
    (hb : w.testBit j.val = false) : ¬ studyProperty X j :=
  @of_decide_eq_false (studyProperty X j) (Classical.propDecidable _) ((congrFun hrow j).trans hb)

/-- TBE-OP-5808: under `◇`, `CompactProfile0001000000101100000000000000` is realized. -/
theorem op5808 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100000000000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).1.2.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨3, by decide⟩ rfl,
    not_prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    not_prop_of_row hrow ⟨17, by decide⟩ rfl,
    not_prop_of_row hrow ⟨20, by decide⟩ rfl,
    not_prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5810: under `◇`, `CompactProfile0001000000101100000010000000` is realized. -/
theorem op5810 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100000010000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).1.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨3, by decide⟩ rfl,
    not_prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    not_prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨20, by decide⟩ rfl⟩

/-- TBE-OP-5811: under `◇`, `CompactProfile0001000000101100010000000000` is realized. -/
theorem op5811 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100010000000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).1.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨3, by decide⟩ rfl,
    not_prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    not_prop_of_row hrow ⟨20, by decide⟩ rfl,
    not_prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5812: under `◇`, `CompactProfile0001000000101100010000000001` is realized. -/
theorem op5812 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100010000000001 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.four d).1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨3, by decide⟩ rfl,
    not_prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5813: under `◇`, `CompactProfile0001000000101100010010000000` is realized. -/
theorem op5813 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100010010000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).1.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨3, by decide⟩ rfl,
    not_prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨20, by decide⟩ rfl⟩

/-- TBE-OP-5826: under `◇`, `CompactProfile0001001000101100000000000000` is realized. -/
theorem op5826 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100000000000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.1.2.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    not_prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    not_prop_of_row hrow ⟨17, by decide⟩ rfl,
    not_prop_of_row hrow ⟨20, by decide⟩ rfl,
    not_prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5828: under `◇`, `CompactProfile0001001000101100000010000000` is realized. -/
theorem op5828 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100000010000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.1.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    not_prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    not_prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨20, by decide⟩ rfl⟩

/-- TBE-OP-5829: under `◇`, `CompactProfile0001001000101100010000000000` is realized. -/
theorem op5829 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100010000000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.1.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    not_prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    not_prop_of_row hrow ⟨20, by decide⟩ rfl,
    not_prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5830: under `◇`, `CompactProfile0001001000101100010000000001` is realized. -/
theorem op5830 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100010000000001 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.four d).2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    not_prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5831: under `◇`, `CompactProfile0001001000101100010010000000` is realized. -/
theorem op5831 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100010010000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.1.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    not_prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨6, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨20, by decide⟩ rfl⟩

/-- TBE-OP-5844: under `◇`, `CompactProfile0001011000101100000000000000` is realized. -/
theorem op5844 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100000000000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.2.1.2.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    not_prop_of_row hrow ⟨17, by decide⟩ rfl,
    not_prop_of_row hrow ⟨18, by decide⟩ rfl,
    not_prop_of_row hrow ⟨20, by decide⟩ rfl,
    not_prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5846: under `◇`, `CompactProfile0001011000101100000010000000` is realized. -/
theorem op5846 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100000010000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.2.1.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    not_prop_of_row hrow ⟨17, by decide⟩ rfl,
    not_prop_of_row hrow ⟨18, by decide⟩ rfl,
    prop_of_row hrow ⟨20, by decide⟩ rfl⟩

/-- TBE-OP-5847: under `◇`, `CompactProfile0001011000101100001000000000` is realized. -/
theorem op5847 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100001000000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.2.2.2.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    not_prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨18, by decide⟩ rfl,
    not_prop_of_row hrow ⟨20, by decide⟩ rfl,
    not_prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5849: under `◇`, `CompactProfile0001011000101100001010000000` is realized. -/
theorem op5849 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100001010000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.2.2.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    not_prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨18, by decide⟩ rfl,
    prop_of_row hrow ⟨20, by decide⟩ rfl⟩

/-- TBE-OP-5850: under `◇`, `CompactProfile0001011000101100010000000000` is realized. -/
theorem op5850 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100010000000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.2.1.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    not_prop_of_row hrow ⟨18, by decide⟩ rfl,
    not_prop_of_row hrow ⟨20, by decide⟩ rfl,
    not_prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5851: under `◇`, `CompactProfile0001011000101100010000000001` is realized. -/
theorem op5851 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100010000000001 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.four d).2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    not_prop_of_row hrow ⟨18, by decide⟩ rfl,
    prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5852: under `◇`, `CompactProfile0001011000101100010010000000` is realized. -/
theorem op5852 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100010010000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.2.1.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨5, by decide⟩ rfl,
    prop_of_row hrow ⟨10, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    not_prop_of_row hrow ⟨18, by decide⟩ rfl,
    prop_of_row hrow ⟨20, by decide⟩ rfl⟩

/-- TBE-OP-5853: under `◇`, `CompactProfile0001011000101100011000000000` is realized. -/
theorem op5853 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100011000000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.2.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨18, by decide⟩ rfl,
    not_prop_of_row hrow ⟨20, by decide⟩ rfl,
    not_prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5854: under `◇`, `CompactProfile0001011000101100011000000001` is realized. -/
theorem op5854 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100011000000001 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.four d).2.2.2
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨18, by decide⟩ rfl,
    prop_of_row hrow ⟨27, by decide⟩ rfl⟩

/-- TBE-OP-5855: under `◇`, `CompactProfile0001011000101100011010000000` is realized. -/
theorem op5855 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100011010000000 := by
  obtain ⟨X, t, ⟨hc, ht⟩, hrow⟩ := (LargeSequentialProfiles.twenty d).2.2.2.1
  let : TopologicalSpace X := t
  exact ⟨X, t, hc, ht,
    not_prop_of_row hrow ⟨2, by decide⟩ rfl,
    prop_of_row hrow ⟨12, by decide⟩ rfl,
    prop_of_row hrow ⟨17, by decide⟩ rfl,
    prop_of_row hrow ⟨18, by decide⟩ rfl,
    prop_of_row hrow ⟨20, by decide⟩ rfl⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesCompact24
