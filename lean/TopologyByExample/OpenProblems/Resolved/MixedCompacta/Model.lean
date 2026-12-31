/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Witnesses
public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.Forcing.Orthogonal.Universe
public import TopologyByExample.Forcing.EfimovSpace.Internal
import TopologyByExample.Forcing.LongMixedTower.MixedRows

/-!
# Simultaneous splitting, weak separation and a Souslin tree

The sorted mixed iteration preserves a σ-centred tower and a Souslin tree.
The power equality keeps the compactum of binary branches small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.MixedCompacta

open Forcing OrdinalCombinatorics CardinalCharacteristics

/-- The common model for the summands of the compacta. -/
@[expose] def Hypothesis : Prop :=
  (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 ∧ SuslinLine.ExistsBinarySouslinTree ∧
  ExistsSigmaCentredNSVTower ∧ WeakSeparation ∧ boundingNumber ≠ ℵ₁ ∧
  EfimovSpace.RefinedSplittingIn (Set.univ : Set ZFSet.{0})

private theorem witnessed : ∃ M : CTM.{0}, M.Witnesses Hypothesis := by
  obtain ⟨M, hp, -, -, ht, hw, hr⟩ := LongMixedTower.realised_hechler_qset_refined.{0} false
  have hpow : PowerAleph1EqContinuumIn M.carrier := by
    by_contra hn
    exact Bool.false_ne_true (hp.largePower.mpr hn)
  have htree : ExistsBinarySouslinTreeIn M.carrier := by
    by_contra hn
    exact Bool.false_ne_true (hp.souslinHypothesis.mpr hn)
  refine ⟨M, .and
    ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
      satisfies_powerAleph1EqContinuumSentence_iff.mpr hpow⟩
    (.and (.souslinTree htree) (.and ?_ (.and ?_ (.and ?_ ?_))))⟩
  · exact ⟨existsSigmaCentredNSVTowerIndependentOfZFC.toConsistentWithZFC,
      satisfies_existsSigmaCentredNSVTowerSentence.mpr ht⟩
  · exact .of_sentence WeakSeparationIn.exists_sentence WeakSeparationIn.univ_iff hw
  · exact .bounding_ne (hp.largeBounding.mp rfl)
  · exact .of_sentence EfimovSpace.RefinedSplittingIn.exists_sentence Iff.rfl hr

/-- Relative consistency of the joint hypotheses. -/
noncomputable def consistent : ConsistentWithZFC Hypothesis :=
  Classical.choice (let ⟨_, h⟩ := witnessed; h.consistent)

end TopologyByExample.OpenProblems.Resolved.MixedCompacta
