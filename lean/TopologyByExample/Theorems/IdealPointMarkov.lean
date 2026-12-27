/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointExceptions
public import TopologyByExample.Theorems.FortissimoEmbedding
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.Subspaces.Selection
public import TopologyByExample.Theorems.LeafBundle006

/-!
# Two-move covering strategies on almost discrete spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

open Cardinal CoverGames

/-- Every almost discrete Lindelöf space of cardinality at most aleph-one
inherits a winning two-move strategy from the Fortissimo space. -/
theorem AlmostDiscreteSpace.two_markov {X : Type*} [TopologicalSpace X]
    [LindelofSpace X] [AlmostDiscreteSpace X] (h : #X ≤ aleph 1) :
    Wins .point .fin .two X := by
  obtain ⟨e⟩ : Nonempty (X ↪ OmegaOne) := lift_mk_le.{0}.mp (by
    simpa [OrdinalCardinalities.omegaOne] using h)
  have w := Wins.of_closedEmbedding (Fortissimo.isClosedEmbedding_map e.injective)
    Fortissimo.twoMarkov
  obtain ⟨p, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  let f : Fortissimo X → X := fun x ↦ Option.getD x p
  refine SatX3.wins_of_surjective (f := f) (continuous_def.mpr ?_)
    (fun x ↦ ⟨Fortissimo.some x, rfl⟩) w
  intro U hu
  exact Fortissimo.isOpen_iff.mpr fun hp ↦ countable_away hi hu.isClosed_compl
    (fun hn ↦ hn hp)

/-- The aleph-one case of the two-move strategy criterion. -/
theorem AlmostDiscreteSpace.two_markov_aleph_one {X : Type*} [TopologicalSpace X]
    [LindelofSpace X] [AlmostDiscreteSpace X] (h : #X = aleph 1) :
    Wins .point .fin .two X :=
  two_markov h.le

end TopologyByExample
