/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceRegularSubspace
public import TopologyByExample.Spaces.RankedTraceHomogeneous

/-!
# No countable-dimensional proper extension

A countable cover by regular subspaces would contradict the Baire theorem on the line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem no_countable_dimension (hr : Continuous r) (hn : ¬CompactSpace X) :
    ¬CountableDimensionalSpace (Space r) := by
  intro h
  obtain ⟨A, ha, hz⟩ := h.out
  have hm := isMeagre_iUnion fun n ↦ (regular_nowhere hr hn (A n)).isMeagre
  rw [← image_iUnion, ha, image_univ, out.surjective.range_eq] at hm
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hm

theorem nowhere_locally_compact (hr : Continuous r) (hn : ¬CompactSpace X) :
    NowhereLocallyCompactSpace (Space r) := by
  have := T2Space.of_injective_continuous out.injective (continuous_out (r := r))
  refine ⟨fun K hk ↦ ?_⟩
  have := isCompact_iff_compactSpace.mp hk
  have he := regular_nowhere hr hn K
  by_contra h
  obtain ⟨U, hu, hne, hs⟩ := inside isOpen_interior (ne_empty_iff_nonempty.mp h)
  obtain ⟨x, hx⟩ := hne
  have hsub : U ⊆ closure (out '' K) :=
    fun y hy ↦ subset_closure ⟨out.symm y, interior_subset (hs (a := out.symm y) hy), rfl⟩
  have h' := interior_maximal hsub hu hx
  rw [he] at h'
  exact h'

end TopologyByExample.RankedTrace
