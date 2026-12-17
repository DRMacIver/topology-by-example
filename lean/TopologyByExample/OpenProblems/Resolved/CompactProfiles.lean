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
public import TopologyByExample.Axioms.SetTheoryFoundation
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
import TopologyByExample.Theorems.UniformConeCompact
import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Operators.Sum
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import TopologyByExample.Spaces.CompactUncountableStar
import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.FortSpaces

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

namespace TopologyByExample.LargeSequentialCore

open Set Topology TopologicalSpace Cardinal CompactHausdorff OrdinalCombinatorics
open scoped TopologyByExample

private abbrev CCC (X : Type) [TopologicalSpace X] : Prop :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem small {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [PerfectlyNormalSpace X] : CardinalityAtMostContinuum X := by
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum

private def Base (n h s c z : Bool) (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧ Nonempty X ∧ WeightAtMostContinuum X ∧
  CountablyTightSpace X ∧ SeqCompactSpace X ∧ (CompletelyNormalSpace X ↔ n = true) ∧
  (HereditarilySeparableSpace X ↔ h = true) ∧ (SeparableSpace X ↔ s = true) ∧
  (CCC X ↔ c = true) ∧ (ZeroDimensionalSpace X ↔ z = true)

private theorem both {a b : Bool} : (a = true ∧ b = true) ↔ (a && b) = true := by
  simp only [Bool.and_eq_true]

private theorem add {n h s c z n' h' s' c' z' : Bool} {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y]
    (x : Base n h s c z X) (y : Base n' h' s' c' z' Y) :
    Base (n && n') (h && h') (s && s') (c && c') (z && z') (X ⊕ Y) := by
  obtain ⟨_, _, _, wx, tx, qx, nx, hx, sx, cx, zx⟩ := x
  obtain ⟨_, _, _, wy, ty, qy, ny, hy, sy, cy, zy⟩ := y
  exact ⟨inferInstance, inferInstance, inferInstance, weightAtMostContinuum_sum_iff.mpr ⟨wx, wy⟩,
    countablyTightSpace_sum_iff.mpr ⟨tx, ty⟩, seqCompactSpace_sum_iff.mpr ⟨qx, qy⟩,
    completelyNormalSpace_sum_iff.trans ((and_congr nx ny).trans both),
    hereditarilySeparableSpace_sum_iff.trans ((and_congr hx hy).trans both),
    separableSpace_sum_iff.trans ((and_congr sx sy).trans both),
    ccc_sum_iff.trans ((and_congr cx cy).trans both),
    zeroDimensionalSpace_sum_iff.trans ((and_congr zx zy).trans both)⟩

private def Seed (n : Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Base n true true true true X ∧
    ¬ CardinalityAtMostContinuum X

private theorem seed (d : Diamond) : Seed true := by
  obtain ⟨X, t, hc, ht, hz, hh, hn, hq, hb⟩ := Fedorchuk.exists_large_seqCompact d
  have : SeparableSpace X := hereditarilySeparable_separable
  have hne : Nonempty X := by
    by_contra hem
    have := not_nonempty_iff.mp hem
    apply hb
    simp
  exact ⟨X, t, ⟨hc, ht, hne, separable_regular_weightAtMostContinuum,
    hereditarilySeparable_countablyTight, hq, iff_of_true hn rfl, iff_of_true hh rfl,
    iff_of_true inferInstance rfl, iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_true hz rfl⟩, hb⟩

private def Partner (h s c : Bool) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), Base true h s c true Y

private theorem suslin (d : Diamond) : Partner false false true := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond d
  have := SuslinDoubleArrow.Conditional.compactSpace (h := st)
  have := SuslinDoubleArrow.Conditional.t2Space (h := st)
  have := SuslinDoubleArrow.Conditional.firstCountableTopology (h := st)
  have hn := SuslinDoubleArrow.Conditional.not_separableSpace (h := st)
  exact ⟨SuslinDoubleArrow.ConditionalSpace st, inferInstance, inferInstance, inferInstance,
    SuslinDoubleArrow.Conditional.nonempty,
    SuslinDoubleArrow.weightAtMostContinuum (SuslinLine.chosenLine st),
    sequential_countablyTight, inferInstance,
    iff_of_true (SuslinDoubleArrow.completelyNormalSpace (SuslinLine.chosenLine st)) rfl,
    iff_of_false (fun _ ↦ hn hereditarilySeparable_separable) (by decide),
    iff_of_false hn (by decide),
    iff_of_true SuslinDoubleArrow.Conditional.countableChainCondition rfl,
    iff_of_true SuslinDoubleArrow.Conditional.zeroDimensionalSpace rfl⟩

private theorem extension (d : Diamond) : Partner false true true := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond d
  have := SuslinParovicenkoZeroDim.compactSpace (h := st)
  have := SuslinParovicenkoZeroDim.t2Space (h := st)
  have := SuslinParovicenkoZeroDim.firstCountableTopology (h := st)
  have := SuslinParovicenkoZeroDim.separableSpace (h := st)
  exact ⟨SuslinParovicenkoZeroDim.Space st, inferInstance, inferInstance, inferInstance,
    SuslinParovicenkoZeroDim.nonempty, SuslinParovicenkoZeroDim.weightAtMostContinuum,
    sequential_countablyTight, inferInstance,
    iff_of_true SuslinParovicenkoZeroDim.completelyNormalSpace rfl,
    iff_of_false SuslinParovicenkoZeroDim.not_hereditarilySeparableSpace (by decide),
    iff_of_true inferInstance rfl, iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_true SuslinParovicenkoZeroDim.zeroDimensionalSpace rfl⟩

private def ConnectedPartner (h s c : Bool) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), Base true h s c false Y ∧ PreconnectedSpace Y

private theorem interval (d : Diamond) : ConnectedPartner false false true := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond d
  let Y := SuslinProductCone.Interval st
  have hn : ¬ SeparableSpace Y := SuslinProductCone.interval_not_separable st
  have : FirstCountableTopology Y :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : HereditarilyLindelofSpace Y :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have hz : ¬ ZeroDimensionalSpace Y := by
    intro _
    obtain ⟨x, y, hxy⟩ := exists_pair_ne Y
    obtain ⟨U, hu, hx, hs⟩ := exists_isClopen_mem_of_isOpen isOpen_compl_singleton hxy
    exact hs (hu.eq_univ ⟨x, hx⟩ ▸ mem_univ y) rfl
  exact ⟨Y, inferInstance, ⟨inferInstance, inferInstance, inferInstance,
    compact_t2_cardinalityAtMostContinuum_weight small, sequential_countablyTight,
    inferInstance, iff_of_true inferInstance rfl,
    iff_of_false (fun _ ↦ hn hereditarilySeparable_separable) (by decide),
    iff_of_false hn (by decide),
    iff_of_true countableChainCondition_of_hereditarilyLindelofSpace rfl,
    iff_of_false hz (by decide)⟩, inferInstance⟩

private theorem suslinCone (d : Diamond) : ConnectedPartner false true true := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond d
  have := SuslinParovicenkoCone.compactSpace (h := st)
  have := SuslinParovicenkoCone.t2Space (h := st)
  have := SuslinParovicenkoCone.connectedSpace (h := st)
  have := SuslinParovicenkoCone.firstCountableTopology (h := st)
  have := SuslinParovicenkoCone.separableSpace (h := st)
  exact ⟨SuslinParovicenkoCone.Space st, inferInstance, ⟨inferInstance, inferInstance,
    inferInstance, SuslinParovicenkoCone.weightAtMostContinuum,
    sequential_countablyTight, inferInstance,
    iff_of_true SuslinParovicenkoCone.completelyNormalSpace rfl,
    iff_of_false SuslinParovicenkoCone.not_hereditarilySeparableSpace (by decide),
    iff_of_true inferInstance rfl, iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_false SuslinParovicenkoCone.not_zeroDimensionalSpace (by decide)⟩, inferInstance⟩

/-- Core 10-property profile without requiring external `StudyInputs`. -/
def CoreRealised (n h s c z k : Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧
    ¬ CardinalityAtMostContinuum X ∧ WeightAtMostContinuum X ∧
    CountablyTightSpace X ∧ SeqCompactSpace X ∧
    (CompletelyNormalSpace X ↔ n = true) ∧
    (HereditarilySeparableSpace X ↔ h = true) ∧
    (SeparableSpace X ↔ s = true) ∧
    (CCC X ↔ c = true) ∧
    (ZeroDimensionalSpace X ↔ z = true) ∧
    (PreconnectedSpace X ↔ k = true)

/-- Two disconnected core shapes for each normality flag and one connected cone. -/
def FiveCore (h s c : Bool) : Prop :=
  CoreRealised true h s c true false ∧ CoreRealised true h s c false false ∧
    CoreRealised false h s c true false ∧ CoreRealised false h s c false false ∧
    CoreRealised false h s c false true

private theorem coreRealise {n h s c z k : Bool} {X : Type} [TopologicalSpace X]
    (b : Base n h s c z X) (hb : ¬CardinalityAtMostContinuum X)
    (hk : PreconnectedSpace X ↔ k = true) : CoreRealised n h s c z k := by
  obtain ⟨hc, ht, _, hw, hct, hq, hn, hh, hs, hcc, hz⟩ := b
  exact ⟨X, inferInstance, hc, ht, hb, hw, hct, hq, hn, hh, hs, hcc, hz, hk⟩

private theorem coreCone {n h s c : Bool} {X : Type} [TopologicalSpace X]
    (b : Base n h s c true X) (hb : ¬CardinalityAtMostContinuum X) :
    CoreRealised false h s c false true := by
  obtain ⟨_, _, _, hw, ht, hq, _, hh, hs, hc, _⟩ := b
  have : CompactSpace (UniformCone X) := UniformCone.compactSpace
  exact coreRealise (X := UniformCone X)
    ⟨inferInstance, inferInstance, inferInstance, uniformCone_weightAtMostContinuum_iff.mpr hw,
      uniformCone_countablyTight_iff.mpr ht, uniformCone_seqCompact_iff.mpr hq,
      iff_of_false (uniformCone_not_completelyNormal_of_not_perfectlyNormal
        (fun _ ↦ hb small)) (by decide), uniformCone_hereditarilySeparable_iff.trans hh,
      uniformCone_separable_iff.trans hs, uniformCone_ccc_iff.trans hc,
      iff_of_false uniformCone_not_zeroDimensional (by decide)⟩
    (mt uniformCone_cardinalityAtMostContinuum_iff.mp hb) (iff_of_true inferInstance rfl)

private theorem cantorBase : Base true true true true true (ℕ → Bool) := by
  exact ⟨inferInstance, inferInstance, inferInstance,
    separable_regular_weightAtMostContinuum, sequential_countablyTight, inferInstance,
    iff_of_true inferInstance rfl, iff_of_true secondCountable_hereditarilySeparable rfl,
    iff_of_true inferInstance rfl,
    iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_true inferInstance rfl⟩

private theorem intervalBase : Base true true true true false unitInterval := by
  have hz : ¬ ZeroDimensionalSpace unitInterval := by
    intro _
    obtain ⟨U, hu, h0, hs⟩ := exists_isClopen_mem_of_isOpen isOpen_compl_singleton
      (show (0 : unitInterval) ∈ ({(1 : unitInterval)} : Set unitInterval)ᶜ by simp)
    exact hs (hu.eq_univ ⟨0, h0⟩ ▸ mem_univ (1 : unitInterval)) rfl
  exact ⟨inferInstance, inferInstance, inferInstance,
    separable_regular_weightAtMostContinuum, sequential_countablyTight, inferInstance,
    iff_of_true inferInstance rfl, iff_of_true secondCountable_hereditarilySeparable rfl,
    iff_of_true inferInstance rfl,
    iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_false hz (by decide)⟩

private theorem fortBase :
    Base true false false false true (OnePoint (WithDiscreteTopology ℝ)) := by
  let Z := OnePoint (WithDiscreteTopology ℝ)
  have hunc : Uncountable (WithDiscreteTopology ℝ) :=
    (⟨WithTopology.ofTopology, WithTopology.toTopology (⊥ : TopologicalSpace ℝ),
      fun _ ↦ rfl, fun _ ↦ rfl⟩ : WithDiscreteTopology ℝ ≃ ℝ).uncountable_iff.mpr inferInstance
  have hnccc : ¬ CCC Z := FortSpaces.not_countableChainCondition
  have hns : ¬ SeparableSpace Z := fun _ ↦ hnccc countableChainCondition_of_separableSpace
  have hnh : ¬ HereditarilySeparableSpace Z := fun _ ↦ hns hereditarilySeparable_separable
  have hcard : CardinalityAtMostContinuum Z := by
    change #Z ≤ 𝔠
    change #(Option (WithDiscreteTopology ℝ)) ≤ 𝔠
    rw [Cardinal.mk_option]
    have h1 : #(WithDiscreteTopology ℝ) = 𝔠 :=
      (Cardinal.mk_congr ⟨WithTopology.ofTopology, WithTopology.toTopology (⊥ : TopologicalSpace ℝ),
        fun _ ↦ rfl, fun _ ↦ rfl⟩).trans Cardinal.mk_real
    rw [h1]
    exact (Cardinal.add_le_max _ _).trans
      (max_le (max_le le_rfl (one_le_aleph0.trans Cardinal.aleph0_le_continuum))
        Cardinal.aleph0_le_continuum)
  have fin_compl_of_nhds_infty : ∀ {U : Set Z}, U ∈ 𝓝 (OnePoint.infty : Z) → Uᶜ.Finite := by
    intro U hU
    obtain ⟨V, hVU, hVo, hVinf⟩ := mem_nhds_iff.mp hU
    have hfin : (OnePoint.some ⁻¹' V)ᶜ.Finite := by
      have := (OnePoint.isOpen_iff_of_mem hVinf).mp hVo
      exact this.2.finite_of_discrete
    refine ((hfin.image OnePoint.some).insert (OnePoint.infty : Z)).subset fun y hy ↦ ?_
    cases y with
    | infty => exact Or.inl rfl
    | coe r =>
      refine Or.inr ⟨r, ?_, rfl⟩
      intro hr
      exact hy (hVU hr)
  have hct : CountablyTightSpace Z := by
    refine ⟨fun s x hx ↦ ?_⟩
    cases x with
    | none =>
      by_cases hmem : (OnePoint.infty : Z) ∈ s
      · exact ⟨{OnePoint.infty}, singleton_subset_iff.mpr hmem,
          countable_singleton _, subset_closure rfl⟩
      · have hinf : s.Infinite := by
          intro hfin
          have hmem' : sᶜ ∈ 𝓝 (OnePoint.infty : Z) := hfin.isClosed.isOpen_compl.mem_nhds hmem
          obtain ⟨y, hy1, hy2⟩ := mem_closure_iff_nhds.mp hx sᶜ hmem'
          exact hy1 hy2
        obtain ⟨t, hts, htc, htinf⟩ := hinf.exists_subset_countable_infinite
        refine ⟨t, hts, htc, mem_closure_iff_nhds.mpr fun U hU ↦ ?_⟩
        obtain ⟨y, hyt, hyU⟩ := (htinf.sdiff (fin_compl_of_nhds_infty hU)).nonempty
        exact ⟨y, by simpa using hyU, hyt⟩
    | some r =>
      have hr : (OnePoint.some r : Z) ∈ s := by
        obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.mp hx _ (FortSpaces.isOpen_singleton_coe r) rfl
        exact (mem_singleton_iff.mp hy1) ▸ hy2
      exact ⟨{OnePoint.some r}, singleton_subset_iff.mpr hr,
        countable_singleton _, subset_closure rfl⟩
  have sep_open : ∀ {A B U V : Set Z}, IsOpen U → IsOpen V → A ⊆ U → B ⊆ V → Disjoint U V →
      Disjoint (𝓝ˢ A) (𝓝ˢ B) := fun hU hV hAU hBV hUV ↦
    Disjoint.mono ((nhdsSet_mono hAU).trans hU.nhdsSet_eq.le)
      ((nhdsSet_mono hBV).trans hV.nhdsSet_eq.le) (Filter.disjoint_principal_principal.mpr hUV)
  have hcn : CompletelyNormalSpace Z := by
    refine ⟨fun A B hAB hBA ↦ ?_⟩
    by_cases hA : (OnePoint.infty : Z) ∈ A
    · have hBinf : (OnePoint.infty : Z) ∉ closure B := fun h ↦ Set.disjoint_left.mp hBA hA h
      have hBfin : B.Finite := by
        have h' : ∃ U ∈ 𝓝 (OnePoint.infty : Z), ∀ y ∈ U, y ∉ B := by
          have := mem_closure_iff_nhds.not.mp hBinf
          push Not at this
          obtain ⟨U, hU, hUB⟩ := this
          exact ⟨U, hU, fun y hyU hyB ↦ Set.eq_empty_iff_forall_notMem.mp hUB y ⟨hyU, hyB⟩⟩
        obtain ⟨U, hU, hUB⟩ := h'
        exact (fin_compl_of_nhds_infty hU).subset fun y hy hU' ↦ hUB y hU' hy
      have hBopen : IsOpen B := by
        rw [← biUnion_of_singleton B]
        refine isOpen_biUnion fun y hy ↦ ?_
        cases y with
        | none => exact absurd (subset_closure hy) hBinf
        | some r => exact FortSpaces.isOpen_singleton_coe r
      exact sep_open hBfin.isClosed.isOpen_compl hBopen
        (fun y hy hyB ↦ Set.disjoint_left.mp hBA hy (subset_closure hyB)) Subset.rfl
        disjoint_compl_left
    · by_cases hB : (OnePoint.infty : Z) ∈ B
      · have hAinf : (OnePoint.infty : Z) ∉ closure A := fun h ↦ Set.disjoint_left.mp hAB h hB
        have hAfin : A.Finite := by
          have h' : ∃ U ∈ 𝓝 (OnePoint.infty : Z), ∀ y ∈ U, y ∉ A := by
            have := mem_closure_iff_nhds.not.mp hAinf
            push Not at this
            obtain ⟨U, hU, hUA⟩ := this
            exact ⟨U, hU, fun y hyU hyA ↦ Set.eq_empty_iff_forall_notMem.mp hUA y ⟨hyU, hyA⟩⟩
          obtain ⟨U, hU, hUA⟩ := h'
          exact (fin_compl_of_nhds_infty hU).subset fun y hy hU' ↦ hUA y hU' hy
        have hAopen : IsOpen A := by
          rw [← biUnion_of_singleton A]
          refine isOpen_biUnion fun y hy ↦ ?_
          cases y with
          | none => exact absurd (subset_closure hy) hAinf
          | some r => exact FortSpaces.isOpen_singleton_coe r
        exact sep_open hAopen hAfin.isClosed.isOpen_compl Subset.rfl
          (fun y hy hyA ↦ Set.disjoint_left.mp hAB (subset_closure hyA) hy) disjoint_compl_right
      · have hAopen : IsOpen A := by
          rw [← biUnion_of_singleton A]
          refine isOpen_biUnion fun y hy ↦ ?_
          cases y with
          | none => exact absurd hy hA
          | some r => exact FortSpaces.isOpen_singleton_coe r
        have hBopen : IsOpen B := by
          rw [← biUnion_of_singleton B]
          refine isOpen_biUnion fun y hy ↦ ?_
          cases y with
          | none => exact absurd hy hB
          | some r => exact FortSpaces.isOpen_singleton_coe r
        exact sep_open hAopen hBopen Subset.rfl Subset.rfl (hAB.mono_left subset_closure)
  exact ⟨inferInstance, inferInstance, ⟨OnePoint.infty⟩,
    compact_t2_cardinalityAtMostContinuum_weight hcard, hct, FortSpaces.seqCompactSpace,
    iff_of_true hcn rfl, iff_of_false hnh (by decide), iff_of_false hns (by decide),
    iff_of_false hnccc (by decide), iff_of_true inferInstance rfl⟩

private theorem starBase :
    Base true false false false false CompactUncountableStar ∧
      PreconnectedSpace CompactUncountableStar := by
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.nontrivial
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have : EberleinCompactSpace CompactUncountableStar := compactUncountableStar_eberleinCompact
  have : CorsonCompactSpace CompactUncountableStar := eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace CompactUncountableStar := corsonCompact_frechetUrysohn
  have hnccc : ¬ CCC CompactUncountableStar :=
    compactUncountableStar_not_ccc
  have hns : ¬ SeparableSpace CompactUncountableStar :=
    fun _ ↦ hnccc countableChainCondition_of_separableSpace
  have hnh : ¬ HereditarilySeparableSpace CompactUncountableStar :=
    fun _ ↦ hns hereditarilySeparable_separable
  have hz : ¬ ZeroDimensionalSpace CompactUncountableStar := by
    intro _
    obtain ⟨x, y, hxy⟩ := exists_pair_ne CompactUncountableStar
    obtain ⟨U, hu, hx, hs⟩ := exists_isClopen_mem_of_isOpen isOpen_compl_singleton
      (show x ∈ ({y} : Set CompactUncountableStar)ᶜ from hxy)
    exact hs (hu.eq_univ ⟨x, hx⟩ ▸ mem_univ y) rfl
  exact ⟨⟨inferInstance, inferInstance, inferInstance,
    compact_t2_cardinalityAtMostContinuum_weight compactUncountableStar_cardinalityAtMostContinuum,
    sequential_countablyTight, inferInstance,
    iff_of_true CompactUncountableStar.completelyNormalSpace rfl,
    iff_of_false hnh (by decide), iff_of_false hns (by decide),
    iff_of_false hnccc (by decide), iff_of_false hz (by decide)⟩, inferInstance⟩

private theorem seed_product_core (d : Diamond) : Seed false := by
  obtain ⟨X, t, ⟨_, _, _, _, _, _, _, hh, _, _, hz⟩, hb⟩ := seed d
  have : HereditarilySeparableSpace X := hh.mpr rfl
  have : ZeroDimensionalSpace X := hz.mpr rfl
  let Y := ℕ → Bool
  have hq : HasNontrivialConvergentSequence Y :=
    seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr inferInstance)
  obtain ⟨f, y, hf, hy⟩ := hq.out
  have hex : ∃ N, ∀ n : ℕ, f (n + N) ≠ y := by
    by_cases h : y ∈ range f
    · obtain ⟨j, rfl⟩ := h
      exact ⟨j + 1, fun n h ↦ by have := hf h; omega⟩
    exact ⟨0, fun n hh ↦ h ⟨_, hh⟩⟩
  obtain ⟨N, hN⟩ := hex
  have : HereditarilySeparableSpace (X × Y) :=
    product_hereditarilySeparable_of_secondCountable_right
  have : SeparableSpace (X × Y) := hereditarilySeparable_separable
  have hp : ¬PerfectlyNormalSpace X := fun _ ↦ hb small
  exact ⟨X × Y, inferInstance, ⟨inferInstance, inferInstance, inferInstance,
    separable_regular_weightAtMostContinuum, hereditarilySeparable_countablyTight,
    inferInstance, iff_of_false
      (not_completelyNormalSpace_prod hp (hy.comp (Filter.tendsto_add_atTop_nat N)) hN)
      (by decide), iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_true (zeroDimensionalSpace_prod_iff.mpr ⟨inferInstance, inferInstance⟩) rfl⟩,
    fun h ↦ hb (cardinalityAtMostContinuum_prod_iff.mp h).1⟩

private theorem shapesCore {n h s c : Bool} (a : Seed n) (p : Partner h s c) :
    CoreRealised n h s c true false ∧ CoreRealised n h s c false false ∧
      CoreRealised false h s c false true := by
  obtain ⟨X, t, x, hx⟩ := a
  obtain ⟨Y, u, y⟩ := p
  have xy : Base n h s c true (X ⊕ Y) := by simpa using add x y
  have xyz : Base n h s c false ((X ⊕ Y) ⊕ unitInterval) := by simpa using add xy intervalBase
  have hxy : ¬ CardinalityAtMostContinuum (X ⊕ Y) :=
    fun h ↦ hx (cardinalityAtMostContinuum_sum_iff.mp h).1
  have := x.2.2.1
  have := y.2.2.1
  exact ⟨coreRealise xy hxy (iff_of_false not_preconnectedSpace_sum (by decide)),
    coreRealise xyz (fun h ↦ hxy (cardinalityAtMostContinuum_sum_iff.mp h).1)
      (iff_of_false not_preconnectedSpace_sum (by decide)), coreCone xy hxy⟩

private theorem fiveCore {h s c : Bool} (d : Diamond) (p : Partner h s c) : FiveCore h s c := by
  obtain ⟨a, b, e⟩ := shapesCore (seed d) p
  obtain ⟨f, g, _⟩ := shapesCore (seed_product_core d) p
  exact ⟨a, b, f, g, e⟩

/-- Twenty core profiles under diamond, without external `StudyInputs`. -/
theorem twentyCore (d : Diamond) :
    FiveCore false false false ∧ FiveCore false false true ∧
      FiveCore false true true ∧ FiveCore true true true :=
  ⟨fiveCore d ⟨OnePoint (WithDiscreteTopology ℝ), inferInstance, fortBase⟩,
    fiveCore d (suslin d), fiveCore d (extension d),
    fiveCore d ⟨ℕ → Bool, inferInstance, cantorBase⟩⟩

private theorem connectedCore {h s c : Bool} (d : Diamond) (p : ConnectedPartner h s c) :
    CoreRealised true h s c false true := by
  obtain ⟨X, t, hc, ht, hk, hh, hn, hq, hb⟩ := ConnectedFedorchuk.exists_large_seqCompact d
  obtain ⟨Y, u, ⟨cy, ty, ey, wy, tty, qy, ny, hy, sy, cc, zy⟩, ky⟩ := p
  have : SeparableSpace X := hereditarilySeparable_separable
  have : Nonempty X := by
    by_contra hem
    have := not_nonempty_iff.mp hem
    apply hb
    simp
  have := hasClosedPoint_of_t1Space (X := X)
  have := hasClosedPoint_of_t1Space (X := Y)
  have := ClosedPointWedge.compactSpace_iff.mpr ⟨hc, cy⟩
  have := ClosedPointWedge.t2Space_iff.mpr ⟨ht, ty⟩
  have := ClosedPointWedge.hasClosedPoint (X := X) (Y := Y)
  exact coreRealise (X := ClosedPointWedge X Y)
    ⟨inferInstance, inferInstance, nonempty_of_hasClosedPoint,
      wedge_weightAtMostContinuum_iff.mpr ⟨separable_regular_weightAtMostContinuum, wy⟩,
      wedge_countablyTight_iff.mpr ⟨hereditarilySeparable_countablyTight, tty⟩,
      ClosedPointWedge.seqCompactSpace_iff.mpr ⟨hq, qy⟩,
      iff_of_true (ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨hn, ny.mpr rfl⟩) rfl,
      wedge_hereditarilySeparable_iff.trans ((and_iff_right hh).trans hy),
      ClosedPointWedge.separableSpace_iff.trans
        ((and_iff_right (inferInstance : SeparableSpace X)).trans sy),
      wedge_ccc_iff.trans ((and_iff_right countableChainCondition_of_separableSpace).trans cc),
      iff_of_false (fun hz ↦ Bool.false_ne_true
        (zy.mp (ClosedPointWedge.zeroDimensionalSpace_iff.mp hz).2)) (by decide)⟩
    (fun he ↦ hb (wedge_cardinalityAtMostContinuum_iff.mp he).1)
    (iff_of_true (ClosedPointWedge.preconnectedSpace_iff.mpr ⟨hk, ky⟩) rfl)

/-- Four completely normal continua under diamond, without external `StudyInputs`. -/
theorem fourCore (d : Diamond) :
    CoreRealised true false false false false true ∧
      CoreRealised true false false true false true ∧
      CoreRealised true false true true false true ∧
      CoreRealised true true true true false true :=
  ⟨connectedCore d ⟨CompactUncountableStar, inferInstance, starBase.1, starBase.2⟩,
    connectedCore d (interval d), connectedCore d (suslinCone d),
    connectedCore d ⟨unitInterval, inferInstance, intervalBase, inferInstance⟩⟩

end TopologyByExample.LargeSequentialCore

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesCompact24

open TopologyByExample TopologyByExample.OpenProblems.CompactProfiles
open TopologyByExample.LargeSequentialCore

private theorem of_true {P : Prop} (h : P ↔ true = true) : P := h.mpr rfl
private theorem of_false {P : Prop} (h : P ↔ false = true) : ¬ P := fun hp ↦ by
  have := h.mp hp; cases this

/-- TBE-OP-5808: under `◇`, `CompactProfile0001000000101100000000000000` is realized. -/
theorem op5808 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100000000000000 := by
  obtain ⟨X, t, hc, ht, h2, h3, h10, h12, h17, _, _, h6, h20, h27⟩ :=
    (LargeSequentialCore.twentyCore d).1.2.2.2.1
  exact ⟨X, t, hc, ht, h2, h3, of_false h6, h10, h12, of_false h17, of_false h20, of_false h27⟩

/-- TBE-OP-5810: under `◇`, `CompactProfile0001000000101100000010000000` is realized. -/
theorem op5810 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100000010000000 := by
  obtain ⟨X, t, hc, ht, h2, h3, h10, h12, h17, _, _, h6, h20, _⟩ :=
    (LargeSequentialCore.twentyCore d).1.2.2.1
  exact ⟨X, t, hc, ht, h2, h3, of_false h6, h10, h12, of_false h17, of_true h20⟩

/-- TBE-OP-5811: under `◇`, `CompactProfile0001000000101100010000000000` is realized. -/
theorem op5811 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100010000000000 := by
  obtain ⟨X, t, hc, ht, h2, h3, h10, h12, h17, _, _, h6, h20, h27⟩ :=
    (LargeSequentialCore.twentyCore d).1.2.1
  exact ⟨X, t, hc, ht, h2, h3, of_false h6, h10, h12, of_true h17, of_false h20, of_false h27⟩

/-- TBE-OP-5812: under `◇`, `CompactProfile0001000000101100010000000001` is realized. -/
theorem op5812 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100010000000001 := by
  obtain ⟨X, t, hc, ht, h2, h3, h10, h12, h17, _, _, h6, _, h27⟩ :=
    (LargeSequentialCore.fourCore d).1
  exact ⟨X, t, hc, ht, h2, h3, of_false h6, h10, h12, of_true h17, of_true h27⟩

/-- TBE-OP-5813: under `◇`, `CompactProfile0001000000101100010010000000` is realized. -/
theorem op5813 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001000000101100010010000000 := by
  obtain ⟨X, t, hc, ht, h2, h3, h10, h12, h17, _, _, h6, h20, _⟩ :=
    (LargeSequentialCore.twentyCore d).1.1
  exact ⟨X, t, hc, ht, h2, h3, of_false h6, h10, h12, of_true h17, of_true h20⟩

/-- TBE-OP-5826: under `◇`, `CompactProfile0001001000101100000000000000` is realized. -/
theorem op5826 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100000000000000 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, _, h5, h6, h20, h27⟩ :=
    (LargeSequentialCore.twentyCore d).2.1.2.2.2.1
  exact ⟨X, t, hc, ht, h2, of_false h5, of_true h6, h10, h12, of_false h17, of_false h20,
    of_false h27⟩

/-- TBE-OP-5828: under `◇`, `CompactProfile0001001000101100000010000000` is realized. -/
theorem op5828 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100000010000000 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, _, h5, h6, h20, _⟩ :=
    (LargeSequentialCore.twentyCore d).2.1.2.2.1
  exact ⟨X, t, hc, ht, h2, of_false h5, of_true h6, h10, h12, of_false h17, of_true h20⟩

/-- TBE-OP-5829: under `◇`, `CompactProfile0001001000101100010000000000` is realized. -/
theorem op5829 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100010000000000 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, _, h5, h6, h20, h27⟩ :=
    (LargeSequentialCore.twentyCore d).2.1.2.1
  exact ⟨X, t, hc, ht, h2, of_false h5, of_true h6, h10, h12, of_true h17, of_false h20,
    of_false h27⟩

/-- TBE-OP-5830: under `◇`, `CompactProfile0001001000101100010000000001` is realized. -/
theorem op5830 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100010000000001 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, _, h5, h6, _, h27⟩ :=
    (LargeSequentialCore.fourCore d).2.1
  exact ⟨X, t, hc, ht, h2, of_false h5, of_true h6, h10, h12, of_true h17, of_true h27⟩

/-- TBE-OP-5831: under `◇`, `CompactProfile0001001000101100010010000000` is realized. -/
theorem op5831 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001001000101100010010000000 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, _, h5, h6, h20, _⟩ :=
    (LargeSequentialCore.twentyCore d).2.1.1
  exact ⟨X, t, hc, ht, h2, of_false h5, of_true h6, h10, h12, of_true h17, of_true h20⟩

/-- TBE-OP-5844: under `◇`, `CompactProfile0001011000101100000000000000` is realized. -/
theorem op5844 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100000000000000 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, h18, h5, _, h20, h27⟩ :=
    (LargeSequentialCore.twentyCore d).2.2.1.2.2.2.1
  exact ⟨X, t, hc, ht, h2, of_true h5, h10, h12, of_false h17, of_false h18, of_false h20,
    of_false h27⟩

/-- TBE-OP-5846: under `◇`, `CompactProfile0001011000101100000010000000` is realized. -/
theorem op5846 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100000010000000 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, h18, h5, _, h20, _⟩ :=
    (LargeSequentialCore.twentyCore d).2.2.1.2.2.1
  exact ⟨X, t, hc, ht, h2, of_true h5, h10, h12, of_false h17, of_false h18, of_true h20⟩

/-- TBE-OP-5847: under `◇`, `CompactProfile0001011000101100001000000000` is realized. -/
theorem op5847 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100001000000000 := by
  obtain ⟨X, t, hc, ht, h2, _, _, h12, h17, h18, _, _, h20, h27⟩ :=
    (LargeSequentialCore.twentyCore d).2.2.2.2.2.2.1
  exact ⟨X, t, hc, ht, h2, h12, of_false h17, of_true h18, of_false h20, of_false h27⟩

/-- TBE-OP-5849: under `◇`, `CompactProfile0001011000101100001010000000` is realized. -/
theorem op5849 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100001010000000 := by
  obtain ⟨X, t, hc, ht, h2, _, _, h12, h17, h18, _, _, h20, _⟩ :=
    (LargeSequentialCore.twentyCore d).2.2.2.2.2.1
  exact ⟨X, t, hc, ht, h2, h12, of_false h17, of_true h18, of_true h20⟩

/-- TBE-OP-5850: under `◇`, `CompactProfile0001011000101100010000000000` is realized. -/
theorem op5850 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100010000000000 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, h18, h5, _, h20, h27⟩ :=
    (LargeSequentialCore.twentyCore d).2.2.1.2.1
  exact ⟨X, t, hc, ht, h2, of_true h5, h10, h12, of_true h17, of_false h18, of_false h20,
    of_false h27⟩

/-- TBE-OP-5851: under `◇`, `CompactProfile0001011000101100010000000001` is realized. -/
theorem op5851 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100010000000001 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, h18, h5, _, _, h27⟩ :=
    (LargeSequentialCore.fourCore d).2.2.1
  exact ⟨X, t, hc, ht, h2, of_true h5, h10, h12, of_true h17, of_false h18, of_true h27⟩

/-- TBE-OP-5852: under `◇`, `CompactProfile0001011000101100010010000000` is realized. -/
theorem op5852 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100010010000000 := by
  obtain ⟨X, t, hc, ht, h2, _, h10, h12, h17, h18, h5, _, h20, _⟩ :=
    (LargeSequentialCore.twentyCore d).2.2.1.1
  exact ⟨X, t, hc, ht, h2, of_true h5, h10, h12, of_true h17, of_false h18, of_true h20⟩

/-- TBE-OP-5853: under `◇`, `CompactProfile0001011000101100011000000000` is realized. -/
theorem op5853 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100011000000000 := by
  obtain ⟨X, t, hc, ht, h2, _, _, h12, h17, h18, _, _, h20, h27⟩ :=
    (LargeSequentialCore.twentyCore d).2.2.2.2.1
  exact ⟨X, t, hc, ht, h2, h12, of_true h17, of_true h18, of_false h20, of_false h27⟩

/-- TBE-OP-5854: under `◇`, `CompactProfile0001011000101100011000000001` is realized. -/
theorem op5854 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100011000000001 := by
  obtain ⟨X, t, hc, ht, h2, _, _, h12, h17, h18, _, _, _, h27⟩ :=
    (LargeSequentialCore.fourCore d).2.2.2
  exact ⟨X, t, hc, ht, h2, h12, of_true h17, of_true h18, of_true h27⟩

/-- TBE-OP-5855: under `◇`, `CompactProfile0001011000101100011010000000` is realized. -/
theorem op5855 (d : OrdinalCombinatorics.Diamond) :
    CompactProfile0001011000101100011010000000 := by
  obtain ⟨X, t, hc, ht, h2, _, _, h12, h17, h18, _, _, h20, _⟩ :=
    (LargeSequentialCore.twentyCore d).2.2.2.1
  exact ⟨X, t, hc, ht, h2, h12, of_true h17, of_true h18, of_true h20⟩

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
open TopologyByExample.LargeSequentialCore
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
