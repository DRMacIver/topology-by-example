/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Traces
import all TopologyByExample.OpenProblems.Resolved.CccIncidence.Projection
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# Hereditary Lindelöfness from the incidence principle

Apply the Urysohn projection of `CccIncidence.Projection` to retain a given
right-separated sequence while reducing the weight. The power gap and
the splitting bound give countable spread and sequential compactness
on the range. The column dichotomy and the discrete selection principle
then rule out the sequence.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.CompactHausdorff

open Set Filter Topology TopologicalSpace Function

open Cardinal Cardinals Cardinals.Standard

/-- In the joint model every completely normal compact Hausdorff space
satisfying the countable chain condition is hereditarily Lindelöf. -/
theorem hereditarilyLindelof_of_incidence {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] (h : Forcing.IncidenceTable.Principle)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : HereditarilyLindelofSpace X := by
  classical
  by_contra hn
  obtain ⟨x, U, ho, ht⟩ := exists_rightSeparated_of_not_hereditarilyLindelof hn
  obtain ⟨q, hq, h1, h0, -⟩ := project_rows ho ht
  have : CompactSpace (range q) := isCompact_iff_compactSpace.mp (isCompact_range hq)
  have : CompletelyNormalSpace (range q) :=
    completelyNormalSpace_of_isClosedMap_surjective hq.rangeFactorization
      hq.rangeFactorization.isClosedMap rangeFactorization_surjective
  have hw : weight (range q) ≤ ℵ₁ :=
    (weight_subtype_le _).trans (weight_power_le mk_omegaOne.le
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))
  have : CountableSpread (range q) := Radiality.spread h.1.1 hw
    (ccc_of_continuous_surjective hq.rangeFactorization rangeFactorization_surjective hccc)
  have : SeqCompactSpace (range q) := Radiality.sequential h.1.2.1 hw
  let V (i : OmegaOne) := {y : range q | y.val i ≠ 0}
  refine Radiality.exclude_rows h hw (rangeFactorization q ∘ x) V ?_ ?_
  · intro i
    exact ⟨isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal) continuous_const,
      ne_of_eq_of_ne (h1 i) one_ne_zero⟩
  exact fun i j hij h ↦ h (h0 i j hij)

end TopologyByExample.CompactHausdorff
