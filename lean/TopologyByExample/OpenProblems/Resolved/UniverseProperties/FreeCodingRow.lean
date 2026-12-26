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
import TopologyByExample.Forcing.Bridge.Witnessed
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.SequentialModels.QSetSentence
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.Forcing.UnseparatedSteps.Fillers
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.UnseparatedSteps.CodePairs
import all TopologyByExample.Forcing.JointProfiles.QSets
import all TopologyByExample.Forcing.RandomGuess.Model
import all TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.StepMathiasRow
import all TopologyByExample.Forcing.UnseparatedSteps.FillerRows
import all TopologyByExample.Forcing.UnseparatedSteps.CodingRow

/-!
# Free sequences with an uncountable `Q`-set and `non(ℳ) < 𝔡`

* `exists_qSet_coding_freeSequences`: a model with an uncountable `Q`-set and without Souslin
  trees, in which `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = 2^ℵ₁ = ℵ₂`, every splitting relation of
  being far has a free sequence of length `ω₁`, and every increasing `ω₁`-tower has two classes of
  steps with disjoint intervals which no set separates.
* `codingQSetHypothesesConsistentWithZFC`: the same statement about the universe is consistent
  with ZFC.

We iterate Miller forcing, the small poset which destroys Souslin trees, the posets which add free
sequences and the posets which code the subsets of an uncountable set of reals. All of them keep the
rows of codes for pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation
open CardinalCharacteristics SetTheory
open scoped Cardinal
open FarRelationRows hiding withTree
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open CreatureQSet hiding Avoiding
open RowHitting (RowPreservingFor)

variable {M : CTM.{u}}

/-- Fillers keep all rows. -/
private theorem IsFiller.rows {J : CSIterSpec M (aleph2In M.carrier)} (hJ : IsFiller J)
    (p : ZFSet.{u}) : Supplies J fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p) :=
  hJ.total.mono fun _ _ h ↦ RowHitting.TotallyProper.rowPreserving h _

/-- **Free sequences with an uncountable `Q`-set and `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`.** The
model has no Souslin trees, and in it every increasing `ω₁`-tower has two classes of steps with
disjoint intervals which no set separates. -/
theorem exists_qSet_coding_freeSequences :
    ∃ N : CTM.{u}, (withQSet true false true false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      UnseparatedStepsIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hB⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hB.isBookkeeping
  obtain ⟨D⟩ := exists_codingGround M hGCH
  let T := guessStages F (twoIterands hb (millerIterSpec M) (smallTreeSpec M))
  have hT : D.Companion T := companion_mix _ (isFiller_inf.companion D)
    (companion_mix _ ((isFiller_free F).companion D) (companion_mix (emptyStages_mem hb)
      (RandomGuess.companion_miller D) (isFiller_smallTree.companion D)))
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  have hrow : Supplies T fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p) :=
    supplies_mix _ (isFiller_inf.rows p) (supplies_mix _ ((isFiller_free F).rows p)
      (supplies_mix (emptyStages_mem hb)
        (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller _)
        (isFiller_smallTree.rows p)))
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic D.ground hb
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies (millerIterSpec M) Φ ∨ Supplies (smallTreeSpec M) Φ) :
      Cofinally (D.spec hb T) Φ := hB.cofinally hb F (tasks_mem hb) hB.notMem_tasks h
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH (fun _ h ↦ hcof (.inr h)) hG
  have hd := hAll.not_dominating hCH hG (hcof (.inl supplies_miller_addsUnbounded))
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hpow⟩ := RandomGuess.CodingGround.last_model hb hT hGCH
    hBk.1 hBk.2 hG fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_ (iff_of_true rfl htree) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    (usesFree_mix F (tasks_mem hb) hB.tasks_free).splittingFarHasFreeSequenceIn hAll hGCH
      (hT.small_conditions D.ground hb hCH) hG,
    unseparatedStepsIn_finalModel hAll hCH hpM hp (atStages_pairs hb hp hrow) hG⟩
  constructor <;> simp [withQSet, withTree, *]

/-! ### The universe -/

/-- Free sequences for all splitting relations of being far and two classes of steps which no set
separates for all increasing `ω₁`-towers, with an uncountable `Q`-set and without Souslin trees,
together with the cardinal arithmetic and the cardinal characteristics of the model. -/
@[expose] def CodingQSetHypotheses : Prop :=
  ((SplittingFarHasFreeSequence ∧ UnseparatedSteps) ∧
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) ∧
    ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    (splittingNumber = ℵ₁ ∧ boundingNumber = ℵ₁ ∧ meagreCoveringNumber = ℵ₁ ∧
      meagreUniformityNumber = ℵ₁ ∧ dominatingNumber ≠ ℵ₁) ∧
    ¬ SuslinLine.ExistsBinarySouslinTree

private theorem exists_coding_witnessed :
    ∃ M : CTM.{0}, Witnessed M CodingQSetHypotheses := by
  obtain ⟨M, hM, hc, hfree, hsteps⟩ := exists_qSet_coding_freeSequences.{0}
  have hQ : ExistsQSetIn M.carrier := by
    by_contra h
    exact absurd (hM.noQSet.mpr h) (by decide)
  refine ⟨M, (((Witnessed.of_sentence SplittingFarHasFreeSequenceIn.exists_sentence
      splittingFarHasFreeSequenceIn_univ_iff hfree).and
      (.of_sentence UnseparatedStepsIn.exists_sentence UnseparatedStepsIn.univ_iff hsteps)).and
      (.of_sentence ExistsQSetIn.exists_sentence existsQSetIn_univ_iff hQ)).and
    ((Witnessed.and ?_ ?_).and ((Witnessed.and ?_ (Witnessed.and ?_ (Witnessed.and ?_
      (Witnessed.and ?_ ?_)))).and ?_))⟩
  · exact ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
  · exact ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
      satisfies_powerAleph1EqContinuumSentence_iff.mpr hQ.powerAleph1EqContinuumIn⟩
  · exact ⟨splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_splittingNumberEqAleph1Sentence_iff.mpr (hM.smallSplitting.mp rfl)⟩
  · exact ⟨boundingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_boundingNumberEqAleph1Sentence_iff.mpr
        (by_contra fun h ↦ absurd (hM.largeBounding.mpr h) (by decide))⟩
  · exact ⟨meagreCoveringEqAleph1IndependentOfZFC.toConsistentWithZFC,
      (meagreCoveringEqAleph1Sentence_iff _).mpr
        (by_contra fun h ↦ absurd (hM.largeCovering.mpr h) (by decide))⟩
  · exact ⟨meagreUniformityEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_meagreUniformityEqAleph1Sentence_iff.mpr
        (by_contra fun h ↦ absurd (hM.largeUniformity.mpr h) (by decide))⟩
  · exact ⟨dominatingNumberEqAleph1IndependentOfZFC.consistentNot, fun h ↦
      hM.largeDominating.mp rfl (satisfies_dominatingNumberEqAleph1Sentence_iff.mp h)⟩
  · exact ⟨binarySouslinTreeIndependentOfZFC.consistentNot, fun h ↦
      hM.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

/-- **Free sequences, an uncountable `Q`-set and `non(ℳ) < 𝔡` are consistent with ZFC**: all
splitting relations of being far have free sequences of length `ω₁`, all increasing `ω₁`-towers have
two classes of steps which no set separates, there is an uncountable `Q`-set, there are no Souslin
trees, `𝔠 = 2^ℵ₁ = ℵ₂`, and `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`. -/
def codingQSetHypothesesConsistentWithZFC : ConsistentWithZFC CodingQSetHypotheses :=
  Classical.choice (let ⟨_, h, _⟩ := exists_coding_witnessed; ⟨h⟩)

end TopologyByExample.Forcing.FarQSetRows
