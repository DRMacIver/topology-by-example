/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.Cichon
public import TopologyByExample.Forcing.Bridge.SmallHitting
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Theorems.QSetExtent
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.HittingRows.Iteration
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.UnseparatedSteps.CopyTests
import TopologyByExample.Forcing.UnseparatedSteps.FreeSteps
import TopologyByExample.Forcing.UnseparatedSteps.QSetStages
import TopologyByExample.Forcing.SequentialModels.QSetSentence

/-!
# Free sequences with an uncountable `Q`-set and without Souslin trees

* `exists_hechler_qSet_freeSequences`: a model with an uncountable `Q`-set and without Souslin
  trees, in which `𝔰 = ℵ₁`, the numbers `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, `𝔠 = 2^ℵ₁ = ℵ₂`,
  every splitting relation of being far has a free sequence of length `ω₁`, and every increasing
  `ω₁`-tower has two classes of steps with disjoint intervals which no set separates.
* `qSetFreeSequenceHypothesesConsistentWithZFC`: the same statement about the universe is consistent
  with ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration StageReflect CardinalCharacteristics SetTheory
open ProperPreservation FarRelationRows AvoidCoding
open RowHitting (RowPreservingFor)
open scoped Cardinal

/-- **Free sequences with an uncountable `Q`-set.** There is a model with an uncountable `Q`-set and
without Souslin trees, in which `𝔰 = ℵ₁`, the numbers `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger,
`𝔠 = 2^ℵ₁ = ℵ₂`, every splitting relation of being far has a free sequence of length `ω₁`, every
increasing `ω₁`-tower has two classes of steps which no set separates, and every `ω`-hitting family
has an `ω`-hitting subfamily of size at most `ℵ₁`. -/
theorem exists_hechler_qSet_freeSequences : ∃ N : CTM.{u},
    (UniverseProfile.withQSet true true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        UnseparatedStepsIn N.carrier ∧ SmallHittingIn N.carrier := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D⟩ := FarRelationRows.exists_book M hD
  obtain ⟨b₀, hb₀, hbf₀, hbs₀⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨b, hb, hbf⟩ := exists_isFreeBook hb₀ hbf₀ hbs₀
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  have hB := hx.B_mem
  let T := hechlerSpec M aleph2In_mem isOrdinal_aleph2In
  have hT : Supplies T fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_hechler_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hs := supplies_hechler_small (M := M) aleph2In_mem isOrdinal_aleph2In
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (withFreeAvoid D hB hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hA := supplies_withAvoid_isPicIn hB hb hT
  have hAll := allPic_withFreeAvoid D hB hb hT
  have hQ := existsQSetIn_withFreeAvoid D hB hb hT hGCH hs hx hbf hG
  have hrow := atStages_withTree D (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
    (fun _ _ h ↦ h.rowPreserving _) (supplies_mix (BoundedQSet.tasks_mem hb)
      (supplies_avoid_copiesHave hB hb)
      (supplies_hechler_copiesHave aleph2In_mem isOrdinal_aleph2In))
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
      hAll.continuum_le hCH hG⟩
  have hsp : SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
    csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2 hrow
      (ZFSet.mem_insert _ _) hG
  have hbd := hAll.not_bounding hCH hG (cofinally_withFreeAvoid D hB hb hT hGCH hs hbf
    (supplies_hechler_addsDominating M _ _) passesToCopies_addsDominating)
  have hcov := hAll.not_meagreCovering hCH hG (cofinally_withFreeAvoid D hB hb hT hGCH hs hbf
    (supplies_hechler_addsCohen M _ _) passesToCopies_addsCohen)
  have hv : InvariantValues (M.extend _ hG).carrier true true true true true false false :=
    .of_large (iff_of_true rfl hsp) (iff_of_true rfl hbd) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  exact ⟨_, hv.holds_withQSet hc hQ
      (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hsp)
      (iff_of_true rfl (noSouslinTree_withTree hA hGCH hG)), hc,
    splittingFarHasFreeSequenceIn_withFree D (supplies_withTree_isPicIn hA) hGCH hG,
    unseparatedStepsIn_withTree D hCH hA (supplies_mix (BoundedQSet.tasks_mem hb)
      ((supplies_avoid_hasLinkedColouring hB hb).mono fun _ _ h ↦ .inr h)
      ((supplies_hechler_hasLinkedColouring _ _).mono fun _ _ h ↦ .inr h)) hG,
    hAll.smallHittingIn hCH hrow hG⟩

/-! ### The universe -/

/-- Free sequences for all splitting relations of being far and two classes of steps which no set
separates for all increasing `ω₁`-towers, with an uncountable `Q`-set and without Souslin trees,
together with the cardinal arithmetic and the cardinal characteristics of the model. -/
@[expose] def QSetFreeSequenceHypotheses : Prop :=
  ((SplittingFarHasFreeSequence ∧ UnseparatedSteps) ∧
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) ∧
    ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    (splittingNumber = ℵ₁ ∧ boundingNumber ≠ ℵ₁ ∧ meagreCoveringNumber ≠ ℵ₁) ∧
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

private theorem exists_witnessed : ∃ M : CTM.{0}, Witnessed M QSetFreeSequenceHypotheses := by
  obtain ⟨M, hM, hc, hfree, hsteps, -⟩ := exists_hechler_qSet_freeSequences.{0}
  have hQ : ExistsQSetIn M.carrier := by
    by_contra h
    exact absurd (hM.noQSet.mpr h) (by decide)
  refine ⟨M, (((Witnessed.of_sentence SplittingFarHasFreeSequenceIn.exists_sentence
      splittingFarHasFreeSequenceIn_univ_iff hfree).and
      (.of_sentence UnseparatedStepsIn.exists_sentence UnseparatedStepsIn.univ_iff hsteps)).and
      (.of_sentence ExistsQSetIn.exists_sentence existsQSetIn_univ_iff hQ)).and
    ((Witnessed.and ?_ ?_).and ((Witnessed.and ?_ (Witnessed.and ?_ ?_)).and ?_))⟩
  · exact ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
  · exact ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
      satisfies_powerAleph1EqContinuumSentence_iff.mpr hQ.powerAleph1EqContinuumIn⟩
  · exact ⟨splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_splittingNumberEqAleph1Sentence_iff.mpr (hM.smallSplitting.mp rfl)⟩
  · exact ⟨boundingNumberEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeBounding.mp rfl (satisfies_boundingNumberEqAleph1Sentence_iff.mp h)⟩
  · exact ⟨meagreCoveringEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeCovering.mp rfl ((meagreCoveringEqAleph1Sentence_iff _).mp h)⟩
  · exact ⟨binarySouslinTreeIndependentOfZFC.consistentNot, fun h ↦
      hM.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

/-- **Free sequences and an uncountable `Q`-set are consistent with ZFC**: all splitting relations
of being far have free sequences of length `ω₁`, all increasing `ω₁`-towers have two classes of
steps which no set separates, there is an uncountable `Q`-set, there are no Souslin trees,
`𝔠 = 2^ℵ₁ = ℵ₂`, `𝔰 = ℵ₁`, and `𝔟` and `cov(ℳ)` are larger than `ℵ₁`. -/
def qSetFreeSequenceHypothesesConsistentWithZFC :
    ConsistentWithZFC QSetFreeSequenceHypotheses :=
  Classical.choice (let ⟨_, h, _⟩ := exists_witnessed; ⟨h⟩)

end TopologyByExample.Forcing.FarQSetRows
