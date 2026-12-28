/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionSubcover
public import TopologyByExample.Spaces.ThinDeletionDiscrete
public import TopologyByExample.Spaces.ThinDeletionThreshold
public import TopologyByExample.Cardinals.Inequalities

/-!
# Spread, extent and covering degrees

A permitted subset of a nowhere dense Cantor set gives a
closed discrete witness for the upper bound on hereditary
Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals IdealRefinement

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [Uncountable X]
  {κ : Cardinal.{0}}

theorem size : #(Space X κ) = 𝔠 :=
  (mk_congr toBase).trans (polish_size X)

theorem card_eq : card (Space X κ) = 𝔠 := by
  change max ℵ₀ #(Space X κ) = 𝔠
  rw [size, max_eq_right aleph0_le_continuum]

theorem large_discrete :
    ∃ D : Set (Space X κ), IsClosed D ∧ IsDiscrete D ∧ #D = min (max ℵ₀ κ) 𝔠 := by
  obtain ⟨N, hn, he, -⟩ := large_set X
  obtain ⟨F, hf, hc⟩ := le_mk_iff_exists_subset.mp
    ((min_le_right (max ℵ₀ κ) 𝔠).trans he.ge)
  have h : F ∈ ideal X κ := ⟨hn.mono hf, hc.trans_le (min_le_left _ _)⟩
  obtain ⟨h₁, h₂⟩ := closed_discrete h
  exact ⟨_, h₁, h₂, (mk_preimage_equiv toBase _).trans hc⟩

theorem extent_lower : min (max ℵ₀ κ) 𝔠 ≤ extent (Space X κ) := by
  obtain ⟨D, hc, hd, he⟩ := large_discrete (X := X) (κ := κ)
  exact he.ge.trans (mk_le_extent hc hd)

theorem covering :
    extent (Space X κ) = min (max ℵ₀ κ) 𝔠 ∧
    spread (Space X κ) = min (max ℵ₀ κ) 𝔠 ∧
    lindelofDegree (Space X κ) = min (max ℵ₀ κ) 𝔠 ∧
    hereditaryLindelof (Space X κ) = min (max ℵ₀ κ) 𝔠 := by
  have hu : hereditaryLindelof (Space X κ) ≤ min (max ℵ₀ κ) 𝔠 :=
    le_min subcover_bound ((hereditaryLindelof_le_card _).trans_eq card_eq)
  have hs := (spread_le_hereditaryLindelof _).trans hu
  have hl := (lindelofDegree_le_hereditaryLindelof _).trans hu
  have h := extent_lower (X := X) (κ := κ)
  exact ⟨((extent_le_spread _).trans hs).antisymm h, hs.antisymm (h.trans (extent_le_spread _)),
    hl.antisymm (h.trans (extent_le_lindelofDegree _)), hu.antisymm
      ((h.trans (extent_le_spread _)).trans (spread_le_hereditaryLindelof _))⟩

end TopologyByExample.ThinDeletion
