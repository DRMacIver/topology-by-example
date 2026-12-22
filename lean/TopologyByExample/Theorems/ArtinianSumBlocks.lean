/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianSumActions
import TopologyByExample.Theorems.HomeomorphismGroupSums

/-!
# Recognizing summands by their connected components

Two disjoint lists of homeomorphism types give invariant summands.
Express the separation of the lists using clopen embeddings, so the
test passes directly to binary sums.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups

universe u

/-- No clopen copies of the two spaces can intersect. -/
@[expose] def SeparateCopies (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ {Z : Type u} [TopologicalSpace Z] {f : X → Z} {g : Y → Z},
    IsClosedEmbedding f → IsOpenEmbedding f → IsClosedEmbedding g → IsOpenEmbedding g →
    Disjoint (range f) (range g)

namespace SeparateCopies

variable {X Y W : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace W]

/-- Connected clopen subspaces which meet coincide. -/
theorem of_not_homeomorphic [PreconnectedSpace X] [PreconnectedSpace Y]
    (h : ¬Nonempty (X ≃ₜ Y)) : SeparateCopies X Y := by
  intro Z _ f g hf of' hg og
  by_contra hn
  obtain ⟨z, hz, hz'⟩ := not_disjoint_iff.mp hn
  have he : range f = range g := Subset.antisymm
    ((isPreconnected_range hf.continuous).subset_isClopen
      ⟨hg.isClosed_range, og.isOpen_range⟩ ⟨z, hz, hz'⟩)
    ((isPreconnected_range hg.continuous).subset_isClopen
      ⟨hf.isClosed_range, of'.isOpen_range⟩ ⟨z, hz', hz⟩)
  exact h ⟨(hf.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr he)).trans hg.isEmbedding.toHomeomorph.symm⟩

/-- Separation is symmetric. -/
theorem symm (h : SeparateCopies X Y) : SeparateCopies Y X := by
  intro Z _ f g hf of' hg og
  exact (h hg og hf of').symm

/-- Two summands can be checked separately. -/
theorem sum_left (h : SeparateCopies X W) (k : SeparateCopies Y W) :
    SeparateCopies (X ⊕ Y) W := by
  intro Z _ f g hf of' hg og
  refine disjoint_left.mpr ?_
  rintro _ ⟨x | y, rfl⟩ hz
  · exact disjoint_left.mp (h (hf.comp IsClosedEmbedding.inl)
      (of'.comp IsOpenEmbedding.inl) hg og) (mem_range_self x) hz
  exact disjoint_left.mp (k (hf.comp IsClosedEmbedding.inr)
    (of'.comp IsOpenEmbedding.inr) hg og) (mem_range_self y) hz

/-- The symmetric rule for sums in the second argument. -/
theorem sum_right (h : SeparateCopies W X) (k : SeparateCopies W Y) :
    SeparateCopies W (X ⊕ Y) := symm (sum_left (symm h) (symm k))

/-- A pair passing the clopen embedding test gives invariant summands. -/
theorem invariant (h : SeparateCopies X Y) (e : X ⊕ Y ≃ₜ X ⊕ Y) :
    e '' range Sum.inl = range Sum.inl := by
  apply sum_preserves_inl_of_image_inr_subset _ e
  intro f
  rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
  rw [← compl_range_inl]
  exact fun k ↦ disjoint_left.mp (h IsClosedEmbedding.inl IsOpenEmbedding.inl
    (f.isClosedEmbedding.comp IsClosedEmbedding.inr)
    (f.isOpenEmbedding.comp IsOpenEmbedding.inr)) k (mem_range_self y)

/-- The criterion for distinct connected types is stable under sums,
and implies that all automorphisms respect the partition. -/
theorem rules (X Y W : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace W] :
    (PreconnectedSpace X → PreconnectedSpace Y → ¬Nonempty (X ≃ₜ Y) → SeparateCopies X Y) ∧
    (SeparateCopies X W → SeparateCopies Y W → SeparateCopies (X ⊕ Y) W) ∧
    (SeparateCopies W X → SeparateCopies W Y → SeparateCopies W (X ⊕ Y)) ∧
    (SeparateCopies X Y → ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl) :=
  ⟨fun _ _ ↦ of_not_homeomorphic, sum_left, sum_right, invariant⟩

end SeparateCopies

end TopologyByExample.HomeoGroups
