/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.NoCuts
public import TopologyByExample.Theorems.HalfLineBridges.Cover
public import TopologyByExample.Theorems.HalfLineBridges.DisjointBasis
import TopologyByExample.Theorems.FactorTransfers

/-!
# Closed copies with a dense compact open complement

Package the geometry and the inherited covering properties. For a space
with chosen patches it suffices to have countably many isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open Circles

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed copy surrounded by two open circles. -/
structure Representation (f : X → Y) : Prop where
  /-- Topology on the original points. -/
  closed : IsClosedEmbedding f
  /-- Every point has a real chart. -/
  charts : LocalModels.Charts Y ℝ
  /-- Two open circles cover the complement. -/
  circles : ∃ a b : Loop → Y, IsOpenEmbedding a ∧ IsOpenEmbedding b ∧
    (range f)ᶜ = range a ∪ range b
  /-- The complement is compact. -/
  compact : IsCompact (range f)ᶜ
  /-- The complement is dense. -/
  dense : Dense (range f)ᶜ
  /-- For a nonempty input, the result is connected. -/
  connected : Nonempty X → PreconnectedSpace Y
  /-- For a nonempty input, no point disconnects the result. -/
  no_cut : Nonempty X → ¬HasCutPoint Y
  /-- For a nonempty input the result cannot be Hausdorff. -/
  not_t2 : Nonempty X → ¬T2Space Y
  /-- Countable spread is unchanged. -/
  spread : CountableSpread Y ↔ CountableSpread X
  /-- Hereditary separability is unchanged. -/
  hereditary : HereditarilySeparableSpace Y ↔ HereditarilySeparableSpace X
  /-- Compactness is unchanged. -/
  compact_iff : CompactSpace Y ↔ CompactSpace X
  /-- Countable compactness is unchanged. -/
  countably_compact : CountablyCompactSpace Y ↔ CountablyCompactSpace X
  /-- The Lindelöf property is unchanged. -/
  lindelof : LindelofSpace Y ↔ LindelofSpace X

theorem representation (T : Layout X) [Countable T.leaf] (h : Realizes T) :
    Representation (embed T) where
  closed := embedding T h
  charts := line_charts T
  circles := ⟨_, _, open_blocks T, open_bridges T, complement T⟩
  compact := compact_complement T
  dense := dense_remainder T h
  connected _ := HalfLineBridges.connected T h
  no_cut _ := HalfLineBridges.no_cut T h
  not_t2 _ := HalfLineBridges.not_t2 T h
  spread := ⟨fun _ ↦ countableSpread_of_embedding (embedding T h).isEmbedding,
    fun _ ↦ countable_spread T h⟩
  hereditary := ⟨fun _ ↦ Factors.hereditarilySeparable (embedding T h).isEmbedding,
    fun _ ↦ HalfLineBridges.hereditary T h⟩
  compact_iff := HalfLineBridges.compact_iff T h
  countably_compact := countably_compact_iff T h
  lindelof := lindelof_iff T h

theorem countable_leaves (h : ∀ S : Set (Set X),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    (Roots.leaves X).Countable := by
  refine MapsTo.countable_of_injOn (mapsTo_image _ _) singleton_injective.injOn (h _ ?_ ?_)
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, singleton_nonempty x⟩
  rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
  exact disjoint_singleton.mpr fun h ↦ hne (congrArg _ h)

theorem represent [T2Space X] (R : Roots X) (h : (Roots.leaves X).Countable) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y), Representation f := by
  have : Countable R.layout.leaf := h.to_subtype
  exact ⟨Space R.layout, inferInstance, embed R.layout, representation R.layout R.layout_basis⟩

end TopologyByExample.HalfLineBridges
