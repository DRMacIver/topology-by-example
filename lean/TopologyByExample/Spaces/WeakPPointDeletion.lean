/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints
public import TopologyByExample.Theorems.StoneCechRemainderCopies
public import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.GridProperties

/-!
# Removing a weak P-point which is not a P-point

The punctured remainder is locally compact and ω-bounded, but some sigma-compact
subset has noncompact closure. Clopen copies of the whole remainder supply its
basic separation and disconnectedness obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology Cardinal
namespace TopologyByExample

/-- The Stone–Čech remainder with the constructed weak non-P-point removed. -/
abbrev WeakPPointDeletion := SpecialPoints.Punctured SpecialPoints.weakNonPPoint

namespace WeakPPointDeletion

instance : Infinite WeakPPointDeletion :=
  (finite_singleton SpecialPoints.weakNonPPoint).infinite_compl.to_subtype

instance : LocallyCompactSpace WeakPPointDeletion :=
  SpecialPoints.locallyCompactSpace_punctured _

/-- Every countable subset has compact closure. -/
theorem omegaBounded (s : Set WeakPPointDeletion) (hs : s.Countable) : IsCompact (closure s) :=
  SpecialPoints.weakNonPPoint_isWeakPPoint.omegaBounded_punctured s hs

instance : CountablyCompactSpace WeakPPointDeletion :=
  countablyCompactSpace_of_omegaBounded omegaBounded

/-- A sigma-compact subset has noncompact closure. -/
theorem exists_sigmaCompact_noncompact_closure :
    ∃ s : Set WeakPPointDeletion, IsSigmaCompact s ∧ ¬IsCompact (closure s) :=
  SpecialPoints.exists_isSigmaCompact_not_isCompact_closure
    SpecialPoints.weakNonPPoint_not_isPPoint

/-- The puncture is not strongly ω-bounded. -/
theorem not_stronglyOmegaBounded :
    ¬∀ s : Set WeakPPointDeletion, IsSigmaCompact s → IsCompact (closure s) := by
  obtain ⟨s, hs, hsc⟩ := exists_sigmaCompact_noncompact_closure
  exact fun h ↦ hsc (h s hs)

/-- The punctured remainder is not compact. -/
theorem not_compactSpace : ¬CompactSpace WeakPPointDeletion := by
  intro h
  let := h
  exact not_stronglyOmegaBounded fun _ _ ↦ isClosed_closure.isCompact

/-- The whole remainder occurs as a clopen subspace. -/
theorem exists_isOpenEmbedding :
    ∃ f : StoneCechRemainder → WeakPPointDeletion, IsOpenEmbedding f :=
  StoneCechRemainder.exists_isOpenEmbedding_punctured _

/-- The punctured remainder is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace WeakPPointDeletion := by
  intro h
  let := h
  obtain ⟨f, hf⟩ := exists_isOpenEmbedding
  exact StoneCechRemainder.not_scatteredSpace
    (ScatteredSpace.of_injective hf.injective hf.continuous)

/-- The punctured remainder is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected WeakPPointDeletion := by
  intro h
  let := h
  obtain ⟨f, hf⟩ := exists_isOpenEmbedding
  exact StoneCechRemainder.not_extremallyDisconnected
    (ExtremallyDisconnected.of_isOpenEmbedding hf)

/-- The punctured remainder is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace WeakPPointDeletion := by
  intro h
  let := h
  obtain ⟨f, hf⟩ := exists_isOpenEmbedding
  exact StoneCechRemainder.not_completelyNormalSpace hf.isEmbedding.isInducing.completelyNormalSpace

/-- The punctured remainder fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set WeakPPointDeletion), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨f, hf⟩ := exists_isOpenEmbedding
  exact not_countableChainCondition_of_isOpenEmbedding hf
    StoneCechRemainder.not_countableChainCondition

instance : SequentiallyDiscreteSpace WeakPPointDeletion where
  eventually_eq_of_tendsto u x hu := by
    have h := SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      (fun n ↦ (u n).val) x.val (continuous_subtypeVal.tendsto x |>.comp hu)
    exact h.mono fun _ hn ↦ Subtype.ext hn

/-- The punctured remainder is not sequentially compact. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace WeakPPointDeletion := by
  intro h
  let := h
  let := SequentiallyDiscreteSpace.finite (X := WeakPPointDeletion)
  exact not_finite WeakPPointDeletion

/-- Deleting one point preserves the cardinality two to the continuum. -/
theorem cardinality : #WeakPPointDeletion = 2 ^ 𝔠 := by
  change #({SpecialPoints.weakNonPPoint}ᶜ : Set StoneCechRemainder) = _
  apply (mk_compl_of_infinite {SpecialPoints.weakNonPPoint} ?_).trans
    StoneCechRemainder.cardinality
  rw [mk_singleton, StoneCechRemainder.cardinality]
  exact (one_lt_aleph0.trans aleph0_lt_continuum).trans (cantor _)

/-- Its cardinality is at most two to the continuum. -/
theorem cardinality_le : #WeakPPointDeletion ≤ 2 ^ 𝔠 := cardinality.le

/-- Its cardinality is strictly larger than continuum. -/
theorem not_cardinalityContinuum : ¬CardinalityContinuum WeakPPointDeletion := by
  unfold CardinalityContinuum
  rw [cardinality]
  exact (cantor 𝔠).ne'

/-- Its cardinality is not smaller than continuum. -/
theorem not_cardinalityLessThanContinuum : ¬CardinalityLessThanContinuum WeakPPointDeletion := by
  unfold CardinalityLessThanContinuum
  rw [cardinality]
  exact (cantor 𝔠).le.not_gt

end WeakPPointDeletion
end TopologyByExample
