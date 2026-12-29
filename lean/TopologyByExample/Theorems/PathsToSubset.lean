/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Tactic.TypeStar

/-!
# Paths to a preconnected subset

A continuous section and paths in the fibres to its image lift preconnectedness of
arbitrary subsets of the base. For path preconnectedness of the whole space, the paths
need only reach the image of a continuous map. If the paths to a section vary
continuously, the section and retraction give a homotopy equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A set is preconnected if each of its points can be joined within it to a point of
a fixed preconnected subset. -/
theorem isPreconnected_of_joinedIn {S B : Set X} (hB : IsPreconnected B) (hBS : B ⊆ S)
    (hpath : ∀ x ∈ S, ∃ b ∈ B, JoinedIn S x b) : IsPreconnected S := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isPreconnected_empty
  obtain ⟨b, hb, -⟩ := hpath x hx
  refine isPreconnected_of_forall b fun y hy ↦ ?_
  obtain ⟨c, hc, γ, hγ⟩ := hpath y hy
  exact ⟨B ∪ range γ, union_subset hBS (range_subset_iff.mpr hγ), .inl hb,
    .inr ⟨0, γ.source⟩,
    hB.union c hc ⟨1, γ.target⟩ (isPreconnected_range γ.continuous)⟩

/-- If each point is joined within its fibre to a continuous section, the preimage
of every preconnected set is preconnected. -/
theorem isPreconnected_preimage_of_paths_to_section {r : X → Y} {i : Y → X}
    (hi : Continuous i) (hri : LeftInverse r i) (γ : ∀ x, Path (i (r x)) x)
    (hγ : ∀ x t, r (γ x t) = r x) {S : Set Y} (hS : IsPreconnected S) :
    IsPreconnected (r ⁻¹' S) := by
  refine isPreconnected_of_joinedIn (hS.image i hi.continuousOn) ?_ fun x hx ↦ ?_
  · rintro _ ⟨y, hy, rfl⟩
    rwa [mem_preimage, hri y]
  · refine ⟨i (r x), ⟨r x, hx, rfl⟩, JoinedIn.symm ⟨γ x, fun t ↦ ?_⟩⟩
    rwa [mem_preimage, hγ]

/-- If every point is joined to the image of a path preconnected space under a continuous
map, the target is path preconnected too. -/
theorem PathPreconnectedSpace.of_joined_image [PathPreconnectedSpace Y] {i : Y → X}
    (hi : Continuous i) (h : ∀ x, ∃ y, Joined (i y) x) : PathPreconnectedSpace X := by
  refine ⟨fun x x' ↦ ?_⟩
  obtain ⟨y, hy⟩ := h x
  obtain ⟨y', hy'⟩ := h x'
  exact hy.symm.trans (((PathPreconnectedSpace.joined y y').map hi).trans hy')

open ContinuousMap in
/-- A retraction is a homotopy equivalence when paths from the section to each point
can be chosen continuously. The paths need not stay in the fibres. -/
@[expose] def homotopyEquivOfSectionPaths (r : C(X, Y)) (i : C(Y, X)) (hri : LeftInverse r i)
    (γ : ∀ x, Path (i (r x)) x) (hγ : Continuous fun p : unitInterval × X ↦ γ p.2 p.1) :
    X ≃ₕ Y where
  toFun := r
  invFun := i
  left_inv := ⟨{
    toFun := fun p ↦ γ p.2 p.1
    continuous_toFun := hγ
    map_zero_left := fun x ↦ (γ x).source
    map_one_left := fun x ↦ (γ x).target }⟩
  right_inv := by
    rw [show r.comp i = ContinuousMap.id Y from ContinuousMap.ext hri]

end TopologyByExample
