/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreAction
public import TopologyByExample.Spaces.WeakMoreBoundedOrbits
public import TopologyByExample.Spaces.WeakMoreComposition
public import TopologyByExample.Spaces.WeakMoreDimension
public import TopologyByExample.Spaces.WeakMoreDispersion
public import TopologyByExample.Spaces.WeakMoreFixed
public import TopologyByExample.Spaces.WeakMoreKCriterion
public import TopologyByExample.Spaces.WeakMoreLocalSymmetry
public import TopologyByExample.Theorems.WeakMorePiCharacter
public import TopologyByExample.Spaces.WeakMorePuncture
public import TopologyByExample.Spaces.WeakMoreQuasi
public import TopologyByExample.Spaces.WeakMoreRealOrbits
public import TopologyByExample.Spaces.WeakMoreSymmetryCount
public import TopologyByExample.Spaces.WeakProductExamples

/-!
# Mixed weak powers with contrasting orbit counts and dimension

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open Cardinal

variable {I G : Type} {L : Set I}

theorem mixed_not_countable_pi_character [Uncountable I] [One G] [TopologicalSpace G]
    [MetrizableSpace G] : ¬ CountablePiCharacter (Mixed G L) := by
  have := factor_metrizable (G := G)
  exact not_countable_pi_character

theorem mixed_k_lindelof [Nonempty I] [Countable I] [One G] [TopologicalSpace G]
    [MetrizableSpace G] [SeparableSpace G] :
    CoverGames.CountableSubcover .compact (Mixed G L) :=
  k_lindelof_iff.mpr ⟨inferInstance, inferInstance⟩

variable [Infinite I]

theorem power_types [TopologicalSpace G] [Group G] [IsTopologicalGroup G] [PreconnectedSpace G]
    (hl : L.Finite) :
    Countable (Quotient (homeoOrbitSetoid (Mixed G L))) ∧
      (FinitelyManyOrbitsSpace (Mixed G L) ↔
        ∃ n m : ℕ, n < m ∧ Nonempty ((Fin n → G) ≃ₜ (Fin m → G))) :=
  ⟨countable_orbits hl, finite_orbits_iff hl⟩

theorem dimensions_differ :
    (CountableDimensionalSpace (Mixed Line L) ∧ WeaklyInfiniteDimensionalSpace (Mixed Line L)) ∧
    (¬ CountableDimensionalSpace (Mixed Sequences L) ∧
      ¬ WeaklyInfiniteDimensionalSpace (Mixed Sequences L)) :=
  ⟨line_dimensions, sequences_dimensions⟩

theorem orbit_counts_differ (hl : L.Finite) :
    (Countable (Quotient (homeoOrbitSetoid (Mixed Line L))) ∧
      ¬ FinitelyManyOrbitsSpace (Mixed Line L)) ∧
    #(Quotient (homeoOrbitSetoid (Mixed Sequences L))) = 2 :=
  ⟨⟨countable_orbits hl, line_infinitely_many_orbits hl⟩, two_orbits hl⟩

end TopologyByExample.WeakProduct.Switch
