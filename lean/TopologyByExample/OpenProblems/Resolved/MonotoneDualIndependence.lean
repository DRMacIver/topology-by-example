/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Resolved.MonotoneDual
import Mathlib.Data.W.Cardinal
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RankedSupports
import TopologyByExample.Theorems.CardinalityBoundCoverage
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.LindelofCharacterBound
import TopologyByExample.Theorems.Separation

/-!
# Monotone dual countability of classical spaces is independent of ZFC

Under the continuum hypothesis every first-countable Lindelöf Hausdorff space is monotonically
dually countable, since it has at most `𝔠 = ℵ₁` points. If `𝔟 > ℵ₁`, no first-countable `T₁`
space with `𝔠` points is. This settles, in both directions, the questions of J. E. Porter
(Q&A Gen. Topology 28 (2010), Questions 8–10) on the Cantor set, the irrationals, the Sorgenfrey
line, the double arrow, the lexicographic square, separable metrizable spaces, first-countable
Lindelöf spaces and separable GO-spaces.

Question 14, whether monotonically dually countable spaces are D-spaces, also has both answers:
no under the continuum hypothesis, by a Lindelöf space of size `𝔠` that is not a D-space
(B. Tsaban, arXiv:2609.08039), and yes if `𝔟 > ℵ₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.CardinalCharacteristics TopologyByExample.Cardinals
open TopologyByExample.OpenProblems.QagtPartQ1
open TopologyByExample.Forcing

local notation "𝔟" => TopologyByExample.CardinalCharacteristics.boundingNumber

namespace TopologyByExample.OpenProblems.Resolved.MonotoneDualCountability

/-! ### The two general statements -/

private theorem bounding_gt (h : ¬ 𝔟 = ℵ₁) : ℵ₁ < 𝔟 :=
  lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm h)

/-- Under CH, first-countable Lindelöf Hausdorff spaces are monotonically dually countable. -/
theorem of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) (X : Type) [TopologicalSpace X] [T2Space X]
    [FirstCountableTopology X] [LindelofSpace X] : IsMonotonicallyDuallyCountable X :=
  of_card_le <| (mk_le_card X).trans <|
    (card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0
    (character_eq_aleph0_iff.mpr inferInstance).le
    (lindelofDegree_eq_aleph0_iff.mpr inferInstance).le).trans hCH.le

/-- If `𝔟 ≠ ℵ₁`, first-countable `T₁` spaces with at least `𝔠` points are not monotonically
dually countable. -/
theorem not_of_continuum_le (h : ¬ 𝔟 = ℵ₁) (X : Type) [TopologicalSpace X] [T1Space X]
    [FirstCountableTopology X] (hX : 𝔠 ≤ #X) : ¬ IsMonotonicallyDuallyCountable X :=
  not_of_lt_card (bounding_gt h)
    (((bounding_gt h).trans_le boundingNumber_le_continuum).trans_le hX)

private theorem continuum_le_cantor : 𝔠 ≤ #(ℕ → Bool) := by simp

private theorem continuum_le_baire : 𝔠 ≤ #(ℕ → ℕ) := by simp

private theorem continuum_le_sorgenfrey : 𝔠 ≤ #SorgenfreyLine := Cardinal.mk_real.ge

/-- The two directions together, from hypotheses certified consistent with ZFC. -/
@[expose] def splitOf {P : Prop} (hp : Cardinal.continuum.{0} = ℵ₁ → P)
    (hn : ¬ 𝔟 = ℵ₁ → ¬ P) : SplitByConsistentHypotheses P where
  pos := Cardinal.continuum.{0} = ℵ₁
  neg := ¬ 𝔟 = ℵ₁
  posConsistent := chIndependentOfZFC.toConsistentWithZFC
  negConsistent := boundingNumberEqAleph1IndependentOfZFC.consistentNot
  of_pos := hp
  not_of_neg := hn

/-! ### The Cantor set, the irrationals and the Sorgenfrey line -/

/-- TBE-OP-1400 under CH: the Cantor set is monotonically dually countable. -/
theorem op1400_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PorterCantorSetMonotonicallyDuallyCountable := of_ch hCH _

/-- TBE-OP-1400 if `𝔟 ≠ ℵ₁`: the Cantor set is not monotonically dually countable. -/
theorem op1400_not (h : ¬ 𝔟 = ℵ₁) : ¬ PorterCantorSetMonotonicallyDuallyCountable :=
  not_of_continuum_le h _ continuum_le_cantor

/-- TBE-OP-1400: both answers follow from hypotheses consistent with ZFC. -/
@[expose] def op1400 : SplitByConsistentHypotheses PorterCantorSetMonotonicallyDuallyCountable :=
  splitOf op1400_of_ch op1400_not

/-- TBE-OP-3083 under CH: the irrationals are monotonically dually countable. -/
theorem op3083_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PorterIrrationalsMonotonicallyDuallyCountable := of_ch hCH _

/-- TBE-OP-3083 if `𝔟 ≠ ℵ₁`: the irrationals are not monotonically dually countable. -/
theorem op3083_not (h : ¬ 𝔟 = ℵ₁) :
    ¬ PorterIrrationalsMonotonicallyDuallyCountable :=
  not_of_continuum_le h _ continuum_le_baire

/-- TBE-OP-3083: both answers follow from hypotheses consistent with ZFC. -/
@[expose] def op3083 : SplitByConsistentHypotheses PorterIrrationalsMonotonicallyDuallyCountable :=
  splitOf op3083_of_ch op3083_not

/-- TBE-OP-3084 under CH: the Sorgenfrey line is monotonically dually countable. -/
theorem op3084_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PorterSorgenfreyLineMonotonicallyDuallyCountable := of_ch hCH _

/-- TBE-OP-3084 if `𝔟 ≠ ℵ₁`: the Sorgenfrey line is not monotonically dually countable. -/
theorem op3084_not (h : ¬ 𝔟 = ℵ₁) :
    ¬ PorterSorgenfreyLineMonotonicallyDuallyCountable :=
  not_of_continuum_le h _ continuum_le_sorgenfrey

/-- TBE-OP-3084: both answers follow from hypotheses consistent with ZFC. -/
@[expose] def op3084 :
    SplitByConsistentHypotheses PorterSorgenfreyLineMonotonicallyDuallyCountable :=
  splitOf op3084_of_ch op3084_not

/-! ### The double arrow and the lexicographic square -/

/-- TBE-OP-3484 under CH: the double arrow is monotonically dually countable. -/
theorem op3484_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PorterDoubleArrowMonotonicallyDuallyCountable := of_ch hCH _

/-- TBE-OP-3484 if `𝔟 ≠ ℵ₁`: the double arrow is not monotonically dually countable. -/
theorem op3484_not (h : ¬ 𝔟 = ℵ₁) :
    ¬ PorterDoubleArrowMonotonicallyDuallyCountable :=
  not_of_continuum_le h _ (PowerCardinalities.doubleArrow : #DoubleArrow = 𝔠).ge

/-- TBE-OP-3484: both answers follow from hypotheses consistent with ZFC. -/
@[expose] def op3484 : SplitByConsistentHypotheses PorterDoubleArrowMonotonicallyDuallyCountable :=
  splitOf op3484_of_ch op3484_not

/-- TBE-OP-3847 under CH: the lexicographic square is monotonically dually countable. -/
theorem op3847_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PorterLexicographicSquareMonotonicallyDuallyCountable := of_ch hCH _

/-- TBE-OP-3847 if `𝔟 ≠ ℵ₁`: the lexicographic square is not monotonically dually countable. -/
theorem op3847_not (h : ¬ 𝔟 = ℵ₁) :
    ¬ PorterLexicographicSquareMonotonicallyDuallyCountable :=
  not_of_continuum_le h _
    (CardinalityBoundCoverage.lexicographicSquare : #LexicographicSquare = 𝔠).ge

/-- TBE-OP-3847: both answers follow from hypotheses consistent with ZFC. -/
@[expose] def op3847 :
    SplitByConsistentHypotheses PorterLexicographicSquareMonotonicallyDuallyCountable :=
  splitOf op3847_of_ch op3847_not

/-! ### The three classes of spaces -/

/-- TBE-OP-2244 under CH: separable metrizable spaces are monotonically dually countable. -/
theorem op2244_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PorterSeparableMetricMonotonicallyDuallyCountable := by
  intro X _ hs hm
  let := metrizableSpaceMetric X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  exact of_ch hCH X

/-- TBE-OP-2244 if `𝔟 ≠ ℵ₁`: the Cantor set is a counterexample. -/
theorem op2244_not (h : ¬ 𝔟 = ℵ₁) :
    ¬ PorterSeparableMetricMonotonicallyDuallyCountable :=
  fun hp ↦ op1400_not h (hp _ inferInstance inferInstance)

/-- TBE-OP-2244: both answers follow from hypotheses consistent with ZFC. -/
@[expose] def op2244 :
    SplitByConsistentHypotheses PorterSeparableMetricMonotonicallyDuallyCountable :=
  splitOf op2244_of_ch op2244_not

/-- TBE-OP-2695 under CH: regular first-countable Lindelöf `T₁` spaces are monotonically dually
countable. -/
theorem op2695_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PorterFirstCountableLindelofMonotonicallyDuallyCountable := by
  intro X _ _ _ _ _
  exact of_ch hCH X

/-- TBE-OP-2695 if `𝔟 ≠ ℵ₁`: the Cantor set is a counterexample. -/
theorem op2695_not (h : ¬ 𝔟 = ℵ₁) :
    ¬ PorterFirstCountableLindelofMonotonicallyDuallyCountable :=
  fun hp ↦ op1400_not h (hp _ inferInstance inferInstance inferInstance inferInstance)

/-- TBE-OP-2695: both answers follow from hypotheses consistent with ZFC. -/
@[expose] def op2695 :
    SplitByConsistentHypotheses PorterFirstCountableLindelofMonotonicallyDuallyCountable :=
  splitOf op2695_of_ch op2695_not

private theorem generalizedOrdered {X : Type} [TopologicalSpace X] (h : IsGOSpace X) :
    GeneralizedOrderedSpace X := by
  obtain ⟨_, o, B, hb, hc⟩ := h
  refine ⟨o, fun x U hu ↦ ?_⟩
  obtain ⟨V, hv, hx, hs⟩ := hb.mem_nhds_iff.mp hu
  exact ⟨V, (hb.isOpen hv).mem_nhds hx, hc V hv, hs⟩

/-- TBE-OP-3485 under CH: separable GO-spaces are monotonically dually countable. -/
theorem op3485_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PorterSeparableGOMonotonicallyDuallyCountable := by
  intro X _ hg _
  have := generalizedOrdered hg
  have := hg.1
  have hccc := countableChainCondition_of_separableSpace (X := X)
  have : FirstCountableTopology X := GeneralizedOrderedSpace.first_of_ccc hccc
  have : HereditarilyLindelofSpace X := GeneralizedOrderedSpace.hereditarilyLindelof hccc
  exact of_ch hCH X

/-- TBE-OP-3485 if `𝔟 ≠ ℵ₁`: the double arrow is a counterexample. -/
theorem op3485_not (h : ¬ 𝔟 = ℵ₁) :
    ¬ PorterSeparableGOMonotonicallyDuallyCountable :=
  fun hp ↦ op3484_not h (hp DoubleArrow
    ⟨inferInstance, inferInstance, _, isTopologicalBasis_isOpen_ordConnected, fun _ hv ↦ hv.2⟩
    inferInstance)

/-- TBE-OP-3485: both answers follow from hypotheses consistent with ZFC. -/
@[expose] def op3485 : SplitByConsistentHypotheses PorterSeparableGOMonotonicallyDuallyCountable :=
  splitOf op3485_of_ch op3485_not

/-! ### D-spaces -/

private theorem mk_label_le : #RankedSupports.Label ≤ 𝔠 := by
  let β (a : OmegaOne × Set ℕ) : Type := a.2
  let F : RankedSupports.Label → WType β :=
    RankedSupports.Label.rec (fun r s _ g ↦ WType.mk (r, s) g)
  have hF : Function.Injective F := by
    intro a
    induction a with
    | node r s f ih =>
      rintro ⟨r', s', f'⟩ h
      obtain ⟨h1, h2⟩ := WType.mk.inj h
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj h1
      have h3 := eq_of_heq h2
      congr 1
      exact funext fun i ↦ ih i (congrFun h3 i)
  refine (mk_le_of_injective hF).trans (WType.cardinalMk_le_of_le' ?_)
  have hω : #OmegaOne ≤ 𝔠 := by
    rw [OmegaOne, Cardinal.mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  calc
    (Cardinal.sum fun a ↦ 𝔠 ^ lift.{0} #(β a)) ≤ Cardinal.sum fun _ : OmegaOne × Set ℕ ↦ 𝔠 :=
      sum_le_sum _ _ fun a ↦ by
        rw [lift_id]
        exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans continuum_power_aleph0.le
    _ ≤ 𝔠 := by
      rw [sum_const', mk_prod, lift_id, lift_id, mk_set, mk_nat, two_power_aleph0]
      exact (mul_le_mul' (mul_le_mul' hω le_rfl) le_rfl).trans (by simp)

/-- The space of ranked supports has at most `𝔠` points. -/
theorem mk_rankedSupports_le : #RankedSupports.Space ≤ 𝔠 :=
  mk_image_le.trans ((mk_set_le _).trans mk_label_le)

/-- Under CH the Lindelöf space of ranked supports, which is not a D-space, is monotonically
dually countable. -/
theorem rankedSupports_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    IsMonotonicallyDuallyCountable RankedSupports.Space := by
  have := RankedSupports.lindelof
  exact of_card_le (mk_rankedSupports_le.trans hCH.le)

/-- TBE-OP-2243 under CH: a monotonically dually countable space need not be a D-space. -/
theorem op2243_not (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ PorterMonotonicallyDuallyCountableIsDSpace :=
  fun h ↦ RankedSupports.not_vanDouwenDSpace
    (h RankedSupports.Space inferInstance inferInstance (rankedSupports_of_ch hCH))

/-- TBE-OP-2243 if `𝔟 ≠ ℵ₁`: monotonically dually countable spaces are D-spaces. -/
theorem op2243_of_bounding (h : ¬ 𝔟 = ℵ₁) :
    PorterMonotonicallyDuallyCountableIsDSpace :=
  fun _ _ _ _ hm ↦ isDSpace (bounding_gt h) hm

/-- TBE-OP-2243: both answers follow from hypotheses consistent with ZFC. -/
@[expose] def op2243 : SplitByConsistentHypotheses PorterMonotonicallyDuallyCountableIsDSpace where
  pos := ¬ 𝔟 = ℵ₁
  neg := Cardinal.continuum.{0} = ℵ₁
  posConsistent := boundingNumberEqAleph1IndependentOfZFC.consistentNot
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := op2243_of_bounding
  not_of_neg := op2243_not

end TopologyByExample.OpenProblems.Resolved.MonotoneDualCountability
