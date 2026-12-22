/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CohenAndRandomTopology
public import TopologyByExample.Theorems.QSetExtent
public import TopologyByExample.Theorems.RothbergerBounds
public import TopologyByExample.Theorems.SplittingCategory
public import TopologyByExample.Theorems.SplittingCompactness
import TopologyByExample.Spaces.SuslinLine
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Simultaneous topological implications of set-theoretic hypotheses

Three pairs of familiar universal statements have incompatible conclusions. The
remaining four statements concern compacta of size at most the continuum, compact
S-spaces, ordered spaces and category. Martin's axiom at ℵ₁ with continuum ℵ₂ gives
seven successes. In the other direction a small dominating family, a Luzin set,
a Souslin tree and a cardinal arithmetic equality give eight failures. An uncountable
Q-set decides whether a ninth statement fails.

These are implications of the stated hypotheses. The construction of models of
set theory is separate from the implications proved here.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.TopologicalAlternatives

open CardinalCharacteristics CohenAndRandomTopology SetTheory

/-- Countably compact spaces of weight at most ℵ₁ are sequentially compact. -/
def SmallWeightSequences : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CountablyCompactSpace X],
    (∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ aleph 1) → SeqCompactSpace X

/-- Sequentially compact dyadic compacta are metrizable. -/
def DyadicMetrizability : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DyadicSpace X], SeqCompactSpace X → MetrizableSpace X

/-- Lindelöf spaces of size at most ℵ₁ are Rothberger. -/
def SmallLindelofRothberger : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [LindelofSpace X],
    #X ≤ aleph 1 → CoverGames.Wins .point .one .sequence X

/-- Metrizable Rothberger spaces are countable. -/
def MetrizableRothbergerCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [MetrizableSpace X],
    CoverGames.Wins .point .one .sequence X → Countable X

/-- Compact Hausdorff spaces of size at most the continuum are sequentially compact. -/
def ContinuumSizeSequences : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X],
    CardinalityAtMostContinuum X → SeqCompactSpace X

/-- Hereditarily separable compact Hausdorff spaces are perfectly normal. -/
def HereditarilySeparablePerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [HereditarilySeparableSpace X], PerfectlyNormalSpace X

/-- Every linearly orderable space with the countable chain condition is separable. -/
def OrderedSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) →
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) → SeparableSpace X

/-- Crowded separable metrizable spaces of size at most ℵ₁ are meagre in themselves. -/
def SmallCrowdedMeagre : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [MetrizableSpace X] [SeparableSpace X],
    ¬HasIsolatedPoint X → #X ≤ aleph 1 → IsMeagre (univ : Set X)

/-- The first three pairs force at least one success and at least three failures. -/
theorem restrictions :
    (SmallWeightSequences ↔ ¬DyadicMetrizability) ∧
    (SmallNormalCompactness → ¬SmallNormalExtent) ∧
    (SmallLindelofRothberger → ¬MetrizableRothbergerCountable) := by
  refine ⟨smallWeight_seqCompact_iff_not_dyadic_metrizable,
    SmallNormalCompactness.not_smallNormalExtent, fun h hmetr ↦ ?_⟩
  open MrowkaQSetConstruction in
    exact cantorQ_uncountable (countable_coe_iff.mp
      (hmetr cantorQ (h cantorQ cantorQ_card.le)))

/-- The small-weight law is equivalent to a large splitting number. -/
theorem smallWeightSequences_iff : SmallWeightSequences ↔ aleph 1 < splittingNumber := by
  constructor
  · intro h
    have : CountablyCompactSpace CantorCubeOmegaOne.Space :=
      ⟨CantorCubeOmegaOne.compactSpace.isCompact_univ.isCountablyCompact⟩
    exact CantorCubeOmegaOne.seqCompactSpace_iff_aleph_one_lt_splittingNumber.mp
      (h _ CantorCubeOmegaOne.exists_basis_card_le_aleph_one)
  · rintro hs X _ _ ⟨B, hb, hc⟩
    exact seqCompactSpace_of_basis_lt_splittingNumber hb (hc.trans_lt hs)

/-- The tower bound is sufficient for the continuum-size law. -/
theorem continuumSizeSequences_of_lt_two_pow_towerNumber (h : 𝔠 < 2 ^ towerNumber) :
    ContinuumSizeSequences := by
  intro X _ _ _ hx
  by_contra hn
  have hle := CompactHausdorff.two_pow_towerNumber_le_mk_of_compact_t2_not_seqCompact hn
  rw [lift_id] at hle
  exact h.not_ge (hle.trans hx)

/-- The cube with 𝔰 coordinates forces a necessary cardinal inequality. -/
theorem ContinuumSizeSequences.lt_two_pow_splittingNumber (h : ContinuumSizeSequences) :
    𝔠 < 2 ^ splittingNumber := by
  by_contra! hle
  let I := splittingNumber.ord.ToType
  have hi : #I = splittingNumber := by simp [I]
  have hc : CardinalityAtMostContinuum (I → Bool) := by
    change #(I → Bool) ≤ 𝔠
    rwa [mk_arrow, lift_id, lift_id, mk_bool, hi]
  exact hi.not_lt ((seqCompactSpace_cantorCube_iff I).mp (h _ hc))

/-- If the two thresholds agree, the cardinal inequality is exact. -/
theorem continuumSizeSequences_iff_of_tower_eq_splitting (h : towerNumber = splittingNumber) :
    ContinuumSizeSequences ↔ 𝔠 < 2 ^ splittingNumber :=
  ⟨ContinuumSizeSequences.lt_two_pow_splittingNumber, fun hc ↦
    continuumSizeSequences_of_lt_two_pow_towerNumber (h.symm ▸ hc)⟩

/-- The strict power inequality gives the extent and continuum-size laws together. -/
theorem of_continuum_lt_two_pow_aleph_one (hc : 𝔠 < (2 : Cardinal.{0}) ^ aleph 1) :
    SmallNormalExtent ∧ ContinuumSizeSequences :=
  ⟨smallNormalExtent_of_continuum_lt_two_pow_aleph_one hc,
    continuumSizeSequences_of_lt_two_pow_towerNumber
      (hc.trans_le (power_le_power_left two_ne_zero aleph_one_le_towerNumber))⟩

/-- A further implication between the two compactness assertions. -/
theorem smallWeightSequences_of_smallNormalCompactness (h : SmallNormalCompactness) :
    SmallWeightSequences :=
  smallWeightSequences_iff.mpr ((smallNormalCompactness_iff.mp h).trans_le
    towerNumber_le_splittingNumber)

/-- Category uniformity is exactly the threshold for the assertion about crowded spaces. -/
theorem smallCrowdedMeagre_iff : SmallCrowdedMeagre ↔ meagreUniformityNumber ≠ aleph 1 := by
  constructor
  · intro h hnon
    obtain ⟨A, ha, hno, hm⟩ :=
      meagreUniformityNumber_eq_aleph_one_exists_crowded_secondCategory_aleph_one hnon
    exact hm (h A hno ha.le)
  intro h X _ _ _ hno hx
  exact not_secondCategory_of_separable_metrizable_noIsolated_mk_lt_nonMeagre hno (by
    rw [lift_id]
    exact hx.trans_lt (aleph_one_le_meagreUniformityNumber.lt_of_ne h.symm))

/-- Large splitting forces the category law as well. -/
theorem SmallWeightSequences.smallCrowdedMeagre (h : SmallWeightSequences) :
    SmallCrowdedMeagre :=
  smallCrowdedMeagre_iff.mpr
    ((smallWeightSequences_iff.mp h).trans_le splittingNumber_le_meagreUniformityNumber).ne'

/-- The compactness law forces the positive Rothberger law for small spaces. -/
theorem smallLindelofRothberger_of_smallNormalCompactness (h : SmallNormalCompactness) :
    SmallLindelofRothberger := by
  have ht := smallNormalCompactness_iff.mp h
  have hp : aleph 1 < pseudoIntersectionNumber :=
    aleph_one_le_pseudoIntersectionNumber.lt_of_ne fun he ↦ ht.ne'
      (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp he.symm)
  intro X _ _ hx
  exact rothberger_of_lt_pseudoIntersectionNumber (hx.trans_lt hp)

/-- At the small bounding number the scale example contradicts the countability law. -/
theorem not_metrizableRothbergerCountable_of_bounding (hb : boundingNumber = aleph 1) :
    ¬MetrizableRothbergerCountable := by
  obtain ⟨A, ha, hr⟩ := ScaleSets.exists_rothberger_of_boundingNumber_eq hb
  intro h
  have := h A hr
  exact aleph0_lt_aleph_one.not_ge (ha.ge.trans mk_le_aleph0)

/-- Of the compactness law, the countability law and the failure of the category law,
at most one can hold. Hence no two truth assignments satisfying these restrictions
can be opposite on all three questions. -/
theorem threeWayRestriction :
    (SmallNormalCompactness → ¬MetrizableRothbergerCountable ∧ SmallCrowdedMeagre) ∧
    (MetrizableRothbergerCountable → SmallCrowdedMeagre) := by
  refine ⟨fun hc ↦ ⟨restrictions.2.2 (smallLindelofRothberger_of_smallNormalCompactness hc),
    (smallWeightSequences_of_smallNormalCompactness hc).smallCrowdedMeagre⟩, ?_⟩
  intro hz
  exact smallCrowdedMeagre_iff.mpr fun hm ↦ not_metrizableRothbergerCountable_of_bounding
    (meagreUniformityNumber_eq_aleph_one_implies_boundingNumber_eq_aleph_one hm) hz

/-- A large covering number makes all small Lindelöf spaces Rothberger. -/
theorem smallLindelofRothberger_of_covering (h : meagreCoveringNumber ≠ aleph 1) :
    SmallLindelofRothberger := by
  intro X _ _ hx
  exact lindelof_rothberger_of_mk_lt_meagreCoveringNumber (by
    rw [lift_id]
    exact hx.trans_lt (aleph_one_le_meagreCoveringNumber.lt_of_ne h.symm))

/-- The covering number is the exact threshold for the small Lindelöf selection law. -/
theorem smallLindelofRothberger_iff :
    SmallLindelofRothberger ↔ meagreCoveringNumber ≠ aleph 1 := by
  refine ⟨fun h hc ↦ ?_, smallLindelofRothberger_of_covering⟩
  obtain ⟨A, ha, hn⟩ := exists_not_rothberger_at_meagreCoveringNumber
  exact hn (h A (ha.trans hc).le)

/-- A small dominating family gives a small Lindelöf space which is not even Menger. -/
theorem not_smallLindelofRothberger_of_dominating (h : dominatingNumber = aleph 1) :
    ¬SmallLindelofRothberger := by
  obtain ⟨A, ha, hnm⟩ := dominatingNumber_eq_aleph_one_exists_not_menger_baire_aleph_one h
  exact fun hr ↦ hnm (hr A ha.le).finite

/-- Martin's axiom at ℵ₁ gives six assertions together. -/
theorem of_maAlephOne (h : MartinsAxiomKappa (aleph 1)) :
    SmallWeightSequences ∧ SmallNormalCompactness ∧ SmallLindelofRothberger ∧
      HereditarilySeparablePerfectlyNormal ∧ OrderedSeparable ∧ SmallCrowdedMeagre := by
  have ht := (aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne h).trans_le
    pseudoIntersectionNumber_le_towerNumber
  have hc := smallNormalCompactness_iff.mpr ht
  refine ⟨smallWeightSequences_of_smallNormalCompactness hc, hc,
    smallLindelofRothberger_of_covering
      (maAlephOne_implies_not_meagreCoveringNumber_eq_aleph_one h),
    ?_, ?_,
    smallCrowdedMeagre_iff.mpr (maAlephOne_implies_not_meagreUniformityNumber_eq_aleph_one h)⟩
  · intro X _ _ _ _
    exact CompactHausdorff.maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal h
  · intro X _ ho hccc
    exact CompactHausdorff.maAlephOne_compact_t2_linearlyOrderable_ccc_separable h ho hccc

/-- At continuum ℵ₂ the tower bound, the compact S-space law and the ordered-space law
characterise simultaneous validity of the seven conclusions. -/
theorem simultaneous_iff_of_continuum (hc : continuum.{0} = aleph 2) :
    (SmallWeightSequences ∧ SmallNormalCompactness ∧ SmallLindelofRothberger ∧
      HereditarilySeparablePerfectlyNormal ∧ OrderedSeparable ∧ SmallCrowdedMeagre ∧
      ContinuumSizeSequences) ↔ aleph 1 < towerNumber ∧
      HereditarilySeparablePerfectlyNormal ∧ OrderedSeparable := by
  constructor
  · rintro ⟨-, c, -, k, o, -, -⟩
    exact ⟨smallNormalCompactness_iff.mp c, k, o⟩
  rintro ⟨ht, k, o⟩
  have c := smallNormalCompactness_iff.mpr ht
  have w := smallWeightSequences_of_smallNormalCompactness c
  refine ⟨w, c, smallLindelofRothberger_of_smallNormalCompactness c, k, o,
    w.smallCrowdedMeagre, fun X _ _ _ hx ↦ ?_⟩
  have ht : towerNumber = 𝔠 := by
    refine le_antisymm TopologyByExample.towerNumber_le_continuum ?_
    rw [hc, show (2 : Ordinal) = 1 + 1 by norm_num, ← succ_aleph]
    exact Order.succ_le_of_lt ht
  exact CompactHausdorff.towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact ht hx

/-- With continuum ℵ₂ the seven compatible conclusions hold together. -/
theorem of_maAlephOne_continuum (h : MartinsAxiomKappa (aleph 1))
    (hc : continuum.{0} = aleph 2) :
    SmallWeightSequences ∧ SmallNormalCompactness ∧ SmallLindelofRothberger ∧
      HereditarilySeparablePerfectlyNormal ∧ OrderedSeparable ∧ SmallCrowdedMeagre ∧
      ContinuumSizeSequences := by
  obtain ⟨-, c, -, k, o, -⟩ := of_maAlephOne h
  exact (simultaneous_iff_of_continuum hc).mpr ⟨smallNormalCompactness_iff.mp c, k, o⟩

/-- A small bounding family permits a compact S-space. -/
theorem not_perfectlyNormal_of_boundingNumber_eq (hb : boundingNumber = aleph 1) :
    ¬HereditarilySeparablePerfectlyNormal := by
  intro h
  have : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  have : LocallyCompactSpace TodorcevicStrongSSpace := TodorcevicStrongSSpace.locallyCompactSpace hb
  have := onePoint_todorcevicStrongS_hereditarilySeparable hb
  have := h OnePointTodorcevicStrongS
  exact onePoint_todorcevicStrongS_not_firstCountable hb
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

private theorem power_eq_of_not_lt (h : ¬𝔠 < (2 : Cardinal.{0}) ^ aleph 1) :
    (2 : Cardinal.{0}) ^ aleph 1 = 𝔠 :=
  (not_lt.mp h).antisymm (two_power_aleph0.symm.le.trans
    (power_le_power_left two_ne_zero aleph0_lt_aleph_one.le))

/-- Simultaneous failure of the seven conclusions of Martin's axiom with continuum ℵ₂
is equivalent to four conditions, without any assumption on the continuum. -/
theorem simultaneous_failures_iff :
    (¬SmallWeightSequences ∧ ¬SmallNormalCompactness ∧ ¬SmallLindelofRothberger ∧
      ¬HereditarilySeparablePerfectlyNormal ∧ ¬OrderedSeparable ∧ ¬SmallCrowdedMeagre ∧
      ¬ContinuumSizeSequences) ↔
    ((2 : Cardinal.{0}) ^ aleph 1 = 𝔠 ∧ meagreCoveringNumber = aleph 1 ∧
      meagreUniformityNumber = aleph 1 ∧ ¬OrderedSeparable) := by
  rw [smallLindelofRothberger_iff, smallCrowdedMeagre_iff, not_not, not_not]
  constructor
  · rintro ⟨-, -, hcov, -, ho, hm, ht⟩
    exact ⟨power_eq_of_not_lt fun h ↦ ht (of_continuum_lt_two_pow_aleph_one h).2, hcov, hm, ho⟩
  rintro ⟨hp, hcov, hm, ho⟩
  have hs := (splittingNumber_le_meagreUniformityNumber.trans_eq hm).antisymm
    aleph_one_le_splittingNumber
  have hw : ¬SmallWeightSequences := fun h ↦ (smallWeightSequences_iff.mp h).ne' hs
  have hb := meagreUniformityNumber_eq_aleph_one_implies_boundingNumber_eq_aleph_one hm
  refine ⟨hw, fun h ↦ hw (smallWeightSequences_of_smallNormalCompactness h), hcov,
    not_perfectlyNormal_of_boundingNumber_eq hb, ho, hm, fun h ↦ ?_⟩
  exact h.lt_two_pow_splittingNumber.ne' (hs.symm ▸ hp)

/-- For nine failures replace the power equality by an uncountable Q-set. The failure of
the metrizable countability law is already forced by the small category uniformity. -/
theorem nine_failures_iff :
    ((¬SmallWeightSequences ∧ ¬SmallNormalCompactness ∧ ¬SmallLindelofRothberger ∧
      ¬HereditarilySeparablePerfectlyNormal ∧ ¬OrderedSeparable ∧ ¬SmallCrowdedMeagre ∧
      ¬ContinuumSizeSequences) ∧ ¬SmallNormalExtent ∧ ¬MetrizableRothbergerCountable) ↔
    ((∃ Q : Set (ℕ → Bool), ¬Q.Countable ∧ IsQSubset Q) ∧ meagreCoveringNumber = aleph 1 ∧
      meagreUniformityNumber = aleph 1 ∧ ¬OrderedSeparable) := by
  rw [simultaneous_failures_iff]
  constructor
  · rintro ⟨⟨-, hcov, hm, ho⟩, he, -⟩
    exact ⟨of_not_not fun h ↦ he (smallNormalExtent_iff.mpr h), hcov, hm, ho⟩
  rintro ⟨hq, hcov, hm, ho⟩
  have he : ¬SmallNormalExtent := fun h ↦ smallNormalExtent_iff.mp h hq
  have hp := power_eq_of_not_lt (fun h ↦ he (smallNormalExtent_of_continuum_lt_two_pow_aleph_one h))
  exact ⟨⟨hp, hcov, hm, ho⟩, he, fun h ↦ smallCrowdedMeagre_iff.mp (threeWayRestriction.2 h) hm⟩

/-- The hypotheses common to the four category models already imply five failures. -/
theorem of_small_characteristics (hb : boundingNumber = aleph 1)
    (hs : splittingNumber = aleph 1) (hc : (2 : Cardinal.{0}) ^ aleph 1 = 𝔠)
    (ht : SuslinLine.ExistsBinarySouslinTree) :
    DyadicMetrizability ∧ ¬SmallWeightSequences ∧ ¬SmallNormalCompactness ∧
      ¬HereditarilySeparablePerfectlyNormal ∧ ¬OrderedSeparable ∧ ¬ContinuumSizeSequences := by
  have hw : ¬SmallWeightSequences := fun h ↦ (smallWeightSequences_iff.mp h).ne' hs
  refine ⟨of_not_not (fun h ↦ hw (restrictions.1.mpr h)), hw,
    fun h ↦ hw (smallWeightSequences_of_smallNormalCompactness h),
    not_perfectlyNormal_of_boundingNumber_eq hb, ?_, ?_⟩
  · exact fun h ↦ SuslinLine.not_separableSpace ht
      (h _ (SuslinLine.exists_linearOrder_orderTopology ht) (SuslinLine.countableChainCondition ht))
  · have := CantorCubeOmegaOne.compactSpace
    have := CantorCubeOmegaOne.t2Space
    exact fun h ↦ CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one hs
      (h _ (CantorCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one hc))

/-- Eight failures together. Countable extent is the only question left by this conclusion. -/
theorem of_dominatingNumber_eq_luzin (hd : dominatingNumber = aleph 1)
    (hl : ExistsLuzinSet) (hc : (2 : Cardinal.{0}) ^ aleph 1 = 𝔠)
    (ht : SuslinLine.ExistsBinarySouslinTree) :
    DyadicMetrizability ∧ ¬SmallWeightSequences ∧ ¬SmallNormalCompactness ∧
      ¬SmallLindelofRothberger ∧ ¬HereditarilySeparablePerfectlyNormal ∧ ¬OrderedSeparable ∧
      ¬SmallCrowdedMeagre ∧ ¬ContinuumSizeSequences ∧ ¬MetrizableRothbergerCountable := by
  obtain ⟨d, w, c, k, o, t⟩ := of_small_characteristics
    (dominatingNumber_eq_aleph_one_implies_boundingNumber_eq_aleph_one hd)
    (dominatingNumber_eq_aleph_one_implies_splittingNumber_eq_aleph_one hd) hc ht
  obtain ⟨B, hb, hno, hr, hm, -⟩ :=
    existsLuzinSet_exists_crowded_rothberger_secondCategory_not_hurewicz hl
  refine ⟨d, w, c, not_smallLindelofRothberger_of_dominating hd, k, o,
    fun h ↦ hm (h B hno hb.le), t, ?_⟩
  intro h
  have := h B hr
  exact aleph0_lt_aleph_one.not_ge (hb.ge.trans mk_le_aleph0)

end TopologyByExample.TopologicalAlternatives
