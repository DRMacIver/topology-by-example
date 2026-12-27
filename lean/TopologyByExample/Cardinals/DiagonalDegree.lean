/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenIntersections
public import TopologyByExample.Theorems.RegularDiagonal
import Mathlib.Tactic.TypeStar

/-!
# The diagonal degree and its regular version

The diagonal degree counts open neighbourhoods of the diagonal whose
intersection is the diagonal. The regular version intersects their
closures. The domains are the T₁ and Urysohn spaces respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- The diagonal degree of a T₁ space, with infinite floor. -/
def diagonalDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  openIntersectionDegree (diagonal X) id

/-- The regular diagonal degree of a Urysohn space, with infinite floor. -/
def regularDiagonalDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  openIntersectionDegree (diagonal X) closure

/-- Diagonal degree has countable lower bound. -/
theorem aleph0_le_diagonalDegree (X : Type u) [TopologicalSpace X] : ℵ₀ ≤ diagonalDegree X :=
  le_max_left _ _

/-- Regular diagonal degree has countable lower bound. -/
theorem aleph0_le_regularDiagonalDegree (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ regularDiagonalDegree X := le_max_left _ _

/-- The complement of each off-diagonal point is a diagonal neighbourhood. -/
theorem diagonalDegree_le_iff [T1Space X] (hκ : ℵ₀ ≤ κ) :
    diagonalDegree X ≤ κ ↔ HasOpenIntersection (diagonal X) id κ := by
  refine openIntersectionDegree_le_iff hκ (fun _ ↦ Subset.rfl) fun p hp ↦ ?_
  exact ⟨{p}ᶜ, isClosed_singleton.isOpen_compl, fun _ hn he ↦ hp (he ▸ hn),
    fun ht ↦ ht rfl⟩

/-- Complement the product of disjoint closed neighbourhoods of two distinct points. -/
theorem exists_diagonal_nhds [T25Space X] {p : X × X} (hp : p ∉ diagonal X) :
    ∃ u, IsOpen u ∧ diagonal X ⊆ u ∧ p ∉ closure u := by
  obtain ⟨u, hx, hu, v, hy, hv, hd⟩ :=
    exists_open_nhds_disjoint_closure (show p.1 ≠ p.2 from hp)
  let t := closure u ×ˢ closure v
  have ht : IsClosed t := isClosed_closure.prod isClosed_closure
  have hs : diagonal X ⊆ tᶜ := by
    rintro ⟨a, b⟩ (he : a = b) ⟨ha, hb⟩
    exact disjoint_left.mp hd (he ▸ ha) hb
  refine ⟨tᶜ, ht.isOpen_compl, hs, ?_⟩
  have hsub : u ×ˢ v ⊆ t := Set.prod_mono subset_closure subset_closure
  exact fun h ↦ closure_minimal (compl_subset_compl.mpr hsub)
    (hu.prod hv).isClosed_compl h ⟨hx, hy⟩

/-- Every bound above the countable floor is witnessed by a family of neighbourhoods. -/
theorem regularDiagonalDegree_le_iff [T25Space X] (hκ : ℵ₀ ≤ κ) :
    regularDiagonalDegree X ≤ κ ↔ HasOpenIntersection (diagonal X) closure κ :=
  openIntersectionDegree_le_iff hκ (fun _ ↦ subset_closure) fun _ ↦ exists_diagonal_nhds


/-- At the countable floor this is precisely a Gδ diagonal. -/
theorem diagonalDegree_eq_aleph0_iff [T1Space X] :
    diagonalDegree X = ℵ₀ ↔ IsGδ (diagonal X) := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_diagonalDegree X), diagonalDegree_le_iff le_rfl]
  constructor
  · rintro ⟨U, ho, he, hm⟩
    exact ⟨U, fun _ hu ↦ (ho _ hu).1, le_aleph0_iff_set_countable.mp hm,
      by simpa only [id, sInter_eq_biInter] using he.symm⟩
  rintro ⟨U, ho, hm, he⟩
  refine ⟨U, fun u hu ↦ ⟨ho _ hu, he.subset.trans (sInter_subset_of_mem hu)⟩,
    ?_, le_aleph0_iff_set_countable.mpr hm⟩
  simpa only [id, sInter_eq_biInter] using he.symm

/-- At the countable floor this is precisely a regular Gδ diagonal. -/
theorem regularDiagonalDegree_eq_aleph0_iff [T25Space X] :
    regularDiagonalDegree X = ℵ₀ ↔ RegularGDeltaDiagonal X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_regularDiagonalDegree X),
    regularDiagonalDegree_le_iff le_rfl]
  constructor
  · rintro ⟨U, ho, he, hm⟩
    exact ⟨U, le_aleph0_iff_set_countable.mp hm, ho, he⟩
  rintro ⟨U, hm, ho, he⟩
  exact ⟨U, ho, he, le_aleph0_iff_set_countable.mpr hm⟩

/-- The very same open family gives an ordinary diagonal. -/
theorem diagonalDegree_le_regularDiagonalDegree (X : Type u) [TopologicalSpace X] [T25Space X] :
    diagonalDegree X ≤ regularDiagonalDegree X := by
  have hκ := aleph0_le_regularDiagonalDegree X
  exact (diagonalDegree_le_iff hκ).mpr ((regularDiagonalDegree_le_iff hκ).mp le_rfl).of_closure

end TopologyByExample.Cardinals
