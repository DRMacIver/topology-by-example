/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.NetworkHemicompact
import TopologyByExample.Theorems.LeafBundle025

/-!
# Compact neighbourhoods in Čech-complete k-Menger spaces

A countable outer base at a compact set provides a sequence to which
the compact bound lemma applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Each point of a Čech-complete k-Menger space has a compact neighbourhood. -/
theorem weaklyLocallyCompact_of_cechComplete [h : CechCompleteSpace X]
    (hm : Wins .compact .fin .sequence X) : WeaklyLocallyCompactSpace X := by
  have := h.t35
  constructor
  intro x
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  obtain ⟨C, W, hc, hxc, ho, ha, hw, hb⟩ :=
    SatA.exists_outer_base_of_isGδ he.isEmbedding (CechCompleteSpace.isGδ_range he) x
  have hevent (U : Set X) (hu : IsOpen U) (hs : C ⊆ U) :
      ∀ᶠ n in atTop, W n ⊆ U := by
    obtain ⟨m, hsub⟩ := hb U hu hs
    exact (eventually_ge_atTop m).mono fun _ hn ↦ (ha hn).trans hsub
  obtain ⟨n, K, hk, hsub⟩ := compact_bound_of_eventually_subset hm hc W hevent
  exact ⟨K, hk, mem_of_superset ((ho n).mem_nhds (hw n hxc)) hsub⟩

end TopologyByExample.CoverGames
