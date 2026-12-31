/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartShrinking.LongStrip
public import TopologyByExample.Spaces.GoodManifoldPart02
public import TopologyByExample.Spaces.GoodOrdinalLevels

/-!
# Countable extent in Good's ordinal constructions

A closed set confined to finitely many levels is countable. For a
closed discrete set, each individual level is closed as well. The
same argument works for the topology induced on the origins of the
manifold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

open OrdinalCombinatorics GoodManifold

variable {X : Type*} [TopologicalSpace X]

/-- A countable cover by sets in which all ambient closed subsets are
countable gives countable extent. -/
theorem level_extent {ι : Type*} [Countable ι] (U : ι → Set X)
    (hu : ∀ x, ∃ i, x ∈ U i)
    (h : ∀ A : Set X, IsClosed A → ∀ i, A ⊆ U i → A.Countable) :
    ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A) := by
  refine countableExtent_iff.mpr fun A hc hd ↦ ?_
  have hf (i : ι) : (A ∩ U i).Countable :=
    h _ (isClosed_of_subset_discrete_closed inter_subset_left hd hc) i inter_subset_right
  refine (countable_iUnion hf).mono fun x hx ↦ ?_
  obtain ⟨i, hi⟩ := hu x
  exact mem_iUnion.mpr ⟨i, hx, hi⟩

/-- Good's ordinal Dowker space has countable extent. -/
theorem ordinal_extent (h : ClubGuessingStar) :
    ∀ A : Set (GoodDowker.OrdinalDowker h), ¬ A.Countable → ∃ x, AccPt x (𝓟 A) := by
  refine level_extent (fun n ↦ {x | stationaryLevels.level x < n})
    (fun x ↦ ⟨_, Nat.lt_succ_self (stationaryLevels.level x)⟩) ?_
  exact fun _ hc ↦ GoodDowker.countable_closed_below (Classical.choice h) stationaryLevels hc

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
  {P : OriginProfile G S}

/-- The origin space with the isolated zero included has countable
extent, even for the flexible topology in the manifold. -/
theorem origin_extent (P : OriginProfile G S) :
    ∀ A : Set P.Space, ¬ A.Countable → ∃ x, AccPt x (𝓟 A) :=
  level_extent (fun n ↦ {x : P.Space | S.level x < n})
    (fun x ↦ ⟨_, Nat.lt_succ_self (S.level x)⟩) (fun _ hc ↦ P.countable_closed_below hc)

/-- If the origin map is injective then a closed discrete subset meets
only countably many fibres. -/
theorem countable_indices (F : FibreControl P X)
    (hi : Injective (fun a : P.PositiveSpace ↦ F.point ⟨a.val, a.property⟩ icoZero))
    {A : Set X} (hc : IsClosed A) (hd : IsDiscrete A) : (F.fibreIndices A).Countable := by
  by_contra h
  apply F.uncountable_originTrace hc h
  have he := P.isClosedEmbedding_positive
  have hp := hd.preimage F.continuousOrigin.continuousOn hi
  apply countableExtent_iff.mp (origin_extent P) _ (F.isClosed_originTrace hc)
  exact hp.image he.isInducing

end TopologyByExample.ChartShrinking
