/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.Cichon
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Theorems.QSetExtent
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.UnseparatedSteps.CopyTests
import TopologyByExample.Forcing.JointProfiles.NoTreeStrongPPoint
import TopologyByExample.Forcing.BranchingTower.KeptTowers
import TopologyByExample.Forcing.UnseparatedSteps.FreeSteps
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.MathiasCopies
import TopologyByExample.Forcing.UnseparatedSteps.TwoIterands
import TopologyByExample.Forcing.UnseparatedSteps.QSetStages
import TopologyByExample.Forcing.SequentialModels.QSetSentence

/-!
# Free sequences with an uncountable `Q`-set and large splitting number

* `exists_mathias_qSet_freeSequences`: a model with an uncountable `Q`-set and without Souslin
  trees, in which `𝔱 = ℵ₁`, the numbers `𝔰`, `𝔟`, `cov(ℳ)`, `non(ℳ)` are larger, `𝔠 = 2^ℵ₁ = ℵ₂`,
  every splitting relation of being far has a free sequence of length `ω₁`, and every increasing
  `ω₁`-tower has two classes of steps with disjoint intervals which no set separates.
* `splittingQSetHypothesesConsistentWithZFC`: the same statement about the universe is consistent
  with ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration StageReflect CardinalCharacteristics SetTheory
open FarRelationRows AvoidCoding BranchingTower
open RowHitting (RowPreservingFor)
open scoped Cardinal

/-- **Free sequences with an uncountable `Q`-set and large splitting number.** There is a model with
an uncountable `Q`-set and without Souslin trees, in which `𝔱 = ℵ₁`, the numbers `𝔰`, `𝔟`, `cov(ℳ)`
and `non(ℳ)` are larger, `𝔠 = 2^ℵ₁ = ℵ₂`, every splitting relation of being far has a free sequence
of length `ω₁`, and every increasing `ω₁`-tower has two classes of steps which no set separates. -/
theorem exists_mathias_qSet_freeSequences : ∃ N : CTM.{u},
    (UniverseProfile.withQSet false true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        UnseparatedStepsIn N.carrier := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D⟩ := FarRelationRows.exists_book M hD
  obtain ⟨b₀, hb₀, hbf₀, hbs₀⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨b, hb, hbf⟩ := exists_isFreeBook hb₀ hbf₀ hbs₀
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  have hB := hx.B_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  let T := twoIterands hb (mathiasIterSpec M) (hechlerSpec M h2 ho)
  -- a property of both iterands
  have both {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies (mathiasIterSpec M) Φ)
      (h' : Supplies (hechlerSpec M h2 ho) Φ) : Supplies T Φ :=
    supplies_mix (emptyStages_mem hb) h h'
  have hT : Supplies T fun N Q ↦ IsPicIn N.carrier Q :=
    both (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias) (supplies_hechler_isPicIn M h2 ho)
  have hs := both supplies_mathias_small (supplies_hechler_small h2 ho)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (withFreeAvoid D hB hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hA := supplies_withAvoid_isPicIn hB hb hT
  have hAll := allPic_withFreeAvoid D hB hb hT
  have hQ := existsQSetIn_withFreeAvoid D hB hb hT hGCH hs hx hbf hG
  -- all iterands preserve the descriptions of sets and keep towers
  have hrow := atStages_withTree D (Φ := fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p))
    (fun _ _ h ↦ h.rowPreserving _) (supplies_mix (BoundedQSet.tasks_mem hb)
      ((supplies_avoid_hasLinkedColouring hB hb).mono fun _ _ h _ _ C ↦
        (h.of_isCopy C).rowPreservingFor hp)
      (both (supplies_mathias_copiesHave hp)
        ((supplies_hechler_hasLinkedColouring h2 ho).mono fun _ _ h _ _ C ↦
          (h.of_isCopy C).rowPreservingFor hp)))
  have htow := atStages_withTree D (Φ := KeepsTowers) (fun _ _ h ↦ h.keepsTowers)
    (supplies_mix (BoundedQSet.tasks_mem hb)
      ((supplies_avoid_copiesHave hB hb).mono fun _ _ h _ _ C ↦
        keepsTowers_of_rowPreservingFor (h _ _ C))
      (both (supplies_mathias_keepsTowers.mono fun _ _ h _ _ C ↦
          passesToCopies_keepsTowers _ _ _ _ C h)
        ((supplies_hechler_copiesHave h2 ho).mono fun _ _ h _ _ C ↦
          keepsTowers_of_rowPreservingFor (h _ _ C))))
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
      hAll.continuum_le hCH hG⟩
  have hsp := hAll.not_splitting hCH hG (cofinally_twoIterands D hB hb hT hGCH hs hbf
    passesToCopies_addsUnsplit (.inl supplies_mathias_addsUnsplit))
  have hbd := hAll.not_bounding hCH hG (cofinally_twoIterands D hB hb hT hGCH hs hbf
    passesToCopies_addsDominating (.inl supplies_mathias_addsDominating))
  have hcov := hAll.not_meagreCovering hCH hG (cofinally_twoIterands D hB hb hT hGCH hs hbf
    passesToCopies_addsCohen (.inr (supplies_hechler_addsCohen M _ _)))
  have hv : InvariantValues (M.extend _ hG).carrier false true true true true false false :=
    .of_large (iff_of_false Bool.false_ne_true hsp) (iff_of_true rfl hbd) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  exact ⟨_, hv.holds_withQSet hc hQ (towerNumberEqAleph1In_of_keepsTowers hAll hCH htow hG)
      (iff_of_true rfl (noSouslinTree_withTree hA hGCH hG)), hc,
    splittingFarHasFreeSequenceIn_withFree D (supplies_withTree_isPicIn hA) hGCH hG,
    unseparatedStepsIn_finalModel hAll hCH hpM hp hrow hG⟩

/-! ### The universe -/

/-- Free sequences for all splitting relations of being far and two classes of steps which no set
separates for all increasing `ω₁`-towers, with an uncountable `Q`-set and without Souslin trees,
together with the cardinal arithmetic and the cardinal characteristics of the model. -/
@[expose] def SplittingQSetHypotheses : Prop :=
  ((SplittingFarHasFreeSequence ∧ UnseparatedSteps) ∧
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) ∧
    ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    (towerNumber = ℵ₁ ∧ splittingNumber ≠ ℵ₁ ∧ boundingNumber ≠ ℵ₁ ∧ meagreCoveringNumber ≠ ℵ₁) ∧
    ¬ SuslinLine.ExistsBinarySouslinTree

/-- The model `M` satisfies the sentence of a certificate for `P`. -/
private def Witnessed (M : CTM.{0}) (P : Prop) : Prop :=
  ∃ h : ConsistentWithZFC P, Satisfies M.carrier h.sentence

private theorem Witnessed.and {M : CTM.{0}} {P Q : Prop} (hp : Witnessed M P)
    (hq : Witnessed M Q) : Witnessed M (P ∧ Q) := by
  obtain ⟨p, h⟩ := hp
  obtain ⟨q, k⟩ := hq
  exact ⟨p.and q ⟨M, h, k⟩, h, k⟩

private theorem Witnessed.of_sentence {M : CTM.{0}} {P : Prop}
    {Q : (K : Set ZFSet.{0}) → [TransitiveModel K] → Prop}
    (hQ : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (K : Set ZFSet.{0}) [TransitiveModel K], Satisfies K φ ↔ Q K)
    (hu : Q Set.univ ↔ P) (h : Q M.carrier) : Witnessed M P := by
  obtain ⟨φ, hs, hφ⟩ := hQ
  exact ⟨⟨φ, hs, (hφ _).trans hu, M, (hφ _).mpr h⟩, (hφ _).mpr h⟩

private theorem exists_witnessed : ∃ M : CTM.{0}, Witnessed M SplittingQSetHypotheses := by
  obtain ⟨M, hM, hc, hfree, hsteps⟩ := exists_mathias_qSet_freeSequences.{0}
  have hQ : ExistsQSetIn M.carrier := by
    by_contra h
    exact absurd (hM.noQSet.mpr h) (by decide)
  refine ⟨M, (((Witnessed.of_sentence SplittingFarHasFreeSequenceIn.exists_sentence
      splittingFarHasFreeSequenceIn_univ_iff hfree).and
      (.of_sentence UnseparatedStepsIn.exists_sentence UnseparatedStepsIn.univ_iff hsteps)).and
      (.of_sentence ExistsQSetIn.exists_sentence existsQSetIn_univ_iff hQ)).and
    ((Witnessed.and ?_ ?_).and
      ((Witnessed.and ?_ (Witnessed.and ?_ (Witnessed.and ?_ ?_))).and ?_))⟩
  · exact ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
  · exact ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
      satisfies_powerAleph1EqContinuumSentence_iff.mpr hQ.powerAleph1EqContinuumIn⟩
  · exact ⟨towerNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_towerNumberEqAleph1Sentence_iff.mpr
        (by_contra fun h ↦ absurd (hM.largeTower.mpr h) (by decide))⟩
  · exact ⟨splittingNumberEqAleph1IndependentOfZFC.consistentNot, fun h ↦ absurd
      (hM.smallSplitting.mpr (satisfies_splittingNumberEqAleph1Sentence_iff.mp h)) (by decide)⟩
  · exact ⟨boundingNumberEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeBounding.mp rfl (satisfies_boundingNumberEqAleph1Sentence_iff.mp h)⟩
  · exact ⟨meagreCoveringEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeCovering.mp rfl ((meagreCoveringEqAleph1Sentence_iff _).mp h)⟩
  · exact ⟨binarySouslinTreeIndependentOfZFC.consistentNot, fun h ↦
      hM.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

/-- **Free sequences and an uncountable `Q`-set are consistent with ZFC**: all splitting relations
of being far have free sequences of length `ω₁`, all increasing `ω₁`-towers have two classes of
steps which no set separates, there is an uncountable `Q`-set, there are no Souslin trees,
`𝔠 = 2^ℵ₁ = ℵ₂`, `𝔱 = ℵ₁`, and `𝔰`, `𝔟` and `cov(ℳ)` are larger than `ℵ₁`. -/
def splittingQSetHypothesesConsistentWithZFC :
    ConsistentWithZFC SplittingQSetHypotheses :=
  Classical.choice (let ⟨_, h, _⟩ := exists_witnessed; ⟨h⟩)

end TopologyByExample.Forcing.FarQSetRows
