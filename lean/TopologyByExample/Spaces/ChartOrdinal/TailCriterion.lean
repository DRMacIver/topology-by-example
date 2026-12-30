/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Roots
public import TopologyByExample.Spaces.ChartOrdinal.Profile
public import TopologyByExample.Spaces.ChartOrdinal.Applications
public import TopologyByExample.Spaces.ChartShrinking.Levels

/-!
# Diagonal tests for Good's ordinal example

Strong collectionwise normality is equivalent to a covering condition
on pairs in a tail. The small diagonal property would preclude this.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

open GoodDowker

variable (h : ClubGuessingStar)

/-- For any choice of basic neighbourhoods, every sufficiently late
pair of ordinals belongs to a common chosen neighbourhood. -/
def TailPairs : Prop :=
  ∀ k : OrdinalDowker h → ℕ, ∃ b : Index, ∀ x : OrdinalDowker h, b ≤ (x : Index) →
    ∀ y : OrdinalDowker h, b ≤ (y : Index) →
    ∃ z : OrdinalDowker h, x ∈ basicSet (Classical.choice h) stationaryLevels.level z (k z) ∧
      y ∈ basicSet (Classical.choice h) stationaryLevels.level z (k z)

/-- Strong collectionwise normality is equivalent to covering all pairs
from a tail by any given system of basic neighbourhoods. -/
theorem tail_iff : StronglyCollectionwiseNormalSpace (OrdinalDowker h) ↔ TailPairs h := by
  let G := Classical.choice h
  let L := stationaryLevels.level
  have hs := intersects G stationaryLevels
  rw [hs.strong_iff (clopen_cover G stationaryLevels)]
  constructor
  · intro ht k
    let R (x y : OrdinalDowker h) := ∃ z, x ∈ basicSet G L z (k z) ∧ y ∈ basicSet G L z (k z)
    have hr : DiagonalNeighbourhood R := fun x ↦
      ⟨_,isOpen_basicSet G L x (k x),mem_basic G L x _,fun _ ha _ hb ↦ ⟨x,ha,hb⟩⟩
    obtain ⟨D,hd,he⟩ := ht R hr
    obtain ⟨b,hb⟩ := exists_bound_of_countable (show (D : Set Index).Countable from hd)
    exact ⟨b,fun x hx y hy ↦ he x (fun h ↦ (show (x : Index) < b from hb h).not_ge hx)
      y (fun h ↦ (show (y : Index) < b from hb h).not_ge hy)⟩
  intro ht R hr
  choose U ho hu hs' using hr
  choose k hk using fun x ↦ (GoodDowker.isOpen_iff G L (U x)).mp (ho x) x (hu x)
  obtain ⟨b,hb⟩ := ht k
  refine ⟨{x : OrdinalDowker h | (x : Index) < b},
    (show (Iio b).Countable from countable_coe_iff.mp inferInstance),fun x hx y hy ↦ ?_⟩
  obtain ⟨z,hx',hy'⟩ := hb x (le_of_not_gt hx) y (le_of_not_gt hy)
  exact hs' z x (hk z hx') y (hk z hy')

/-- Good's ordinal space cannot simultaneously have a small diagonal
and be strongly collectionwise normal. -/
theorem small_excludes_strong (hd : SmallDiagonal (OrdinalDowker h)) :
    ¬ StronglyCollectionwiseNormalSpace (OrdinalDowker h) := by
  have := uncountable (Classical.choice h) stationaryLevels
  exact fun _ ↦ not_countable
    ((intersects (Classical.choice h) stationaryLevels).countable_of_roots hd)

end TopologyByExample.ChartOrdinal
