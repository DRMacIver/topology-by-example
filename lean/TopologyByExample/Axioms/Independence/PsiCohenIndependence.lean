/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Spaces.PsiBounds
public import TopologyByExample.Forcing.PsiCohenBridge
public import TopologyByExample.Forcing.PsiCohenMatrix
public import TopologyByExample.Forcing.PsiCohenSyntax

/-!
# Small λ-sets with a large dominating number

The hypothesis that all λ-sets have size at most ℵ₁ while 𝔡 is larger
holds after adding ω₂ Cohen reals over CH. The constructible model
satisfies the opposite inequality for 𝔡. The matrix obstruction gives a
single sentence for the first assertion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PsiCohen

open CardinalCharacteristics PsiPartitions

/-- Both requirements hold in the same Cohen extension. -/
theorem exists_model : ∃ N : CTM.{0},
    NoPartitionIn N.carrier ∧ ¬DominatingNumberEqAleph1In N.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{0}
  let P := CohenSymmetry.Add M.carrier
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, noPartition_extension M hCH hG,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG⟩

/-- One sentence for the two requirements. -/
def sentence : ZFFormula := .and exists_sentence.choose (.not dominatingNumberEqAleph1Sentence)

/-- Interpretation in a transitive model. -/
theorem sentence_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Satisfies M sentence ↔ NoPartitionIn M ∧ ¬DominatingNumberEqAleph1In M :=
  and_congr (exists_sentence.choose_spec.2 M)
    (not_congr satisfies_dominatingNumberEqAleph1Sentence_iff)

/-- Independence of the joint hypothesis about λ-sets and the dominating number. -/
def independent : IndependentOfZFC SmallLambdaLargeD where
  sentence := sentence
  isSentence := by
    have h := exists_sentence.choose_spec.1
    change max exists_sentence.choose.freeBound dominatingNumberEqAleph1Sentence.freeBound = 0
    rw [h]
    rfl
  faithful := (sentence_iff Set.univ).trans (and_congr
    (noPartitionIn_univ_iff.trans smallLambdaSets_iff.symm)
    ((not_congr dominatingNumberEqAleph1In_univ_iff).trans
      ⟨fun hn ↦ lt_of_le_of_ne (aleph_one_le_boundingNumber.trans
        boundingNumber_le_dominatingNumber) (Ne.symm hn), fun h ↦ h.ne'⟩))
  model := by
    obtain ⟨M, h⟩ := exists_model
    exact ⟨M, (sentence_iff M.carrier).mpr h⟩
  model_not := by
    obtain ⟨M, h⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨M, fun hs ↦ ((sentence_iff M.carrier).mp hs).2
      (chIn_implies_dominatingNumberEqAleph1In h)⟩

/-- The existence of a pseudonormal Ψ-like space of size 𝔡 has opposite
answers under two certified consistent hypotheses. -/
def spectrumSplit : SplitByConsistentHypotheses (Realizes dominatingNumber) where
  pos := dominatingNumber = Cardinal.aleph 1
  neg := SmallLambdaLargeD
  posConsistent := dominatingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC
  negConsistent := independent.toConsistentWithZFC
  of_pos h := realizes_dominatingNumber
    (boundingNumber_le_dominatingNumber.antisymm (h.le.trans aleph_one_le_boundingNumber))
  not_of_neg h := h.not_realizes

/-- The two consistent hypotheses and their respective conclusions for the
cardinality of a pseudonormal Ψ-like space. -/
theorem spectrum_cases :
    (dominatingNumber = Cardinal.aleph 1 → Realizes dominatingNumber) ∧
    (SmallLambdaLargeD → ¬ Realizes dominatingNumber) ∧
    Nonempty (ConsistentWithZFC (dominatingNumber = Cardinal.aleph 1)) ∧
    Nonempty (ConsistentWithZFC SmallLambdaLargeD) :=
  ⟨spectrumSplit.of_pos, spectrumSplit.not_of_neg, ⟨spectrumSplit.posConsistent⟩,
    ⟨spectrumSplit.negConsistent⟩⟩

end TopologyByExample.Forcing.PsiCohen
