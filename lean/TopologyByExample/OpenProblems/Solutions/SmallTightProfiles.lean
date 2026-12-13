/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.CompactHausdorff.StudyClassification
import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Operators.Sum

/-!
# Small compacta of countable tightness that fail sequential compactness

The seed hypotheses separate the external forcing arguments from the verified
operations and checks against all 598 candidate words.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.SmallTightProfiles

open Slices.CompactHausdorff Slices.CompactHausdorff.Witnesses
open CompactHausdorff

/-- Low bit first, in the order of the compact study. -/
def bits (n : Nat) (i : Fin 28) := n.testBit i.val

/-- The topological input from the small T-algebra models. -/
def Seed : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
    CardinalityAtMostContinuum X ∧ CountablyTightSpace X ∧ ¬ SeqCompactSpace X ∧
    ZeroDimensionalSpace X ∧ SeparableSpace X

private theorem coord {X : Type} [TopologicalSpace X] {r : Fin 28 → Bool}
    (h : studyRow X = r) (i : Fin 28) : studyProperty X i ↔ r i = true := by
  rw [← h]
  classical
  exact decide_eq_true_iff.symm

private def flags (s c z : Bool) (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧ CardinalityAtMostContinuum X ∧ CountablyTightSpace X ∧
    ¬ SeqCompactSpace X ∧ HasNontrivialConvergentSequence X ∧ ¬ CompletelyNormalSpace X ∧
    ¬ HereditarilySeparableSpace X ∧ (SeparableSpace X ↔ s = true) ∧
    (studyProperty X 6 ↔ c = true) ∧ (ZeroDimensionalSpace X ↔ z = true)

private theorem sums (h : Seed) (i : Fin 179)
    (h2 : witnessRows i 2 = true) (h10 : witnessRows i 10 = true)
    (h13 : witnessRows i 13 = true) (h17 : witnessRows i 17 = false)
    (h18 : witnessRows i 18 = false) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Nonempty Z ∧ ¬PreconnectedSpace Z ∧
      flags (witnessRows i 5) (witnessRows i 6) (witnessRows i 20) Z := by
  obtain ⟨Y, t, ⟨hc, ht⟩, hr⟩ := witnessRows_realised i
  obtain ⟨X, _, _, _, hx, hxt, hn, hz, hs⟩ := h
  have hq : HasNontrivialConvergentSequence Y := (coord hr 13).mpr h13
  obtain ⟨_, y, _⟩ := hq.out
  have : Nonempty Y := ⟨y⟩
  have : Nonempty X := by
    by_contra hem
    have := not_nonempty_iff.mp hem
    exact hn inferInstance
  refine ⟨X ⊕ Y, inferInstance, inferInstance, not_preconnectedSpace_sum,
    inferInstance, inferInstance, cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, (coord hr 2).mpr h2⟩,
    countablyTightSpace_sum_iff.mpr ⟨hxt, (coord hr 10).mpr h10⟩,
    fun h' ↦ hn (seqCompactSpace_sum_iff.mp h').1,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inr hq),
    fun h' ↦ Bool.eq_false_iff.mp h17 ((coord hr 17).mp (completelyNormalSpace_sum_iff.mp h').2),
    fun h' ↦ Bool.eq_false_iff.mp h18
      ((coord hr 18).mp (hereditarilySeparableSpace_sum_iff.mp h').2),
    separableSpace_sum_iff.trans ((and_iff_right hs).trans (coord hr 5)),
    ccc_sum_iff.trans
      ((and_iff_right countableChainCondition_of_separableSpace).trans (coord hr 6)),
    zeroDimensionalSpace_sum_iff.trans ((and_iff_right hz).trans (coord hr 20))⟩

private def word (s c z k : Bool) : ℕ :=
  (if s then 9324 else if c then 9292 else 9228) +
    (if z then 1048576 else 0) + (if k then 134217728 else 0)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
-- Exhaust the 598 words on the distinguishing coordinates.
private theorem unique_word : ∀ i : Fin 598, Candidates.candidates i 2 = true →
    Candidates.candidates i 10 = true → Candidates.candidates i 12 = false →
    Candidates.candidates i 13 = true → Candidates.candidates i 17 = false →
    Candidates.candidates i 18 = false →
    Candidates.rowValue i = word (Candidates.candidates i 5) (Candidates.candidates i 6)
      (Candidates.candidates i 20) (Candidates.candidates i 27) := by decide +kernel

private theorem realise {s c z k : Bool} {X : Type} [TopologicalSpace X]
    (h : flags s c z X) (hk : PreconnectedSpace X ↔ k = true) :
    bits (word s c z k) ∈ realisedRows := by
  obtain ⟨hc, ht, h2, h10, h12, h13, h17, h18, h5, h6, h20⟩ := h
  obtain ⟨i, hi⟩ := Classification.topology_cover X hc ht
  have hw := unique_word i ((coord hi 2).mp h2) ((coord hi 10).mp h10)
    (Bool.eq_false_iff.mpr (mt (coord hi 12).mpr h12)) ((coord hi 13).mp h13)
    (Bool.eq_false_iff.mpr (mt (coord hi 17).mpr h17))
    (Bool.eq_false_iff.mpr (mt (coord hi 18).mpr h18))
  rw [Bool.eq_iff_iff.mpr ((coord hi 5).symm.trans h5),
    Bool.eq_iff_iff.mpr ((coord hi 6).symm.trans h6),
    Bool.eq_iff_iff.mpr ((coord hi 20).symm.trans h20),
    Bool.eq_iff_iff.mpr ((coord hi 27).symm.trans hk)] at hw
  refine ⟨X, _, ⟨hc, ht⟩, hi.trans ?_⟩
  unfold Candidates.candidates
  rw [hw]
  rfl

private theorem cone {s c z : Bool} {X : Type} [TopologicalSpace X] [Nonempty X]
    (h : flags s c z X) : bits (word s c false true) ∈ realisedRows := by
  obtain ⟨hc, ht, h2, h10, h12, _, h17, h18, h5, h6, _⟩ := h
  apply realise (X := UniformCone X) _ (iff_of_true inferInstance rfl)
  exact ⟨UniformCone.compactSpace, inferInstance, uniformCone_cardinalityAtMostContinuum_iff.mpr h2,
    uniformCone_countablyTight_iff.mpr h10, mt uniformCone_seqCompact_iff.mp h12,
    uniformCone_hasNontrivialConvergentSequence,
    uniformCone_not_completelyNormal_of_not_perfectlyNormal (fun _ ↦ h17 inferInstance),
    mt uniformCone_hereditarilySeparable_iff.mp h18, uniformCone_separable_iff.trans h5,
    uniformCone_ccc_iff.trans h6, iff_of_false uniformCone_not_zeroDimensional (by decide)⟩

private theorem suslin {z : Bool} {X : Type} [TopologicalSpace X] [Nonempty X]
    (h : flags true true z X) (st : SuslinLine.ExistsBinarySouslinTree) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Nonempty Z ∧ ¬PreconnectedSpace Z ∧
      flags false true z Z := by
  obtain ⟨hc, ht, h2, h10, h12, h13, h17, h18, _, h6, h20⟩ := h
  let Y := SuslinDoubleArrow.ConditionalSpace st
  have := SuslinDoubleArrow.Conditional.compactSpace (h := st)
  have := SuslinDoubleArrow.Conditional.t2Space (h := st)
  have := SuslinDoubleArrow.Conditional.nonempty (h := st)
  have := SuslinDoubleArrow.Conditional.firstCountableTopology (h := st)
  refine ⟨X ⊕ Y, inferInstance, inferInstance, not_preconnectedSpace_sum, inferInstance,
    inferInstance, cardinalityAtMostContinuum_sum_iff.mpr
      ⟨h2, SuslinDoubleArrow.cardinalityAtMostContinuum (SuslinLine.chosenLine st)⟩,
    countablyTightSpace_sum_iff.mpr ⟨h10, sequential_countablyTight⟩,
    fun h' ↦ h12 (seqCompactSpace_sum_iff.mp h').1,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inl h13),
    fun h' ↦ h17 (completelyNormalSpace_sum_iff.mp h').1,
    fun h' ↦ h18 (hereditarilySeparableSpace_sum_iff.mp h').1,
    iff_of_false (fun h' ↦ SuslinDoubleArrow.Conditional.not_separableSpace
      (separableSpace_sum_iff.mp h').2) (by decide),
    iff_of_true (ccc_sum_iff.mpr ⟨h6.mpr rfl,
      SuslinDoubleArrow.Conditional.countableChainCondition⟩)
      rfl, zeroDimensionalSpace_sum_iff.trans
        ((and_iff_left SuslinDoubleArrow.Conditional.zeroDimensionalSpace).trans h20)⟩

/-- Nine complete words. Four sums use the numbered unconditional witnesses,
two further sums add the Suslin double arrow, and three cones connect them. -/
theorem nine (h : Seed) (st : SuslinLine.ExistsBinarySouslinTree) :
    bits 9228 ∈ realisedRows ∧ bits 1057804 ∈ realisedRows ∧ bits 134226956 ∈ realisedRows ∧
    bits 9324 ∈ realisedRows ∧ bits 1057900 ∈ realisedRows ∧ bits 134227052 ∈ realisedRows ∧
    bits 9292 ∈ realisedRows ∧ bits 1057868 ∈ realisedRows ∧ bits 134227020 ∈ realisedRows := by
  obtain ⟨_, _, _, hn, h0⟩ := sums h 5 rfl rfl rfl rfl rfl
  obtain ⟨_, _, _, hn', h1⟩ := sums h 34 rfl rfl rfl rfl rfl
  obtain ⟨_, _, _, hs, h2⟩ := sums h 6 rfl rfl rfl rfl rfl
  obtain ⟨_, _, _, hs', h3⟩ := sums h 35 rfl rfl rfl rfl rfl
  obtain ⟨_, _, _, hc, h4⟩ := suslin h2 st
  obtain ⟨_, _, _, hc', h5⟩ := suslin h3 st
  exact ⟨realise (k := false) h0 (iff_of_false hn (by decide)),
    realise (k := false) h1 (iff_of_false hn' (by decide)), cone h0,
    realise (k := false) h2 (iff_of_false hs (by decide)),
    realise (k := false) h3 (iff_of_false hs' (by decide)), cone h2,
    realise (k := false) h4 (iff_of_false hc (by decide)),
    realise (k := false) h5 (iff_of_false hc' (by decide)), cone h4⟩

open Cardinal FrontierMined

/-- The input from a binary T-algebra of height ω₁. The branch coding, not
the size of the Boolean algebra, is what bounds the cardinality. -/
def BranchModel (hs : Bool) : Prop :=
  2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧
  ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ Infinite X ∧
    Nonempty (X ↪ (OmegaOne → Bool)) ∧ ZeroDimensionalSpace X ∧ SeparableSpace X ∧
    CountablyTightSpace X ∧ ¬ HasNontrivialConvergentSequence X ∧
    (hs = true → HereditarilySeparableSpace X)

/-- Cardinal reduction and the positive sides for TBE-OP-4522 and TBE-OP-4836. -/
theorem branch_reduction {hs : Bool} (h : BranchModel hs) :
    Seed ∧ ChFrontier02CardLeCAndCountTightAndNotSeqCompact ∧
      (hs = true → ChFrontier35CardLeCAndNotSeqCompactAndHsep) := by
  obtain ⟨hp, X, t, hc, ht, hi, ⟨e⟩, hz, hs, hct, hn, hh⟩ := h
  have hcard : CardinalityAtMostContinuum X := by
    apply (Cardinal.mk_le_of_injective e.injective).trans
    simpa [mk_arrow, OmegaOne] using hp.le
  have hns : ¬ SeqCompactSpace X := fun _ ↦
    hn (seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr hi))
  exact ⟨⟨X, t, hc, ht, hcard, hct, hns, hz, hs⟩, ⟨X, t, hc, ht, hcard, hct, hns⟩,
    fun he ↦ ⟨X, t, hc, ht, hcard, hns, hh he⟩⟩

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2500000 in
-- Compare the small hereditarily separable profiles against the 598 candidates.
private theorem hs_unique : ∀ i : Fin 598, Candidates.candidates i 2 = true →
    Candidates.candidates i 12 = false → Candidates.candidates i 13 = true →
    Candidates.candidates i 17 = false → Candidates.candidates i 18 = true →
    Candidates.rowValue i = (if Candidates.candidates i 27 then 134489196
      else if Candidates.candidates i 20 then 1320044 else 271468) := by decide +kernel

private theorem hs_realise {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {k z : Bool} (h2 : CardinalityAtMostContinuum X) (h12 : ¬SeqCompactSpace X)
    (h13 : HasNontrivialConvergentSequence X) (h17 : ¬CompletelyNormalSpace X)
    (h18 : HereditarilySeparableSpace X) (h20 : ZeroDimensionalSpace X ↔ z = true)
    (h27 : PreconnectedSpace X ↔ k = true) :
    bits (if k then 134489196 else if z then 1320044 else 271468) ∈ realisedRows := by
  obtain ⟨i, hi⟩ := Classification.topology_cover X inferInstance inferInstance
  have hw := hs_unique i ((coord hi 2).mp h2) (Bool.eq_false_iff.mpr (mt (coord hi 12).mpr h12))
    ((coord hi 13).mp h13) (Bool.eq_false_iff.mpr (mt (coord hi 17).mpr h17)) ((coord hi 18).mp h18)
  rw [Bool.eq_iff_iff.mpr ((coord hi 20).symm.trans h20),
    Bool.eq_iff_iff.mpr ((coord hi 27).symm.trans h27)] at hw
  refine ⟨X, _, ⟨inferInstance, inferInstance⟩, hi.trans ?_⟩
  unfold Candidates.candidates
  rw [hw]
  rfl

/-- The opposite side for both questions, in particular under CH. -/
theorem exclude (h : 2 ^ (ℵ₁ : Cardinal.{0}) ≠ 𝔠) :
    ¬ ChFrontier02CardLeCAndCountTightAndNotSeqCompact ∧
      ¬ ChFrontier35CardLeCAndNotSeqCompactAndHsep := by
  constructor
  · rintro ⟨X, _, _, _, hx, _, hn⟩
    exact hn (not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact h hx)
  · rintro ⟨X, _, _, _, hx, hn, _⟩
    exact hn (not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact h hx)

private theorem hs_product {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Nonempty X] [ZeroDimensionalSpace X] [HereditarilySeparableSpace X]
    (hx : CardinalityAtMostContinuum X) (hn : ¬SeqCompactSpace X)
    (hp : ¬PerfectlyNormalSpace X) (i : Fin 179)
    (h2 : witnessRows i 2 = true) (h4 : witnessRows i 4 = true)
    (h13 : witnessRows i 13 = true) (h27 : witnessRows i 27 = false) :
    bits (if witnessRows i 20 then 1320044 else 271468) ∈ realisedRows := by
  obtain ⟨Y, t, ⟨hc, ht⟩, hr⟩ := witnessRows_realised i
  have hm : MetrizableSpace Y := (coord hr 4).mpr h4
  have hq : HasNontrivialConvergentSequence Y := (coord hr 13).mpr h13
  obtain ⟨f, y, hf, hy⟩ := hq.out
  have : Nonempty Y := ⟨y⟩
  have hns : ¬SeqCompactSpace (X × Y) := by
    intro h
    apply hn
    have h' := h.isSeqCompact_univ.image continuous_fst.seqContinuous
    rw [image_univ, Prod.fst_surjective.range_eq] at h'
    exact isSeqCompact_univ_iff.mp h'
  have hex : ∃ N, ∀ n : ℕ, f (n + N) ≠ y := by
    by_cases h : y ∈ range f
    · obtain ⟨j, rfl⟩ := h
      exact ⟨j+1, fun n h ↦ by have := hf h; omega⟩
    exact ⟨0, fun n hh ↦ h ⟨_, hh⟩⟩
  obtain ⟨N, hN⟩ := hex
  have hyc : CardinalityAtMostContinuum Y := (coord hr 2).mpr h2
  exact hs_realise (X := X × Y) (k := false) (z := witnessRows i 20)
    (cardinalityAtMostContinuum_prod hx hyc) hns
    (hasNontrivialConvergentSequence_prod_iff.mpr (.inr hq))
    (not_completelyNormalSpace_prod hp (hy.comp (Filter.tendsto_add_atTop_nat N)) hN)
    product_hereditarilySeparable_of_secondCountable_right
    (zeroDimensionalSpace_prod_iff.trans
      ((and_iff_right (inferInstance : ZeroDimensionalSpace X)).trans (coord hr 20)))
    (iff_of_false (fun h ↦ Bool.eq_false_iff.mp h27
      ((coord hr 27).mp (preconnectedSpace_prod_iff.mp h).2)) (by decide))

/-- Three more complete profiles using the hereditary separability conclusion
from the second claim in the proof of Dow's Theorem 4.4. -/
theorem three (h : BranchModel true) :
    bits 1320044 ∈ realisedRows ∧ bits 271468 ∈ realisedRows ∧ bits 134489196 ∈ realisedRows := by
  obtain ⟨he, X, t, hc, ht, hi, ⟨e⟩, hz, _, _, hn, hh⟩ := h
  have hcard : CardinalityAtMostContinuum X := by
    apply (Cardinal.mk_le_of_injective e.injective).trans
    simpa [mk_arrow, OmegaOne] using he.le
  have hns : ¬ SeqCompactSpace X := fun _ ↦
    hn (seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr hi))
  have hp : ¬PerfectlyNormalSpace X := by
    intro h
    have : FirstCountableTopology X :=
      firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
    exact hns inferInstance
  have := hh rfl
  have : CompactSpace (UniformCone X) := UniformCone.compactSpace
  exact ⟨hs_product hcard hns hp 127 rfl rfl rfl rfl, hs_product hcard hns hp 125 rfl rfl rfl rfl,
    hs_realise (X := UniformCone X) (k := true) (z := false)
      (uniformCone_cardinalityAtMostContinuum_iff.mpr hcard)
      (mt uniformCone_seqCompact_iff.mp hns) uniformCone_hasNontrivialConvergentSequence
      (uniformCone_not_completelyNormal_of_not_perfectlyNormal hp)
      (uniformCone_hereditarilySeparable_iff.mpr (hh rfl))
      (iff_of_false uniformCone_not_zeroDimensional (by decide)) (iff_of_true inferInstance rfl)⟩

end TopologyByExample.OpenProblems.Solutions.SmallTightProfiles

