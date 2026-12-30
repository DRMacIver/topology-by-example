/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RealChartPunctures.Reflect
public import TopologyByExample.Spaces.LineBridges.EarringProfile

/-!
# Small essential loops survive adjoining bridges

The bridge points form a closed discrete set with open real
neighbourhoods. The original earring retains its small essential loops.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)
  [PathConnectedSpace Y]

theorem injective (N : Type) [Finite N] (y : Y) :
    Injective (homotopyGroupMap (N := N) ⟨D.base, D.open_base.continuous⟩ y) := by
  refine Punctures.injective (j := ⟨D.base, D.open_base.continuous⟩) D.open_base ?_ ?_ N y
  · change IsDiscrete (range D.base)ᶜ
    rw [D.remainder]
    exact D.discrete
  intro x hx
  change x ∈ (range D.base)ᶜ at hx
  rw [D.remainder] at hx
  obtain ⟨b, rfl⟩ := hx
  exact D.chart_at b

theorem reflect_semi_simple (h : LocalHomotopy.SemiSimple D.Space) :
    LocalHomotopy.SemiSimple Y := by
  refine Punctures.semi_simple (j := ⟨D.base, D.open_base.continuous⟩) D.open_base ?_ ?_ h
  · change IsDiscrete (range D.base)ᶜ
    rw [D.remainder]
    exact D.discrete
  intro x hx
  change x ∈ (range D.base)ᶜ at hx
  rw [D.remainder] at hx
  obtain ⟨b, rfl⟩ := hx
  exact D.chart_at b

end Rows

namespace BridgedEarring

theorem not_semi_simple : ¬ LocalHomotopy.SemiSimple Space :=
  fun h ↦ HomotopyMore.earring (row.reflect_semi_simple h)

end BridgedEarring

end TopologyByExample.LineBridges
