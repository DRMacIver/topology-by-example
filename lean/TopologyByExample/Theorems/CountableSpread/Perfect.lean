/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread.Image
import TopologyByExample.Theorems.SequentialB.CountableSpread
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Separability of perfectly normal compacta and countable spread

The assertion that every perfectly normal compact Hausdorff space is
separable is equivalent to hereditary separability of every compact
Hausdorff space of countable spread.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CountableSpread

open TopologicalSpace

/-- A compact Hausdorff space of countable spread is hereditarily separable if
perfectly normal compact Hausdorff spaces are separable. The hypothesis is needed
only for spaces in the smallest universe. -/
theorem hereditarilySeparable_of_perfectlyNormal_separable
    (h : ∀ (Y : Type) [TopologicalSpace Y], CompactSpace Y → T2Space Y →
      PerfectlyNormalSpace Y → SeparableSpace Y) {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountableSpread X] : HereditarilySeparableSpace X := by
  have : CountablyTightSpace X := countablyTightSpace_of_countableSpread
  by_contra hn
  obtain ⟨C, hc, f, hf, hp, hs⟩ := exists_perfectlyNormal_image hn
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc.isCompact
  exact hs (h _ (isCompact_iff_compactSpace.mp (isCompact_range hf)) inferInstance hp)

/-- Two equivalent forms of separability for compact Hausdorff spaces. -/
theorem perfectlyNormal_separable_iff :
    (∀ (Y : Type) [TopologicalSpace Y], CompactSpace Y → T2Space Y →
      PerfectlyNormalSpace Y → SeparableSpace Y) ↔
    (∀ (Y : Type) [TopologicalSpace Y], CompactSpace Y → T2Space Y →
      CountableSpread Y → HereditarilySeparableSpace Y) := by
  refine ⟨fun h _ _ _ _ _ ↦ hereditarilySeparable_of_perfectlyNormal_separable h, ?_⟩
  intro h Y _ _ _ _
  have : HereditarilyLindelofSpace Y :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have := h Y inferInstance inferInstance countableSpread_of_hereditarilyLindelof
  exact CompactHausdorff.hereditarilySeparable_separable

end TopologyByExample.CountableSpread
