/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Pieces
import Mathlib.Tactic

/-!
# The topology of the identified union

Take the final topology for the inclusions of the pieces. Overlaps
are finite sets of isolated points, so each inclusion is a clopen
embedding. All points from the label set are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

namespace Diagram

variable {I : Type} {a : I → Ordinal.{0}} {P : ∀ i, Example (a i)} (d : Diagram P)

instance : TopologicalSpace d.Point where
  IsOpen U := ∀ i, IsOpen (d.incl i ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h g i := (h i).inter (g i)
  isOpen_sUnion C h i := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ h U hu i

theorem base_open (l : Labels) : IsOpen ({Point.base l} : Set d.Point) := by
  intro i
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  refine ⟨{x}, singleton_subset_iff.mpr hx, mem_iso.mp ?_, rfl⟩
  by_contra h
  change d.incl i x = .base l at hx
  simp [incl, h] at hx

theorem base_closed (l : Labels) : IsClosed ({Point.base l} : Set d.Point) := by
  rw [← isOpen_compl_iff]
  intro i
  rw [preimage_compl]
  exact ((finite_singleton _).preimage (d.injective i).injOn).isClosed.isOpen_compl

theorem overlap_label {i j : I} (hn : i ≠ j) {x : (P i).X} {y : (P j).X}
    (h : d.incl i x = d.incl j y) :
    ∃ hx : x ∈ iso (P i).X, d.label i ⟨x, hx⟩ ∈ range (d.label j) := by
  by_cases hx : x ∈ iso (P i).X
  · refine ⟨hx, ?_⟩
    by_cases hy : y ∈ iso (P j).X
    · exact ⟨⟨y, hy⟩, by simpa [incl, hx, hy] using h.symm⟩
    simp [incl, hx, hy] at h
  by_cases hy : y ∈ iso (P j).X <;> simp [incl, hx, hy, hn] at h

theorem open_embedding (i : I) : IsOpenEmbedding (d.incl i) := by
  apply isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
  refine ⟨continuous_def.mpr fun _ h ↦ h i, d.injective i, fun U hu j ↦ ?_⟩
  by_cases hn : j = i
  · subst j
    rwa [(d.injective i).preimage_image]
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨y, hy, he⟩ := hx
  obtain ⟨hx, -⟩ := d.overlap_label hn he.symm
  exact ⟨{x}, singleton_subset_iff.mpr ⟨y, hy, he⟩, mem_iso.mp hx, rfl⟩

theorem closed_range (i : I) : IsClosed (range (d.incl i)) := by
  rw [← isOpen_compl_iff]
  intro j
  rw [preimage_compl, isOpen_compl_iff]
  by_cases hn : j = i
  · subst j
    rw [preimage_range]
    exact isClosed_univ
  apply Set.Finite.isClosed
  refine (((d.overlap hn).image (Point.base (d := d))).preimage (d.injective j).injOn).subset ?_
  rintro x ⟨y, he⟩
  obtain ⟨hx, hh⟩ := d.overlap_label hn he.symm
  exact ⟨_, ⟨mem_range_self _, hh⟩, by simp [incl, hx]⟩

end Diagram

end TopologyByExample.OpenProblems.Resolved.GluedHeights
