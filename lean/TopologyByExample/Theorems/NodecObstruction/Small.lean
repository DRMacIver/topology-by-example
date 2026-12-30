/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecObstruction.Quotient
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Theorems.QuotientCoverTests
public import TopologyByExample.Operators.SelectionReflection

/-!
# Smallness and selection for nodec spaces of countable π-weight

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecObstruction

open SetTheory SelectionPrinciples CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Each class of indistinguishable points acts as a single point
for the cover selection properties. -/
theorem selection [Countable (SeparationQuotient X)] :
    CountableNetwork X ∧ SigmaCompactSpace X ∧ Wins .point .one .current X ∧ OmegaGamma X :=
  ⟨KolmogorovQuotient.countableNetwork_iff.mp CountableNetwork.of_countable,
    KolmogorovQuotient.sigmaCompactSpace_iff.mp sigmaCompactSpace_of_countable,
    QuotientCoverTests.wins_iff.mp markov_of_countable, OmegaGamma.quotient_iff.mp
      OmegaGamma.of_countable⟩

theorem subspace [CountablePiWeight X] {Y : Type*} [TopologicalSpace Y] {e : Y → X}
    (h : ¬ ExistsLuzinSet) (hn : NodecSpace X) (he : IsEmbedding e)
    (hc : ∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    CountableNetwork Y ∧ SigmaCompactSpace Y ∧ Wins .point .one .current Y ∧ OmegaGamma Y := by
  have := quotient_subspace h hn he hc
  exact selection

variable [CountablePiWeight X]

theorem t0_countable [T0Space X] (h : ¬ ExistsLuzinSet) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : Countable X :=
  countable h (show IsEmbedding (@id X) from .id) (RigidTraces.small_preimage hn .id hc)

theorem network (h : ¬ ExistsLuzinSet) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : CountableNetwork X :=
  (subspace h hn .id hc).1

theorem sigmaCompact (h : ¬ ExistsLuzinSet) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : SigmaCompactSpace X :=
  (subspace h hn .id hc).2.1

theorem markov (h : ¬ ExistsLuzinSet) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : Wins .point .one .current X :=
  (subspace h hn .id hc).2.2.1

theorem gamma (h : ¬ ExistsLuzinSet) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : OmegaGamma X :=
  (subspace h hn .id hc).2.2.2

end TopologyByExample.NodecObstruction
