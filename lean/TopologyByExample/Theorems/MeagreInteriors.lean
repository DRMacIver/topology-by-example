/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Tactic.TypeStar

/-!
# Compact subsets of meagre Hausdorff spaces

The interior would be both Baire and meagre in itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A meagre Hausdorff space has no point with a compact neighbourhood. -/
theorem nowhereLocallyCompact_of_meagre {X : Type*} [TopologicalSpace X] [T2Space X]
    (h : IsMeagre (univ : Set X)) : NowhereLocallyCompactSpace X := by
  constructor
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : BaireSpace (interior K) :=
    (IsOpenEmbedding.inclusion interior_subset (isOpen_interior.preimage
      continuous_subtypeVal)).baireSpace
  by_contra hn
  have : Nonempty (interior K) := (ne_empty_iff_nonempty.mp hn).to_subtype
  have hm : IsMeagre (univ : Set (interior K)) :=
    h.preimage_of_isOpenMap continuous_subtypeVal
      isOpen_interior.isOpenEmbedding_subtypeVal.isOpenMap
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hm

end TopologyByExample
