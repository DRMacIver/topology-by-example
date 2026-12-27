/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiagonalBounds
public import TopologyByExample.Operators.Product
import Mathlib.Tactic.TypeStar

/-!
# Diagonal degree in binary products

The diagonal in a product is determined by two coordinate tests.
The same calculation applies to closed pseudocharacter at a point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u}

private theorem diagonal_prod_eq :
    diagonal (X × Y) =
      (Prod.map Prod.fst Prod.fst ⁻¹' diagonal X) ∩
      (Prod.map Prod.snd Prod.snd ⁻¹' diagonal Y) := by
  ext p
  exact Prod.ext_iff

/-- The diagonal degree of a product is bounded by the maximum for its factors. -/
theorem diagonalDegree_prod_le (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] :
    diagonalDegree (X × Y) ≤ max (diagonalDegree X) (diagonalDegree Y) := by
  have hκ := (aleph0_le_diagonalDegree X).trans (le_max_left _ (diagonalDegree Y))
  rw [diagonalDegree_le_iff hκ, diagonal_prod_eq]
  exact (((diagonalDegree_le_iff hκ).mp (le_max_left ..)).preimage_id
    (continuous_fst.prodMap continuous_fst)).inter
    (((diagonalDegree_le_iff hκ).mp (le_max_right ..)).preimage_id
      (continuous_snd.prodMap continuous_snd)) hκ

/-- Both upper and lower bounds for nonempty factors. -/
theorem diagonalDegree_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] [Nonempty X] [Nonempty Y] :
    diagonalDegree (X × Y) = max (diagonalDegree X) (diagonalDegree Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine le_antisymm (diagonalDegree_prod_le X Y) (max_le ?_ ?_)
  · exact diagonalDegree_le_of_injective (continuous_id.prodMk (continuous_const (y := y)))
      fun _ _ h ↦ congrArg Prod.fst h
  exact diagonalDegree_le_of_injective ((continuous_const (y := x)).prodMk continuous_id)
    fun _ _ h ↦ congrArg Prod.snd h

/-- The analogous upper bound for the regular diagonal degree. -/
theorem regularDiagonalDegree_prod_le (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T25Space X] [T25Space Y] :
    regularDiagonalDegree (X × Y) ≤ max (regularDiagonalDegree X) (regularDiagonalDegree Y) := by
  have hκ := (aleph0_le_regularDiagonalDegree X).trans
    (le_max_left _ (regularDiagonalDegree Y))
  rw [regularDiagonalDegree_le_iff hκ, diagonal_prod_eq]
  exact (((regularDiagonalDegree_le_iff hκ).mp (le_max_left ..)).preimage_closure
    (continuous_fst.prodMap continuous_fst)).inter
    (((regularDiagonalDegree_le_iff hκ).mp (le_max_right ..)).preimage_closure
      (continuous_snd.prodMap continuous_snd)) hκ

/-- The regular diagonal degree of a product of two nonempty spaces. -/
theorem regularDiagonalDegree_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T25Space X] [T25Space Y] [Nonempty X] [Nonempty Y] :
    regularDiagonalDegree (X × Y) = max (regularDiagonalDegree X) (regularDiagonalDegree Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine le_antisymm (regularDiagonalDegree_prod_le X Y) (max_le ?_ ?_)
  · exact regularDiagonalDegree_le_of_injective (continuous_id.prodMk (continuous_const (y := y)))
      fun _ _ h ↦ congrArg Prod.fst h
  exact regularDiagonalDegree_le_of_injective ((continuous_const (y := x)).prodMk continuous_id)
    fun _ _ h ↦ congrArg Prod.snd h

/-- Bound closed pseudocharacter by intersecting the two inverse images of singletons. -/
theorem closedPseudocharacter_prod_le (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [T2Space Y] :
    closedPseudocharacter (X × Y) ≤ max (closedPseudocharacter X) (closedPseudocharacter Y) := by
  have hκ := (aleph0_le_closedPseudocharacter X).trans
    (le_max_left _ (closedPseudocharacter Y))
  refine (closedPseudocharacter_le_iff_intersection hκ).mpr fun p ↦ ?_
  have he : ({p} : Set (X × Y)) = (Prod.fst ⁻¹' {p.1}) ∩ (Prod.snd ⁻¹' {p.2}) :=
    Set.ext fun _ ↦ Prod.ext_iff
  rw [he]
  exact (((closedPseudocharacter_le_iff_intersection hκ).mp (le_max_left ..) p.1).preimage_closure
    continuous_fst).inter
    (((closedPseudocharacter_le_iff_intersection hκ).mp (le_max_right ..) p.2).preimage_closure
      continuous_snd) hκ

/-- Closed pseudocharacter is the maximum of the two values for nonempty factors. -/
theorem closedPseudocharacter_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [T2Space Y] [Nonempty X] [Nonempty Y] :
    closedPseudocharacter (X × Y) = max (closedPseudocharacter X) (closedPseudocharacter Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine le_antisymm (closedPseudocharacter_prod_le X Y) (max_le ?_ ?_)
  · exact closedPseudocharacter_le_of_injective (continuous_id.prodMk (continuous_const (y := y)))
      fun _ _ h ↦ congrArg Prod.fst h
  exact closedPseudocharacter_le_of_injective ((continuous_const (y := x)).prodMk continuous_id)
    fun _ _ h ↦ congrArg Prod.snd h

end TopologyByExample.Cardinals
