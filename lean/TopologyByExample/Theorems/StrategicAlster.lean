/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrategicGDelta
public import TopologyByExample.Theorems.GDeltaLindelof
public import TopologyByExample.Theorems.LindelofPowerCovers
import all TopologyByExample.Theorems.CoverGames

/-!
# Strategic single selections imply the Alster property

The point game gives a Lindelöf Gδ modification, and the
compact game thins a Gδ cover of compact sets directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A winning strategy for single selections in the point game
implies Lindelöfness of the Gδ modification. -/
theorem LindelofGDeltaModification.of_strategicallyRothberger
    (h : Wins .point .one .history X) : LindelofGDeltaModification X := by
  refine iff_covers.mpr fun G ho he ↦ ?_
  have hc : Covers .point G := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨A, ha, hx⟩ := mem_sUnion.mp (he.symm ▸ mem_univ x)
    exact ⟨_, ha, singleton_subset_iff.mpr hx⟩
  obtain ⟨D, hd, hdc, hs⟩ := h.gdelta_subcover ho hc
  refine ⟨D, hd, hdc, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨A, ha, hx⟩ := hs {x} ⟨x, rfl⟩
  exact mem_sUnion.mpr ⟨_, ha, hx rfl⟩

/-- A winning strategy for single selections in the compact game
implies the Alster property. -/
theorem Alster.of_strategicallyKRothberger
    (h : Wins .compact .one .history X) : Alster X := by
  refine iff_compact_cover.mpr fun G ho hc ↦ ?_
  obtain ⟨D, hd, hdc, hs⟩ := h.gdelta_subcover ho hc
  refine ⟨D, hd, hdc, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨A, ha, hx⟩ := hs {x} isCompact_singleton
  exact mem_sUnion.mpr ⟨_, ha, hx rfl⟩

end TopologyByExample
