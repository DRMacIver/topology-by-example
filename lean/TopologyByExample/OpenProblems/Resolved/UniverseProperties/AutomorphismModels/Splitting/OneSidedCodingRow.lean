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
import TopologyByExample.Forcing.BoundedQSet.Avoid
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Sacks.Tree
import TopologyByExample.Forcing.SequentialModels.QSetSentence
import TopologyByExample.Forcing.SouslinFree.Countable.Meagre
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.OneSidedMix
import TopologyByExample.Forcing.UnseparatedSteps.QSetStages
import TopologyByExample.Forcing.OneSidedCoding.FreeTasks
import TopologyByExample.Forcing.OneSidedCoding.WideRows

/-!
# Free sequences and an uncountable `Q`-set with small `𝔡`

* `exists_qSet_freeSequences`: a model with an uncountable `Q`-set and without Souslin trees, in
  which `𝔡 = non(ℳ) = ℵ₁`, `𝔠 = 2^ℵ₁ = ℵ₂`, Cantor space has no partition into `ℵ₁` nonempty closed
  sets, every splitting relation of being far has a free sequence of length `ω₁`, and every
  increasing `ω₁`-tower has two classes of steps with disjoint intervals which no set separates.
* `exists_qSet_freeSequences_uniformity`: a model with the same properties, except that
  `non(ℳ) > ℵ₁`. Here wide trees are used at the stages without a task.
* `smallQSetFreeSequenceHypothesesConsistentWithZFC` and
  `uniformityQSetFreeSequenceHypothesesConsistentWithZFC`: the same statements about the universe,
  without the clause on partitions, are consistent with ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel ProperIteration StageReflect CardinalCharacteristics SetTheory
open FarRelationRows FarQSetRows
open PartitionForcing.Different
open RowHitting (RowPreserving RowPreservingFor)
open scoped Cardinal

/-- **Free sequences with an uncountable `Q`-set and `𝔡 = non(ℳ) = ℵ₁`.** There is a model with an
uncountable `Q`-set and without Souslin trees, in which `𝔡 = non(ℳ) = ℵ₁`, `𝔠 = 2^ℵ₁ = ℵ₂`, Cantor
space has no partition into `ℵ₁` nonempty closed sets, every splitting relation of being far has a
free sequence of length `ω₁`, and every increasing `ω₁`-tower has two classes of steps which no set
separates. -/
theorem exists_qSet_freeSequences : ∃ N : CTM.{u},
    (UniverseProfile.withQSet true false false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        UnseparatedStepsIn N.carrier := by
  obtain ⟨M, hL, hdia, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨F⟩ := FarRelationRows.exists_book M hdia
  obtain ⟨b₀, hb₀, hbf₀, hbs₀⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨b, hb, hbf⟩ := exists_isFreeBook hb₀ hbf₀ hbs₀
  obtain ⟨B, A, e, C⟩ := BoundedQSet.exists_setting hCH
  let D : BoundedQSet.Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hA := supplies_task_isPicIn D hb
  obtain ⟨G, hG, -⟩ := exists_generic M (full (withFree F (withTree F (taskSpec D hb))))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hfree, hT, hQ, ha, hc, hd⟩ := (usesTaskSpec_taskSpec D hb).last_model F hGCH hA
    (supplies_task_small D hb) (supplies_task_givesBounding D hb) hbf C hG
  have hrow := atStages_withTree F (Φ := fun N Q ↦ RowPreserving N.carrier Q)
    (fun _ _ h ↦ h.rowPreserving)
    ((supplies_task_rowPreserving D hb).mono fun _ _ ↦ copiesHave_rowPreserving)
  have hn : MeagreUniformityEqAleph1In (finalModel hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 hrow
      (ZFSet.mem_insert _ _) hG
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  have hf := Bool.false_ne_true
  have hv : InvariantValues (finalModel hG).carrier true false false false false false false :=
    .of_dominating hd (iff_of_false hf (not_not_intro hn))
      (iff_of_false hf (BoundedQSet.not_closedPartitionIn_of_avoiding ha))
  exact ⟨_, hv.holds_withQSet hc hQ (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
      (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) (iff_of_true rfl hT), hc,
    hfree, unseparatedStepsIn_finalModel (allPic_withFree F (supplies_withTree_isPicIn hA)) hCH hpM
      hp (fun γ hγ K hK ↦ hrow γ hγ K hK _) hG⟩

/-- The number codes of pairs form a relation whose rows have two elements. -/
private theorem rowsOfTwo_pairRows {p : ZFSet.{u}} (hp : FarQSetRows.IsCoding p) :
    RowsOfTwo (pairRows p) := by
  intro m hm
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat 2 := zfNat_mem_iff (m := 0).mpr (by omega)
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := zfNat_mem_iff.mpr (by omega)
  obtain ⟨i, hi, hpi⟩ := hp.exists_code hm h0
  obtain ⟨j, hj, hpj⟩ := hp.exists_code hm h1
  refine ⟨i, hi, j, hj, Filling.pair_mem_pairSep.mpr ⟨hm, hi, _, h0, hpi⟩,
    Filling.pair_mem_pairSep.mpr ⟨hm, hj, _, h1, hpj⟩, fun l hl h ↦ ?_⟩
  obtain ⟨-, -, c, hc, hpl⟩ := Filling.pair_mem_pairSep.mp h
  have hf := isFunction_of_isFunc hp.1
  rcases mem_zfNat_two_iff.mp hc with rfl | rfl
  exacts [.inl (hf.2 _ _ _ hpl hpi), .inr (hf.2 _ _ _ hpl hpj)]

/-- **Free sequences with an uncountable `Q`-set and `𝔡 = ℵ₁ < non(ℳ)`.** There is a model with an
uncountable `Q`-set and without Souslin trees, in which `𝔡 = ℵ₁ < non(ℳ)`, `𝔠 = 2^ℵ₁ = ℵ₂`, Cantor
space has no partition into `ℵ₁` nonempty closed sets, every splitting relation of being far has a
free sequence of length `ω₁`, and every increasing `ω₁`-tower has two classes of steps which no set
separates. -/
theorem exists_qSet_freeSequences_uniformity : ∃ N : CTM.{u},
    (UniverseProfile.withQSet true false false false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        UnseparatedStepsIn N.carrier := by
  obtain ⟨M, hL, hdia, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨F⟩ := FarRelationRows.exists_book M hdia
  obtain ⟨b₀, hb₀, hbf₀, hbs₀⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨b, hb, hbf⟩ := exists_isFreeBook hb₀ hbf₀ hbs₀
  obtain ⟨B, A, e, C⟩ := BoundedQSet.exists_setting hCH
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  let D : BoundedQSet.Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  let W := wideSpec M aleph2In_mem isOrdinal_aleph2In
  have hbt := isFunction_of_isFunc hbf.1
  have hU : UsesTaskSpec D hb (withOneSided D hb W) := fun β hβ ↦ by
    simp only [withOneSided, mix, ite_eq_left hβ, and_self]
  have hA := supplies_mix (BoundedQSet.tasks_mem hb) (supplies_task_isPicIn D hb)
    (supplies_wide_isPicIn M aleph2In_mem isOrdinal_aleph2In)
  have hs := supplies_mix (BoundedQSet.tasks_mem hb) (supplies_task_small D hb)
    (supplies_wide_small M aleph2In_mem isOrdinal_aleph2In)
  have hr := supplies_mix (Φ := fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p))
    (BoundedQSet.tasks_mem hb) ((supplies_task_rowPreserving D hb).mono fun _ _ h ↦ h (pairRows p))
    (supplies_wide_rowPreservingFor M aleph2In_mem isOrdinal_aleph2In (rowsOfTwo_pairRows hp))
  obtain ⟨G, hG, -⟩ := exists_generic M (full (withFree F (withTree F (withOneSided D hb W))))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hfree, hT, hQ, ha, hc, hd⟩ := hU.last_model F hGCH hA hs
    (supplies_mix (BoundedQSet.tasks_mem hb) (supplies_task_givesBounding D hb)
      (supplies_wide_givesBounding M aleph2In_mem isOrdinal_aleph2In)) hbf C hG
  have hrow := atStages_withTree F (Φ := fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p))
    (fun _ _ h ↦ h.rowPreserving _) (hr.mono fun _ _ ↦ copiesHave_rowPreservingFor)
  have hAll := allPic_withFree F (supplies_withTree_isPicIn (B := F) hA)
  -- wide trees occur at late free stages without a task
  have hn : ¬ MeagreUniformityEqAleph1In (finalModel hG).carrier := by
    refine hAll.not_meagreUniformity hCH hG fun α hα ↦ ?_
    obtain ⟨β, hβ, hαβ, hβf, hβb⟩ := hbf.2 ∅ PartitionForcing.small_empty α hα
    have ht : β ∉ BoundedQSet.tasks M b :=
      fun h ↦ ((BoundedQSet.mem_tasks hbt hβ hβb).mp h).1 rfl
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
    obtain ⟨Q, ⟨h₁, h₂, h₃⟩, π, C⟩ := exists_free_copy F hA hGCH hs hβ hβf hK
    simp only [mix, ite_eq_right ht] at h₁ h₂ h₃
    exact passesToCopies_makesMeagre _ _ _ _ C
      (supplies_wide_makesMeagre M aleph2In_mem isOrdinal_aleph2In β hβ _ rfl Q h₁ h₂ h₃ K hK)
  have hv : InvariantValues (finalModel hG).carrier true false false false true false false :=
    .of_dominating hd (iff_of_true rfl hn)
      (iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding ha))
  exact ⟨_, hv.holds_withQSet hc hQ (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
      (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) (iff_of_true rfl hT), hc,
    hfree, unseparatedStepsIn_finalModel hAll hCH hpM hp hrow hG⟩

/-! ### The universe -/

/-- Free sequences for all splitting relations of being far and two classes of steps which no set
separates for all increasing `ω₁`-towers, with an uncountable `Q`-set and without Souslin trees,
together with `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔡 = ℵ₁`. -/
@[expose] def QSetFreeSequenceHypotheses : Prop :=
  ((SplittingFarHasFreeSequence ∧ UnseparatedSteps) ∧
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) ∧
    ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    dominatingNumber = ℵ₁ ∧ ¬ SuslinLine.ExistsBinarySouslinTree

/-- The hypotheses `QSetFreeSequenceHypotheses` together with `non(ℳ) = ℵ₁`. -/
@[expose] def SmallQSetFreeSequenceHypotheses : Prop :=
  QSetFreeSequenceHypotheses ∧ meagreUniformityNumber = ℵ₁

/-- The hypotheses `QSetFreeSequenceHypotheses` together with `non(ℳ) ≠ ℵ₁`. -/
@[expose] def UniformityQSetFreeSequenceHypotheses : Prop :=
  QSetFreeSequenceHypotheses ∧ ¬ meagreUniformityNumber = ℵ₁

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

private theorem witnessed_hypotheses {M : CTM.{0}} {n : Bool}
    (hM : (UniverseProfile.withQSet true false false false n false false true).Holds M.carrier)
    (hc : ContinuumEqAleph2In M.carrier) (hfree : SplittingFarHasFreeSequenceIn M.carrier)
    (hsteps : UnseparatedStepsIn M.carrier) : Witnessed M QSetFreeSequenceHypotheses := by
  have hQ : ExistsQSetIn M.carrier := by
    by_contra h
    exact absurd (hM.noQSet.mpr h) Bool.false_ne_true
  have hd : DominatingNumberEqAleph1In M.carrier := by
    by_contra h
    exact absurd (hM.largeDominating.mpr h) Bool.false_ne_true
  refine (((Witnessed.of_sentence SplittingFarHasFreeSequenceIn.exists_sentence
      splittingFarHasFreeSequenceIn_univ_iff hfree).and
      (.of_sentence UnseparatedStepsIn.exists_sentence UnseparatedStepsIn.univ_iff hsteps)).and
      (.of_sentence ExistsQSetIn.exists_sentence existsQSetIn_univ_iff hQ)).and
    ((Witnessed.and ?_ ?_).and (Witnessed.and ?_ ?_))
  · exact ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
  · exact ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
      satisfies_powerAleph1EqContinuumSentence_iff.mpr hQ.powerAleph1EqContinuumIn⟩
  · exact ⟨dominatingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_dominatingNumberEqAleph1Sentence_iff.mpr hd⟩
  · exact ⟨binarySouslinTreeIndependentOfZFC.consistentNot, fun h ↦
      hM.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

private theorem exists_witnessed_small :
    ∃ M : CTM.{0}, Witnessed M SmallQSetFreeSequenceHypotheses := by
  obtain ⟨M, hM, hc, hfree, hsteps⟩ := exists_qSet_freeSequences.{0}
  have hn : MeagreUniformityEqAleph1In M.carrier := by
    by_contra h
    exact absurd (hM.largeUniformity.mpr h) (by decide)
  exact ⟨M, (witnessed_hypotheses hM hc hfree hsteps).and
    ⟨meagreUniformityEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_meagreUniformityEqAleph1Sentence_iff.mpr hn⟩⟩

private theorem exists_witnessed_uniformity :
    ∃ M : CTM.{0}, Witnessed M UniformityQSetFreeSequenceHypotheses := by
  obtain ⟨M, hM, hc, hfree, hsteps⟩ := exists_qSet_freeSequences_uniformity.{0}
  exact ⟨M, (witnessed_hypotheses hM hc hfree hsteps).and
    ⟨meagreUniformityEqAleph1IndependentOfZFC.consistentNot, fun h ↦
      hM.largeUniformity.mp rfl (satisfies_meagreUniformityEqAleph1Sentence_iff.mp h)⟩⟩

/-- **Free sequences and an uncountable `Q`-set with `𝔡 = non(ℳ) = ℵ₁` are consistent with ZFC**:
all splitting relations of being far have free sequences of length `ω₁`, all increasing `ω₁`-towers
have two classes of steps which no set separates, there is an uncountable `Q`-set, there are no
Souslin trees, `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔡 = non(ℳ) = ℵ₁`. -/
def smallQSetFreeSequenceHypothesesConsistentWithZFC :
    ConsistentWithZFC SmallQSetFreeSequenceHypotheses :=
  Classical.choice (let ⟨_, h, _⟩ := exists_witnessed_small; ⟨h⟩)

/-- **Free sequences and an uncountable `Q`-set with `𝔡 = ℵ₁ ≠ non(ℳ)` are consistent with ZFC**:
all splitting relations of being far have free sequences of length `ω₁`, all increasing `ω₁`-towers
have two classes of steps which no set separates, there is an uncountable `Q`-set, there are no
Souslin trees, `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔡 = ℵ₁` and `non(ℳ) ≠ ℵ₁`. -/
def uniformityQSetFreeSequenceHypothesesConsistentWithZFC :
    ConsistentWithZFC UniformityQSetFreeSequenceHypotheses :=
  Classical.choice (let ⟨_, h, _⟩ := exists_witnessed_uniformity; ⟨h⟩)

end TopologyByExample.Forcing.OneSidedCoding
