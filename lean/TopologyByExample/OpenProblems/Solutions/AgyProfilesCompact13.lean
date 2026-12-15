/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
public import TopologyByExample.Theorems.CompactHausdorffCore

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
