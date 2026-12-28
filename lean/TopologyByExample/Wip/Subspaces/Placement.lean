/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.Sums
import TopologyByExample.Theorems.SubspaceMaps

/-!
# Keeping specified image conditions in a disjoint sum

One summand fixes the exact signs of openness, closedness and local closedness.
For further summands we need only the positive signs. Postcomposition with a
clopen embedding leaves all three signs unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IndependentProjection

open Subspaces

/-- The three image conditions distinguished in the marked sum construction. -/
structure Placement where
  /-- Openness. -/
  opened : Prop
  /-- Closedness. -/
  closed : Prop
  /-- Local closedness. -/
  locallyClosed : Prop

namespace Placement

variable (q : Placement) {A B X Y : Type*} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace X] [TopologicalSpace Y]

/-- A summand with all required positive signs. -/
structure Allows (f : A → X) : Prop extends IsEmbedding f where
  /-- Preserve openness when requested. -/
  opened : q.opened → IsOpen (range f)
  /-- Preserve closedness when requested. -/
  closed : q.closed → IsClosed (range f)
  /-- Preserve local closedness when requested. -/
  locallyClosed : q.locallyClosed → IsLocallyClosed (range f)

/-- A summand with exactly the specified image conditions. -/
structure Matches (f : A → X) : Prop extends IsEmbedding f where
  /-- The image has the specified openness. -/
  opened : IsOpen (range f) ↔ q.opened
  /-- The image has the specified closedness. -/
  closed : IsClosed (range f) ↔ q.closed
  /-- The image has the specified local closedness. -/
  locallyClosed : IsLocallyClosed (range f) ↔ q.locallyClosed

variable {q} {f : A → X} {g : B → Y}

/-- Any clopen inclusion can be added as another summand. -/
theorem Allows.of_clopen (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f) : q.Allows f :=
  ⟨ho.isEmbedding, fun _ ↦ ho.isOpen_range, fun _ ↦ hc.isClosed_range,
    fun _ ↦ ho.isOpen_range.isLocallyClosed⟩

/-- Forget all the negative signs. -/
theorem Matches.allows (hf : q.Matches f) : q.Allows f :=
  ⟨hf.toIsEmbedding, hf.opened.mpr, hf.closed.mpr, hf.locallyClosed.mpr⟩

/-- A summand satisfying the positive requirements does not disturb the fixed signs. -/
theorem Matches.sum (hf : q.Matches f) (hg : q.Allows g) : q.Matches (Sum.map f g) where
  toIsEmbedding := sum_embedding hf.toIsEmbedding hg.toIsEmbedding
  opened := sum_open.trans (hf.opened.and Iff.rfl |>.trans (and_iff_left_of_imp hg.opened))
  closed := sum_closed.trans (hf.closed.and Iff.rfl |>.trans (and_iff_left_of_imp hg.closed))
  locallyClosed := sum_locallyClosed.trans
    (hf.locallyClosed.and Iff.rfl |>.trans (and_iff_left_of_imp hg.locallyClosed))

/-- The same statement with the fixed summand on the right. -/
theorem Allows.sum (hf : q.Allows f) (hg : q.Matches g) : q.Matches (Sum.map f g) where
  toIsEmbedding := sum_embedding hf.toIsEmbedding hg.toIsEmbedding
  opened := sum_open.trans (Iff.rfl.and hg.opened |>.trans (and_iff_right_of_imp hf.opened))
  closed := sum_closed.trans (Iff.rfl.and hg.closed |>.trans (and_iff_right_of_imp hf.closed))
  locallyClosed := sum_locallyClosed.trans
    (Iff.rfl.and hg.locallyClosed |>.trans (and_iff_right_of_imp hf.locallyClosed))

/-- Including the ambient space as a clopen summand also preserves the signs. -/
theorem Matches.comp (hf : q.Matches f) {e : X → Y} (ho : IsOpenEmbedding e)
    (hc : IsClosedEmbedding e) : q.Matches (e ∘ f) := by
  have he := SubspaceMaps.preimage_range_comp f ho.isEmbedding
  refine ⟨ho.isEmbedding.comp hf.toIsEmbedding, ?_, ?_, ?_⟩
  · rw [← hf.opened]
    exact ⟨fun h ↦ he ▸ h.preimage ho.continuous,
      fun h ↦ by rw [range_comp]; exact ho.isOpenMap _ h⟩
  · rw [← hf.closed]
    exact ⟨fun h ↦ he ▸ h.preimage ho.continuous,
      fun h ↦ by rw [range_comp]; exact hc.isClosedMap _ h⟩
  · rw [← hf.locallyClosed]
    exact ⟨fun h ↦ he ▸ h.preimage ho.continuous,
      fun h ↦ by rw [range_comp]; exact h.image ho.isInducing ho.isOpen_range.isLocallyClosed⟩

end Placement

end TopologyByExample.IndependentProjection
