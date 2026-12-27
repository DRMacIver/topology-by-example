/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountableRetractions
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.FiniteLeafExtension
import TopologyByExample.Operators.DuplicateTransfers
import TopologyByExample.Theorems.TinyBundle026

/-!
# Functional countability of duplicates and private sequence extensions

The extra condition in both constructions is countable extent of the enlarged
space. For T₁ spaces it can equivalently be imposed on the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace AlexandroffDuplicate

/-- The real-image criterion for the duplicate, with no separation assumptions. -/
theorem functionallyCountable_iff : FunctionallyCountable (AlexandroffDuplicate X) ↔
    FunctionallyCountable X ∧
    ∀ S : Set (AlexandroffDuplicate X), ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  have ho (x : AlexandroffDuplicate X) (hx : x ∉ range inner) : IsOpen {x} := by
    induction x using induction with
    | inner y => exact (hx (mem_range_self y)).elim
    | outer y => exact (isClopen_singleton_outer y).isOpen
  exact ⟨fun h ↦ ⟨h.image continuous_fst fun x ↦ ⟨inner x, rfl⟩,
      h.countableExtent_retract continuous_fst continuous_inner fst_inner ho
        fst_outer isClopen_singleton_outer⟩,
    fun h ↦ FunctionallyCountable.of_retract continuous_fst continuous_inner fst_inner ho h.1 h.2⟩

end AlexandroffDuplicate

namespace FiniteLeafExtension

/-- Countable extent passes to the private sequence extension of a T₁ space. -/
theorem countableExtent_preserve [T1Space X]
    (h : ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) :
    ∀ S : Set (FiniteLeafExtension X), ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro S hs
  have hp : ¬(proj '' S).Countable := by
    intro hc
    refine hs (((hc.image base).union
      ((hc.prod (countable_univ (α := ℕ))).image leaf)).mono ?_)
    rintro (y | p) hy
    · exact Or.inl ⟨y, mem_image_of_mem proj hy, rfl⟩
    · exact Or.inr ⟨p, ⟨mem_image_of_mem proj hy, mem_univ _⟩, rfl⟩
  obtain ⟨x, hx⟩ := h _ hp
  refine ⟨base x, accPt_iff_nhds.mpr fun W hw ↦ ?_⟩
  obtain ⟨V, hvw, hv, hxb⟩ := mem_nhds_iff.mp hw
  obtain ⟨U, F, hu, hxu, hf, hb⟩ := hv x hxb
  have ho : IsOpen (U \ (Prod.fst '' F \ {x})) :=
    hu.sdiff (hf.image Prod.fst).sdiff.isClosed
  obtain ⟨_, ⟨⟨hy, hn⟩, ⟨p, hp, rfl⟩⟩, hne⟩ := accPt_iff_nhds.mp hx _
    (ho.mem_nhds ⟨hxu, fun h ↦ h.2 rfl⟩)
  refine ⟨p, ⟨hvw (hb ⟨hy, ?_⟩), hp⟩, fun he ↦ hne (congrArg proj he)⟩
  rintro ⟨z, hz, rfl⟩
  exact hn ⟨mem_image_of_mem Prod.fst hz, hne⟩

/-- Countable extent passes back to the original space along its closed copy. -/
theorem countableExtent_reflect
    (h : ∀ S : Set (FiniteLeafExtension X), ¬S.Countable → ∃ x, AccPt x (𝓟 S)) :
    ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S) :=
  countableExtent_of_isClosedEmbedding embedding h

/-- The real-image criterion for the private sequence extension. -/
theorem functionallyCountable_iff : FunctionallyCountable (FiniteLeafExtension X) ↔
    FunctionallyCountable X ∧
    ∀ S : Set (FiniteLeafExtension X), ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  have ho (x : FiniteLeafExtension X) (hx : x ∉ range base) : IsOpen {x} := by
    cases x with
    | base y => exact (hx (mem_range_self y)).elim
    | leaf p => exact (clopen_leaf p).isOpen
  exact ⟨fun h ↦ ⟨h.image continuous_proj fun x ↦ ⟨base x, rfl⟩,
      h.countableExtent_retract continuous_proj embedding.continuous (fun _ ↦ rfl) ho
        (s := fun x ↦ leaf (x, 0)) (fun _ ↦ rfl) (fun _ ↦ clopen_leaf _)⟩,
    fun h ↦ FunctionallyCountable.of_retract continuous_proj embedding.continuous
      (fun _ ↦ rfl) ho h.1 h.2⟩

end FiniteLeafExtension

end TopologyByExample
