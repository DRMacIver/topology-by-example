/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.FiniteLeafExtension
import Mathlib.Tactic.TypeStar

/-!
# Strong zero-dimensionality at a retract with isolated complement

Separate the traces of two zero sets on the retract. Their inverse-image
separator may need correction off the retract, where all points are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace StronglyZeroDimensionalSpace

/-- A retract of a strongly zero-dimensional space is strongly zero-dimensional. -/
theorem of_retraction {p : Y → X} {s : X → Y} (hp : Continuous p) (hs : Continuous s)
    (he : LeftInverse p s) (h : StronglyZeroDimensionalSpace Y) :
    StronglyZeroDimensionalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, hu, ua, ub⟩ := h.out _ _ (ha.preimage hp) (hb.preimage hp) (hd.preimage p)
  refine ⟨s ⁻¹' U, hu.preimage hs, fun x hx ↦ ua ?_, fun x hx ↦ ub ?_⟩
  · exact (show p (s x) ∈ A from (he x).symm ▸ hx)
  exact (show p (s x) ∈ B from (he x).symm ▸ hx)

/-- If all points outside the retract are isolated, strong zero-dimensionality
is also inherited from the retract. -/
theorem iff_of_isolated_compl {p : Y → X} {s : X → Y} (hp : Continuous p) (hs : Continuous s)
    (he : LeftInverse p s) (hi : ∀ y ∉ range s, IsOpen ({y} : Set Y)) :
    StronglyZeroDimensionalSpace Y ↔ StronglyZeroDimensionalSpace X := by
  refine ⟨of_retraction hp hs he, fun h ↦ ⟨?_⟩⟩
  intro A B ha hb hd
  obtain ⟨W, hw, wa, wb⟩ := h.out _ _ (ha.preimage hs) (hb.preimage hs) (hd.preimage s)
  let U := (p ⁻¹' W \ B) ∪ A
  have hua : A ⊆ U := subset_union_right
  have hub : B ⊆ Uᶜ := by
    rintro y hy (h | h)
    · exact h.2 hy
    exact disjoint_left.mp hd h hy
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ?_⟩, hua, hub⟩
  · refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    by_cases h : y ∈ range s
    · obtain ⟨x, rfl⟩ := h
      have hyw : s x ∈ p ⁻¹' Wᶜ := by
        change p (s x) ∉ W
        rw [he x]
        exact fun hx ↦ hy (.inl ⟨show p (s x) ∈ W from (he x).symm ▸ hx,
          fun hb ↦ wb hb hx⟩)
      refine Filter.mem_of_superset (((hw.isClosed.isOpen_compl.preimage hp).sdiff
        ha.isClosed).mem_nhds ⟨hyw, fun ha ↦ hy (hua ha)⟩) ?_
      rintro _ ⟨hn, ha⟩ (h | h)
      · exact hn h.1
      exact ha h
    exact Filter.mem_of_superset ((hi _ h).mem_nhds rfl) (singleton_subset_iff.mpr hy)
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  by_cases h : y ∈ range s
  · obtain ⟨x, rfl⟩ := h
    have hyw : s x ∈ p ⁻¹' W := by
      rcases hy with hh | hh
      · exact hh.1
      exact (show p (s x) ∈ W from (he x).symm ▸ wa hh)
    exact Filter.mem_of_superset (((hw.isOpen.preimage hp).sdiff hb.isClosed).mem_nhds
      ⟨hyw, fun hh ↦ hub hh hy⟩) subset_union_left
  exact Filter.mem_of_superset ((hi _ h).mem_nhds rfl) (singleton_subset_iff.mpr hy)

end StronglyZeroDimensionalSpace

/-- Strong zero-dimensionality of the private extension. -/
theorem PrivateExtension.stronglyZeroDimensional_iff :
    StronglyZeroDimensionalSpace (PrivateExtension X) ↔ StronglyZeroDimensionalSpace X := by
  refine StronglyZeroDimensionalSpace.iff_of_isolated_compl continuous_proj
    embedding.continuous (fun _ ↦ rfl) ?_
  rintro (x | ⟨x, i⟩) hx
  · exact (hx (mem_range_self _)).elim
  exact open_leaf x i

/-- Strong zero-dimensionality of the private sequence extension. -/
theorem FiniteLeafExtension.stronglyZeroDimensional_iff :
    StronglyZeroDimensionalSpace (FiniteLeafExtension X) ↔ StronglyZeroDimensionalSpace X := by
  refine StronglyZeroDimensionalSpace.iff_of_isolated_compl continuous_proj
    embedding.continuous (fun _ ↦ rfl) ?_
  rintro (x | p) hx
  · exact (hx (mem_range_self _)).elim
  exact (clopen_leaf p).isOpen

end TopologyByExample
