/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinOpen
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable compact subsets of Bernstein colors

Compact subsets are countable, so have empty interior and are totally
disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal

variable {V : Type} [TopologicalSpace V] [PolishSpace V] {X : Set V}

theorem Bernstein.compact_countable (hX : Bernstein X) {K : Set X} (hk : IsCompact K) :
    K.Countable := by
  have hc := hX.closed_countable (hk.image continuous_subtypeVal).isClosed
    (image_subset_iff.mpr fun x _ ↦ x.property)
  exact (hc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)

theorem Bernstein.punctiform (hX : Bernstein X) : PunctiformSpace X := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable V
  exact ⟨fun K hk hp ↦ (hX.compact_countable hk).isTotallyDisconnected K Subset.rfl hp⟩

theorem Bernstein.nowhere_compact [PerfectSpace V] (hX : Bernstein X) :
    NowhereLocallyCompactSpace X := by
  constructor
  intro K hk
  apply not_nonempty_iff_eq_empty.mp
  intro hn
  have hc := le_aleph0_iff_set_countable.mpr ((hX.compact_countable hk).mono interior_subset)
  rw [hX.open_card isOpen_interior hn] at hc
  exact aleph0_lt_continuum.not_ge hc

end TopologyByExample.CDHBernstein
