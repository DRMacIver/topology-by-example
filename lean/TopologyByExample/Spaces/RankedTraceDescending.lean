/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceGradedCovers
public import TopologyByExample.Spaces.RankedTraceCofinal
public import TopologyByExample.Spaces.RankedTraceReflection
public import TopologyByExample.Spaces.RankedTraceLindelof

/-!
# Descending grades give hereditary Lindelöfness without hereditary separability

A countable subset of the trace misses an open final segment of the countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

theorem Graded.no_separable {a : Branch → OmegaOne} (ha : Surjective a) :
    ¬SeparableSpace (Graded (OrderDual.toDual ∘ a)) := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Graded (OrderDual.toDual ∘ a))
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image (a ∘ Graded.val))
  obtain ⟨t, ht⟩ := exists_gt b
  obtain ⟨x, rfl⟩ := ha t
  obtain ⟨y, hy, hyd⟩ := hd.inter_open_nonempty _ (Graded.initial (OrderDual.toDual (a x)))
    ⟨⟨x⟩, le_refl (OrderDual.toDual (a x))⟩
  exact ht.not_ge (le_trans (show a x ≤ a y.val from hy) (hb (mem_image_of_mem _ hyd)))

theorem descending {a : Branch → OmegaOne} (ha : Surjective a) :
    HereditarilyLindelofSpace (Space (Graded.forget (OrderDual.toDual ∘ a))) ∧
    ¬HereditarilySeparableSpace (Space (Graded.forget (OrderDual.toDual ∘ a))) := by
  have hc := Graded.continuous (OrderDual.toDual ∘ a)
  refine ⟨(hl_iff hc).mpr (Graded.hl _), fun h ↦ Graded.no_separable ha ?_⟩
  have hh := (hs_iff hc).mp h
  obtain ⟨D, -, hD, hd⟩ :=
    HereditarilySeparableSpace.exists_countable_subset_closure
      (univ : Set (Graded (OrderDual.toDual ∘ a)))
  exact ⟨D, hD, fun x ↦ hd (mem_univ x)⟩

end TopologyByExample.RankedTrace
