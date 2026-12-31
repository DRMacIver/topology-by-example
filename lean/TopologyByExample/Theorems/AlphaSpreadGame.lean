/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSpreadSelection
public import TopologyByExample.Theorems.AlphaTypeThreeCompact
public import TopologyByExample.Theorems.AlphaGame
import TopologyByExample.Theorems.ParacompactRelative

/-!
# Compact tests for the α-properties in the k-Menger game

Paracompactness turns relative absorption into absorption by a compact set.
Martin's axiom then supplies first countability on the relevant subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Filter Topology TopologicalSpace

namespace TopologyByExample.AlphaSpread

open Alpha CoverGames

variable {X : Type*} [TopologicalSpace X] [ParacompactSpace X] [Space .four X]

/-- In a paracompact strategic α₄-space the compact subspaces suffice
to test every α-property. -/
theorem game_of_compact {k : Alpha.Kind} (h : Wins .compact .fin .history X)
    (hK : ∀ K : Set X, IsCompact K → Space k K) : Space k X := by
  refine of_compact_tails ?_ hK
  intro x s hs
  obtain ⟨V, hv, hx, ha⟩ := relative_absorption h x
  exact ⟨closure V, hv.isCompact_closure_of_paracompact,
    subset_closure (hx (mem_saturation_singleton x)),
    fun n ↦ (ha _ (hs n)).subset (sdiff_subset_sdiff_right subset_closure)⟩

/-- Under Martin's axiom countable spread gives first countability on
the compact test spaces. -/
theorem game [CountableSpread X] (hs : R1Space X ∨ CompactTests.KOneHausdorff X)
    (h : SetTheory.MartinsAxiomKappa ℵ₁)
    (hw : Wins .compact .fin .history X) : Space .one X := by
  apply game_of_compact hw
  intro K hk
  have : FirstCountableTopology K := (on_compact hs h K hk).2.2
  exact firstCountable

variable [R1Space X]

/-- Alternatively use the closed separable tests inside each compact set. -/
theorem game_collectionwise [HereditarilyCollectionwiseNormalSpace X]
    (h : SetTheory.MartinsAxiomKappa ℵ₁) (hw : Wins .compact .fin .history X) :
    Space .one X := by
  apply game_of_compact hw
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : HereditarilyCollectionwiseNormalSpace K :=
    hereditaryCollectionwise_of_embedding IsEmbedding.subtypeVal
  exact (local_selection h).1

end TopologyByExample.AlphaSpread
