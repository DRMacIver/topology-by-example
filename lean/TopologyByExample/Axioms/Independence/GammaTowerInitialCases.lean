/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerNSV
public import TopologyByExample.Spaces.GammaTowerPowers
public import TopologyByExample.Axioms.Independence.GammaTowerQConsistency
public import TopologyByExample.Axioms.Independence.NSVTower

/-!
# Two regimes for completely normal initial tower spaces

Both hypotheses give equal powers of ℵ₀ and ℵ₁. In the first
regime the answer depends on the tower. In the second no choice
works. The existential question permits a choice of tower.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.GammaTower

open Cardinal GammaTowers OrdinalCombinatorics

/-- A completely normal initial part for some least tower has opposite
answers under two consistent hypotheses. -/
def initialSplit : SplitByConsistentHypotheses SomeInitial where
  pos := SetTheory.MartinsAxiomKappa (aleph 1) ∧ ExistsNSVTower
  neg := 2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧ ¬GammaTowers.LargeQ
  posConsistent := model6MAAndNSVConsistentWithZFC
  negConsistent := LargeQ.equalPowers
  of_pos h := (tower_choices h.1 h.2).1
  not_of_neg h := no_initial_no_q h.2

theorem initial_cases :
    ((SetTheory.MartinsAxiomKappa (aleph 1) ∧ ExistsNSVTower) →
      2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧ SomeInitial ∧ sparse.Realisable ∧
        ¬CompletelyNormalSpace sparse.Space) ∧
    ((2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧ ¬GammaTowers.LargeQ) → ¬SomeInitial) ∧
    Nonempty (ConsistentWithZFC (SetTheory.MartinsAxiomKappa (aleph 1) ∧ ExistsNSVTower)) ∧
    Nonempty (ConsistentWithZFC (2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧ ¬GammaTowers.LargeQ)) := by
  refine ⟨fun h ↦ ⟨?_, tower_choices h.1 h.2⟩, initialSplit.not_of_neg,
    ⟨initialSplit.posConsistent⟩, ⟨initialSplit.negConsistent⟩⟩
  exact equal_powers_of_largeQ ((nsv h.2).largeQ_of_completelyNormal (nsv_positive h.1 h.2))

end TopologyByExample.Forcing.GammaTower
