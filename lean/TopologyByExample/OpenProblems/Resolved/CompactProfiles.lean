/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.Independence.DiamondStat
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactSequenceClosure
public import TopologyByExample.Theorems.CompactSequentiality
import all TopologyByExample.OpenProblems.Resolved.FrontierMinedCompactHausdorff
import all TopologyByExample.StudyCertificates.LargeSequentialProfiles

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.CompactProfiles`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyProfilesCompact13.lean
section _Consolidated_001

/-!
# Consistent nonexistence for twelve compact Hausdorff profiles

We establish three kinds of conditional exclusion.

* Under `SetTheory.PFA` (certified relative to a supercompact cardinal by
  `TopologyByExample.Forcing.pfaConsistentRelativeToSupercompact`), every separable compact
  Hausdorff space is regular and hence has weight at most `𝔠`
  (`separable_regular_weightAtMostContinuum`); combining this with Dow–Juhász's theorem
  (`pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum`) bounds its
  cardinality by `𝔠`, refuting TBE-OP-5841–5844, 5846 and 5850–5852.
* Under `MA(ℵ₁)` (certified by `TopologyByExample.Forcing.martinAxiomAleph1IndependentOfZFC`),
  every ccc Corson compactum is metrizable
  (`maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii`) and therefore first-countable,
  refuting `TBE-OP-5905`–`TBE-OP-5907`.
* Under `CH` (certified by `TopologyByExample.Forcing.chIndependentOfZFC`), every separable
  scattered completely normal space is hereditarily separable
  (`ch_separable_scattered_completelyNormal_hereditarilySeparable`), refuting `TBE-OP-5942`.

Antigravity (Gemini 4 Neon) wrote these proofs under Evgenii Pavlov's direction.
Codex (GPT-6) selected the unclaimed statements and edited the documentation.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesCompact13

open TopologyByExample TopologyByExample.OpenProblems.CompactProfiles
open TopologyByExample.CompactHausdorff

private theorem card_le_continuum_of_pfa_separable_countablyTight
    (hPFA : SetTheory.PFA) {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [SeparableSpace X] [CountablyTightSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum := by
  have : WeightAtMostContinuum X := separable_regular_weightAtMostContinuum
  exact pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum hPFA

/-- TBE-OP-5841: under `PFA`, no space satisfies `CompactProfile0001011000100000010000000000`. -/
theorem not_op5841 (h : SetTheory.PFA) :
    ¬ CompactProfile0001011000100000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (card_le_continuum_of_pfa_separable_countablyTight h)

/-- TBE-OP-5842: under `PFA`, no space satisfies `CompactProfile0001011000100000010000000001`. -/
theorem not_op5842 (h : SetTheory.PFA) :
    ¬ CompactProfile0001011000100000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (card_le_continuum_of_pfa_separable_countablyTight h)

/-- TBE-OP-5843: under `PFA`, no space satisfies `CompactProfile0001011000100000010010000000`. -/
theorem not_op5843 (h : SetTheory.PFA) :
    ¬ CompactProfile0001011000100000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (card_le_continuum_of_pfa_separable_countablyTight h)

/-- TBE-OP-5844: under `PFA`, no space satisfies `CompactProfile0001011000101100000000000000`. -/
theorem not_op5844 (h : SetTheory.PFA) :
    ¬ CompactProfile0001011000101100000000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (card_le_continuum_of_pfa_separable_countablyTight h)

/-- TBE-OP-5846: under `PFA`, no space satisfies `CompactProfile0001011000101100000010000000`. -/
theorem not_op5846 (h : SetTheory.PFA) :
    ¬ CompactProfile0001011000101100000010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (card_le_continuum_of_pfa_separable_countablyTight h)

/-- TBE-OP-5850: under `PFA`, no space satisfies `CompactProfile0001011000101100010000000000`. -/
theorem not_op5850 (h : SetTheory.PFA) :
    ¬ CompactProfile0001011000101100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (card_le_continuum_of_pfa_separable_countablyTight h)

/-- TBE-OP-5851: under `PFA`, no space satisfies `CompactProfile0001011000101100010000000001`. -/
theorem not_op5851 (h : SetTheory.PFA) :
    ¬ CompactProfile0001011000101100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (card_le_continuum_of_pfa_separable_countablyTight h)

/-- TBE-OP-5852: under `PFA`, no space satisfies `CompactProfile0001011000101100010010000000`. -/
theorem not_op5852 (h : SetTheory.PFA) :
    ¬ CompactProfile0001011000101100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (card_le_continuum_of_pfa_separable_countablyTight h)

/-- TBE-OP-5905: under `MA(ℵ₁)`, no space satisfies `CompactProfile0011001011111100010000000010`. -/
theorem not_op5905 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001011111100010000000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii ‹_› h
  exact ‹¬ FirstCountableTopology X› inferInstance

/-- TBE-OP-5906: under `MA(ℵ₁)`, no space satisfies `CompactProfile0011001011111100010000000011`. -/
theorem not_op5906 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001011111100010000000011 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii ‹_› h
  exact ‹¬ FirstCountableTopology X› inferInstance

/-- TBE-OP-5907: under `MA(ℵ₁)`, no space satisfies `CompactProfile0011001011111100010010000010`. -/
theorem not_op5907 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001011111100010010000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii ‹_› h
  exact ‹¬ FirstCountableTopology X› inferInstance

/-- TBE-OP-5942: under `CH`, no space satisfies `CompactProfile0011011000101100010110000000`. -/
theorem not_op5942 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000101100010110000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilySeparableSpace X›
    (ch_separable_scattered_completelyNormal_hereditarilySeparable h)

end TopologyByExample.OpenProblems.Solutions.AgyProfilesCompact13

end
end _Consolidated_001

-- Source: AgyProfilesCompact24.lean
section _Consolidated_002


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

end
end _Consolidated_002

-- Source: ExploitAudit/HalfCompactProfiles.lean
section _Consolidated_003

/-!
# Compact profiles excluded under a certified axiom

Each frontier-mined compact profile below asks whether a compact Hausdorff space with listed
properties can exist. Each is excluded by one library theorem under an axiom (CH, `MA(ℵ₁)`, `♢`
for stationary systems, PFA, or the joint hypotheses of Model 12) whose consistency is certified,
so the nonexistence of such a space is consistent; whether such a space can exist remains open.

Found by the leaderboard-exploit audit (generated by `work/exploit-audit/stage_half.py`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.HalfCompactProfiles

open TopologyByExample TopologyByExample.OpenProblems.CompactProfiles
open TopologyByExample.CompactHausdorff TopologyByExample.CardinalCharacteristics

/-- TBE-OP-5795: under PFA with 𝔱 = 𝔠 and OCA(ℵ₁) (Model 12), no space has the listed properties. -/
theorem not_op5795 (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ CompactProfile0000000000000000010000000000 := by
  obtain ⟨hp, ht, ho⟩ := h
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X := (seqCompact_of_pfa_tower_coloring hp ht ho)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  have := countable_hereditarilySeparable (X := X)
  exact ‹¬ CountablyTightSpace X› hereditarilySeparable_countablyTight

/-- TBE-OP-5796: under PFA with 𝔱 = 𝔠 and OCA(ℵ₁) (Model 12), no space has the listed properties. -/
theorem not_op5796 (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ CompactProfile0000000000000000010000000001 := by
  obtain ⟨hp, ht, ho⟩ := h
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X := (seqCompact_of_pfa_tower_coloring hp ht ho)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  have := countable_hereditarilySeparable (X := X)
  exact ‹¬ CountablyTightSpace X› hereditarilySeparable_countablyTight

/-- TBE-OP-5797: under PFA with 𝔱 = 𝔠 and OCA(ℵ₁) (Model 12), no space has the listed properties. -/
theorem not_op5797 (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ CompactProfile0000000000000000010010000000 := by
  obtain ⟨hp, ht, ho⟩ := h
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X := (seqCompact_of_pfa_tower_coloring hp ht ho)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  have := countable_hereditarilySeparable (X := X)
  exact ‹¬ CountablyTightSpace X› hereditarilySeparable_countablyTight

/-- TBE-OP-5798: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5798 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0000000011111100010000000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5799: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5799 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0000000011111100010000000011 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5800: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5800 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0000000011111100010000000110 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5801: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5801 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0000000011111100010000000111 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5802: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5802 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0000000011111100010010000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5803: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5803 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0000000011111100010010000110 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5804: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5804 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0000000011111100010110000110 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5805: under PFA with 𝔱 = 𝔠 and OCA(ℵ₁) (Model 12), no space has the listed properties. -/
theorem not_op5805 (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ CompactProfile0001000000000000010000000000 := by
  obtain ⟨hp, ht, ho⟩ := h
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X := (seqCompact_of_pfa_tower_coloring hp ht ho)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ (#X ≤ 𝔠)›
    ((Cardinal.lt_aleph0_of_finite X).le.trans Cardinal.aleph0_le_continuum)

/-- TBE-OP-5806: under PFA with 𝔱 = 𝔠 and OCA(ℵ₁) (Model 12), no space has the listed properties. -/
theorem not_op5806 (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ CompactProfile0001000000000000010000000001 := by
  obtain ⟨hp, ht, ho⟩ := h
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X := (seqCompact_of_pfa_tower_coloring hp ht ho)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ (#X ≤ 𝔠)›
    ((Cardinal.lt_aleph0_of_finite X).le.trans Cardinal.aleph0_le_continuum)

/-- TBE-OP-5807: under PFA with 𝔱 = 𝔠 and OCA(ℵ₁) (Model 12), no space has the listed properties. -/
theorem not_op5807 (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ CompactProfile0001000000000000010010000000 := by
  obtain ⟨hp, ht, ho⟩ := h
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X := (seqCompact_of_pfa_tower_coloring hp ht ho)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ (#X ≤ 𝔠)›
    ((Cardinal.lt_aleph0_of_finite X).le.trans Cardinal.aleph0_le_continuum)

/-- TBE-OP-5808: under PFA, no space has the listed properties. -/
theorem not_op5808 (h : SetTheory.PFA) :
    ¬ CompactProfile0001000000101100000000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum h)

/-- TBE-OP-5809: under PFA, no space has the listed properties. -/
theorem not_op5809 (h : SetTheory.PFA) :
    ¬ CompactProfile0001000000101100000000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum h)

/-- TBE-OP-5810: under PFA, no space has the listed properties. -/
theorem not_op5810 (h : SetTheory.PFA) :
    ¬ CompactProfile0001000000101100000010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum h)

/-- TBE-OP-5811: under PFA, no space has the listed properties. -/
theorem not_op5811 (h : SetTheory.PFA) :
    ¬ CompactProfile0001000000101100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum h)

/-- TBE-OP-5812: under PFA, no space has the listed properties. -/
theorem not_op5812 (h : SetTheory.PFA) :
    ¬ CompactProfile0001000000101100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum h)

/-- TBE-OP-5813: under PFA, no space has the listed properties. -/
theorem not_op5813 (h : SetTheory.PFA) :
    ¬ CompactProfile0001000000101100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ (Cardinal.mk X ≤ Cardinal.continuum)›
    (pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum h)

/-- TBE-OP-5814: under CH, no space has the listed properties. -/
theorem not_op5814 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001001000000000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5815: under CH, no space has the listed properties. -/
theorem not_op5815 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001001000000000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5816: under CH, no space has the listed properties. -/
theorem not_op5816 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001001000000000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5817: under CH, no space has the listed properties. -/
theorem not_op5817 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001001000000100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5818: under CH, no space has the listed properties. -/
theorem not_op5818 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001001000000100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5819: under CH, no space has the listed properties. -/
theorem not_op5819 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001001000000100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5820: under CH, no space has the listed properties. -/
theorem not_op5820 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001001000001100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5821: under CH, no space has the listed properties. -/
theorem not_op5821 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001001000001100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5822: under CH, no space has the listed properties. -/
theorem not_op5822 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001001000001100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5823: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5823 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001001000100000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5824: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5824 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001001000100000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5825: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5825 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001001000100000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5826: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5826 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001001000101100000000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5827: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5827 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001001000101100000000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5828: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5828 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001001000101100000010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5829: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5829 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001001000101100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5830: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5830 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001001000101100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5831: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5831 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001001000101100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5832: under CH, no space has the listed properties. -/
theorem not_op5832 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001011000000000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5833: under CH, no space has the listed properties. -/
theorem not_op5833 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001011000000000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5834: under CH, no space has the listed properties. -/
theorem not_op5834 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001011000000000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5835: under CH, no space has the listed properties. -/
theorem not_op5835 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001011000000100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5836: under CH, no space has the listed properties. -/
theorem not_op5836 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001011000000100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5837: under CH, no space has the listed properties. -/
theorem not_op5837 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001011000000100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5838: under CH, no space has the listed properties. -/
theorem not_op5838 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001011000001100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5839: under CH, no space has the listed properties. -/
theorem not_op5839 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001011000001100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5840: under CH, no space has the listed properties. -/
theorem not_op5840 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0001011000001100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5847: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5847 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001011000101100001000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  exact ‹¬ CompletelyNormalSpace X› inferInstance

/-- TBE-OP-5848: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5848 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001011000101100001000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  exact ‹¬ CompletelyNormalSpace X› inferInstance

/-- TBE-OP-5849: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5849 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001011000101100001010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  exact ‹¬ CompletelyNormalSpace X› inferInstance

/-- TBE-OP-5853: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5853 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001011000101100011000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  exact ‹¬ (#X ≤ 𝔠)› arhangelskii_firstCountable_compact_t2

/-- TBE-OP-5854: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5854 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001011000101100011000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  exact ‹¬ (#X ≤ 𝔠)› arhangelskii_firstCountable_compact_t2

/-- TBE-OP-5855: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5855 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0001011000101100011010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  exact ‹¬ (#X ≤ 𝔠)› arhangelskii_firstCountable_compact_t2

/-- TBE-OP-5856: under CH, no space has the listed properties. -/
theorem not_op5856 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000000000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ∀ S : Set (Set X), _› fun S _ _ ↦ S.toFinite.countable

/-- TBE-OP-5857: under CH, no space has the listed properties. -/
theorem not_op5857 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000000000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ∀ S : Set (Set X), _› fun S _ _ ↦ S.toFinite.countable

/-- TBE-OP-5858: under CH, no space has the listed properties. -/
theorem not_op5858 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000000000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ∀ S : Set (Set X), _› fun S _ _ ↦ S.toFinite.countable

/-- TBE-OP-5859: under CH, no space has the listed properties. -/
theorem not_op5859 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000000100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5860: under CH, no space has the listed properties. -/
theorem not_op5860 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000000100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5861: under CH, no space has the listed properties. -/
theorem not_op5861 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000000100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5862: under CH, no space has the listed properties. -/
theorem not_op5862 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000100000000000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ∀ S : Set (Set X), _› fun S _ _ ↦ S.toFinite.countable

/-- TBE-OP-5863: under CH, no space has the listed properties. -/
theorem not_op5863 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000100000000000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ∀ S : Set (Set X), _› fun S _ _ ↦ S.toFinite.countable

/-- TBE-OP-5864: under CH, no space has the listed properties. -/
theorem not_op5864 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000100000000010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ∀ S : Set (Set X), _› fun S _ _ ↦ S.toFinite.countable

/-- TBE-OP-5865: under CH, no space has the listed properties. -/
theorem not_op5865 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000100000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ∀ S : Set (Set X), _› fun S _ _ ↦ S.toFinite.countable

/-- TBE-OP-5866: under CH, no space has the listed properties. -/
theorem not_op5866 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000100000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ∀ S : Set (Set X), _› fun S _ _ ↦ S.toFinite.countable

/-- TBE-OP-5867: under CH, no space has the listed properties. -/
theorem not_op5867 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000100000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ∀ S : Set (Set X), _› fun S _ _ ↦ S.toFinite.countable

/-- TBE-OP-5868: under CH, no space has the listed properties. -/
theorem not_op5868 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000100100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5869: under CH, no space has the listed properties. -/
theorem not_op5869 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000100100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5870: under CH, no space has the listed properties. -/
theorem not_op5870 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011000000100100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5871: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5871 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000011111100010000000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5872: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5872 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000011111100010000000011 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5873: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5873 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000011111100010000000110 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5874: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5874 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000011111100010000000111 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5875: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5875 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000011111100010010000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5876: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5876 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000011111100010010000110 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5877: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5877 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000011111100010110000110 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5878: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5878 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000111111100010000000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5879: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5879 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000111111100010000000011 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5880: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5880 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000111111100010000000110 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5881: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5881 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000111111100010000000111 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5882: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5882 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000111111100010010000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5883: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5883 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011000111111100010010000110 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5884: under CH, no space has the listed properties. -/
theorem not_op5884 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000000000000000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ SeparableSpace X› inferInstance

/-- TBE-OP-5885: under CH, no space has the listed properties. -/
theorem not_op5885 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000000000000000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ SeparableSpace X› inferInstance

/-- TBE-OP-5886: under CH, no space has the listed properties. -/
theorem not_op5886 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000000000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ SeparableSpace X› inferInstance

/-- TBE-OP-5887: under CH, no space has the listed properties. -/
theorem not_op5887 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000000000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ SeparableSpace X› inferInstance

/-- TBE-OP-5888: under CH, no space has the listed properties. -/
theorem not_op5888 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000000000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ SeparableSpace X› inferInstance

/-- TBE-OP-5889: under CH, no space has the listed properties. -/
theorem not_op5889 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000000100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5890: under CH, no space has the listed properties. -/
theorem not_op5890 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000000100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5891: under CH, no space has the listed properties. -/
theorem not_op5891 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000000100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5892: under CH, no space has the listed properties. -/
theorem not_op5892 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000001100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5893: under CH, no space has the listed properties. -/
theorem not_op5893 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000001100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5894: under CH, no space has the listed properties. -/
theorem not_op5894 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000001100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5895: under CH, no space has the listed properties. -/
theorem not_op5895 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011001000011100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    ‹_› h)

/-- TBE-OP-5896: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5896 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001000100000000000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5897: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5897 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001000100000000000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5898: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5898 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001000100000000010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5899: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5899 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001000100000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5900: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5900 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001000100000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5901: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5901 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001000100000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5902: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5902 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001000100100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5903: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5903 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001000100100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5904: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5904 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011001000100100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeparableSpace X›
    (maAlephOne_compact_t2_ccc_countablyTight_separable
    ‹_› h)

/-- TBE-OP-5908: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5908 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011001111111100010000000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5909: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5909 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011001111111100010000000011 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5910: under diamond for stationary systems, no space has the listed properties. -/
theorem not_op5910 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ CompactProfile0011001111111100010010000010 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ HereditarilyParacompactSpace X›
    (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

/-- TBE-OP-5911: under CH, no space has the listed properties. -/
theorem not_op5911 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000000000000000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  have := countable_hereditarilySeparable (X := X)
  exact ‹¬ CountablyTightSpace X› hereditarilySeparable_countablyTight

/-- TBE-OP-5912: under CH, no space has the listed properties. -/
theorem not_op5912 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000000000000000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  have := countable_hereditarilySeparable (X := X)
  exact ‹¬ CountablyTightSpace X› hereditarilySeparable_countablyTight

/-- TBE-OP-5913: under CH, no space has the listed properties. -/
theorem not_op5913 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000000000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  have := countable_hereditarilySeparable (X := X)
  exact ‹¬ CountablyTightSpace X› hereditarilySeparable_countablyTight

/-- TBE-OP-5914: under CH, no space has the listed properties. -/
theorem not_op5914 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000000000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  have := countable_hereditarilySeparable (X := X)
  exact ‹¬ CountablyTightSpace X› hereditarilySeparable_countablyTight

/-- TBE-OP-5915: under CH, no space has the listed properties. -/
theorem not_op5915 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000000000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  have := countable_hereditarilySeparable (X := X)
  exact ‹¬ CountablyTightSpace X› hereditarilySeparable_countablyTight

/-- TBE-OP-5916: under CH, no space has the listed properties. -/
theorem not_op5916 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000000100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5917: under CH, no space has the listed properties. -/
theorem not_op5917 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000000100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5918: under CH, no space has the listed properties. -/
theorem not_op5918 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000000100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5919: under CH, no space has the listed properties. -/
theorem not_op5919 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000001100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5920: under CH, no space has the listed properties. -/
theorem not_op5920 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000001100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5921: under CH, no space has the listed properties. -/
theorem not_op5921 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000001100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5922: under CH, no space has the listed properties. -/
theorem not_op5922 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000001100010110000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5923: under CH, no space has the listed properties. -/
theorem not_op5923 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000011100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ CountablyTightSpace X›
    (ch_compact_t2_ccc_completelyNormal_countablyTight
    (fun S hS hd ↦
      hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)) h)

/-- TBE-OP-5924: under CH, no space has the listed properties. -/
theorem not_op5924 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000100000000000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ HereditarilySeparableSpace X› countable_hereditarilySeparable

/-- TBE-OP-5925: under CH, no space has the listed properties. -/
theorem not_op5925 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000100000000000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ HereditarilySeparableSpace X› countable_hereditarilySeparable

/-- TBE-OP-5926: under CH, no space has the listed properties. -/
theorem not_op5926 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000100000000010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ HereditarilySeparableSpace X› countable_hereditarilySeparable

/-- TBE-OP-5927: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5927 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011011000100000001000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  exact ‹¬ CompletelyNormalSpace X› inferInstance

/-- TBE-OP-5928: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5928 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011011000100000001000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  exact ‹¬ CompletelyNormalSpace X› inferInstance

/-- TBE-OP-5929: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5929 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011011000100000001010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  exact ‹¬ CompletelyNormalSpace X› inferInstance

/-- TBE-OP-5930: under CH, no space has the listed properties. -/
theorem not_op5930 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000100000010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ HereditarilySeparableSpace X› countable_hereditarilySeparable

/-- TBE-OP-5931: under CH, no space has the listed properties. -/
theorem not_op5931 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000100000010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ HereditarilySeparableSpace X› countable_hereditarilySeparable

/-- TBE-OP-5932: under CH, no space has the listed properties. -/
theorem not_op5932 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000100000010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have : SeqCompactSpace X :=
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ HereditarilySeparableSpace X› countable_hereditarilySeparable

/-- TBE-OP-5933: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5933 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011011000100000011000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  have := finite_of_seqCompact_not_hasNontrivialConvergentSequence
    ‹¬ HasNontrivialConvergentSequence X›
  exact ‹¬ ZeroDimensionalSpace X› inferInstance

/-- TBE-OP-5934: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5934 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011011000100000011000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  exact ‹¬ SeqCompactSpace X› inferInstance

/-- TBE-OP-5935: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5935 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011011000100000011010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  exact ‹¬ SeqCompactSpace X› inferInstance

/-- TBE-OP-5936: under CH, no space has the listed properties. -/
theorem not_op5936 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000100100010000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5937: under CH, no space has the listed properties. -/
theorem not_op5937 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000100100010000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5938: under CH, no space has the listed properties. -/
theorem not_op5938 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompactProfile0011011000100100010010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  exact ‹¬ SeqCompactSpace X›
    (pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      ((pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm) ‹_›)

/-- TBE-OP-5939: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5939 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011011000100100011000000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  exact ‹¬ SeqCompactSpace X› inferInstance

/-- TBE-OP-5940: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5940 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011011000100100011000000001 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  exact ‹¬ SeqCompactSpace X› inferInstance

/-- TBE-OP-5941: under MA(ℵ₁), no space has the listed properties. -/
theorem not_op5941 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ CompactProfile0011011000100100011010000000 := by
  rintro ⟨X, _, hs⟩
  casesm* _ ∧ _
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  exact ‹¬ SeqCompactSpace X› inferInstance

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.HalfCompactProfiles

end
end _Consolidated_003
