/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DenseTower
public import TopologyByExample.OpenProblems.Resolved.SequentialProducts.Equality
import TopologyByExample.Forcing.FilterMiller.Realised
import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds

/-!
# Two strict bounds on the sequential compactness product cardinal

In the dense chain model, sequential compactness up to the continuum gives
𝔠 < 2^𝔥 while 2^𝔱 = 𝔠. In a second model 𝔥 ≤ 𝔟 < 𝔰.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.SequentialProducts

open CardinalCharacteristics EncyclopediaAndHandbook

open Forcing

/-- TBE-OP-2543. Dense chains and the cardinal equalities force 𝔱 < μ. -/
theorem not_tower (h : DenseTower.Hypothesis) :
    ¬ SeqCompactProductCardinalEqualsTower := by
  intro he
  have ht : TopologicalAlternatives.ContinuumSizeSequences :=
    fun _ _ _ _ hX ↦ h.2.2.seqCompactSpace hX
  have hp := ht.lt_two_pow_distributivityNumber
  rw [← mu_eq, show seqCompactProductCardinal = towerNumber from he, h.1, h.2.1] at hp
  exact lt_irrefl _ hp

/-- The bounding number is ℵ₁ but the splitting number is larger. -/
@[expose] def SmallBounding : Prop :=
  CardinalCharacteristics.boundingNumber = ℵ₁ ∧
    CardinalCharacteristics.splittingNumber ≠ ℵ₁

private theorem witnessed : ∃ M : CTM.{0}, M.Witnesses SmallBounding := by
  obtain ⟨M, hp⟩ := UniverseProfile.realised_filterMiller.{0}
  have hb : BoundingNumberEqAleph1In M.carrier := by
    by_contra hn
    exact Bool.false_ne_true (hp.largeBounding.mpr hn)
  have hs : ¬ SplittingNumberEqAleph1In M.carrier :=
    fun he ↦ Bool.false_ne_true (hp.smallSplitting.mpr he)
  exact ⟨M, .and
    ⟨boundingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_boundingNumberEqAleph1Sentence_iff.mpr hb⟩
    ⟨splittingNumberEqAleph1IndependentOfZFC.consistentNot,
      mt satisfies_splittingNumberEqAleph1Sentence_iff.mp hs⟩⟩

/-- Certificate from the filter Miller model. -/
noncomputable def consistent : ConsistentWithZFC SmallBounding :=
  Classical.choice (let ⟨_, h⟩ := witnessed; h.consistent)

/-- TBE-OP-2952. A small bounding number and a larger splitting number force μ < 𝔰. -/
theorem not_splitting (h : SmallBounding) :
    ¬ SeqCompactProductCardinalEqualsSplitting := by
  intro he
  apply h.2
  refine le_antisymm ?_ aleph_one_le_splittingNumber
  rw [← show seqCompactProductCardinal = CardinalCharacteristics.splittingNumber from he, mu_eq]
  exact distributivityNumber_le_boundingNumber.trans_eq h.1

end TopologyByExample.OpenProblems.Resolved.SequentialProducts
