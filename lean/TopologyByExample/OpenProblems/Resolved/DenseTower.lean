/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.UniverseProperties.DenseChains
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.BorelGuesses.Rows
import TopologyByExample.Forcing.DenseChains.Bridge

/-!
# Sequential compactness at the power of the tower number

Chains meeting dense families give sequential compactness for compact Hausdorff spaces
of size at most the continuum. In the Souslin tree extension the tower number is the
first uncountable cardinal and its power set has the size of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.DenseTower

open Forcing

/-- The three properties needed in a single model. -/
@[expose] def Hypothesis : Prop :=
  towerNumber = ℵ₁ ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 ∧ DenseChains

private theorem witnessed : ∃ M : CTM.{0}, M.Witnesses Hypothesis := by
  obtain ⟨M, hp, -, -, -, -, -, -, hd⟩ :=
    UniverseProfile.realised_all_large_borelGuessesMissed.{0}
  have ht : TowerNumberEqAleph1In M.carrier := by
    by_contra hn
    exact Bool.false_ne_true (hp.largeTower.mpr hn)
  have hx : PowerAleph1EqContinuumIn M.carrier := by
    by_contra hn
    exact Bool.false_ne_true (hp.largePower.mpr hn)
  exact ⟨M, .and
    ⟨towerNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_towerNumberEqAleph1Sentence_iff.mpr ht⟩
    (.and ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
      satisfies_powerAleph1EqContinuumSentence_iff.mpr hx⟩
      (.of_sentence DenseChain.PrincipleIn.exists_sentence DenseChain.PrincipleIn.univ_iff hd))⟩

/-- Joint certificate from the Souslin tree extension. -/
noncomputable def consistent : ConsistentWithZFC Hypothesis :=
  Classical.choice (let ⟨_, h⟩ := witnessed; h.consistent)

/-- TBE-OP-1009. All compact Hausdorff spaces of size two to the tower number
are sequentially compact in this model. -/
theorem no_example (h : Hypothesis) :
    ¬ EncyclopediaAndHandbook.CompactCardTwoPowTowerNotSeqCompact := by
  rintro ⟨X, t, hc, ht, hX, hn⟩
  rw [h.1, h.2.1] at hX
  exact hn (h.2.2.seqCompactSpace hX.le)

end TopologyByExample.OpenProblems.Resolved.DenseTower
