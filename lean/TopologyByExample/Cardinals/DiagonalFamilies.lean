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
# Diagonal estimates for families of spaces

An infinite cardinal bounding the number of factors as well as each
individual degree also bounds the corresponding product degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

universe v

/-- Intersections of at most κ many families of size at most κ. -/
theorem HasOpenIntersection.iInter {X : Type u} [TopologicalSpace X] {F : Set X → Set X}
    {ι : Type v} {s : ι → Set X} {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (hi : lift.{u} #ι ≤ lift.{v} κ) (h : ∀ i, HasOpenIntersection (s i) F κ) :
    HasOpenIntersection (⋂ i, s i) F κ := by
  choose U ho he hm using h
  have hc : #(⋃ i, U i) ≤ κ := by
    apply lift_le.{v}.mp
    refine (mk_iUnion_le_lift U).trans ((mul_le_mul' hi ?_).trans_eq
      (mul_eq_self (by simpa only [lift_aleph0] using lift_le.{v}.mpr hκ)))
    exact ciSup_le' fun i ↦ lift_le.mpr (hm i)
  refine ⟨⋃ i, U i, ?_, Subset.antisymm ?_ ?_, hc⟩
  · intro u hu
    obtain ⟨i, hi⟩ := mem_iUnion.mp hu
    exact ⟨(ho i _ hi).1, (iInter_subset s i).trans (ho i _ hi).2⟩
  · intro x hx
    refine mem_iInter.mpr fun i ↦ (he i).subset (mem_iInter₂.mpr fun u hu ↦ ?_)
    exact mem_iInter₂.mp hx _ (mem_iUnion.mpr ⟨i, hu⟩)
  intro x hx
  refine mem_iInter₂.mpr fun u hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp hu
  exact mem_iInter₂.mp ((he i).symm.subset (mem_iInter.mp hx i)) u hi

variable {ι : Type v} {A : ι → Type (max u v)} {κ : Cardinal.{max u v}}

private theorem diagonal_pi :
    diagonal (∀ i, A i) =
      ⋂ i, Prod.map (Function.eval i) (Function.eval i) ⁻¹' diagonal (A i) := by
  ext p
  exact ⟨fun hh ↦ mem_iInter.mpr (congrFun hh), fun hh ↦ funext (mem_iInter.mp hh)⟩

private theorem singleton_pi (x : ∀ i, A i) :
    {x} = ⋂ i, Function.eval i ⁻¹' {x i} := by
  ext p
  exact ⟨fun hh ↦ mem_iInter.mpr (congrFun hh), fun hh ↦ funext (mem_iInter.mp hh)⟩

variable [∀ i, TopologicalSpace (A i)]

/-- Coordinate families suffice for ordinary diagonal degree. -/
theorem diagonalDegree_pi_le [∀ i, T1Space (A i)] (hκ : ℵ₀ ≤ κ)
    (hi : lift.{max u v} #ι ≤ κ) (h : ∀ i, diagonalDegree (A i) ≤ κ) :
    diagonalDegree (∀ i, A i) ≤ κ := by
  rw [diagonalDegree_le_iff hκ, diagonal_pi]
  refine HasOpenIntersection.iInter hκ (by rwa [lift_id'.{v, u}]) fun i ↦ ?_
  exact ((diagonalDegree_le_iff hκ).mp (h i)).preimage_id
    ((continuous_apply i).prodMap (continuous_apply i))

/-- Coordinate families suffice for regular diagonal degree. -/
theorem regularDiagonalDegree_pi_le [∀ i, T25Space (A i)] (hκ : ℵ₀ ≤ κ)
    (hi : lift.{max u v} #ι ≤ κ) (h : ∀ i, regularDiagonalDegree (A i) ≤ κ) :
    regularDiagonalDegree (∀ i, A i) ≤ κ := by
  rw [regularDiagonalDegree_le_iff hκ, diagonal_pi]
  refine HasOpenIntersection.iInter hκ (by rwa [lift_id'.{v, u}]) fun i ↦ ?_
  exact ((regularDiagonalDegree_le_iff hκ).mp (h i)).preimage_closure
    ((continuous_apply i).prodMap (continuous_apply i))


/-- Intersect the coordinate conditions on each point. -/
theorem closedPseudocharacter_pi_le [∀ i, T2Space (A i)] (hκ : ℵ₀ ≤ κ)
    (hi : lift.{max u v} #ι ≤ κ) (h : ∀ i, closedPseudocharacter (A i) ≤ κ) :
    closedPseudocharacter (∀ i, A i) ≤ κ := by
  refine (closedPseudocharacter_le_iff_intersection hκ).mpr fun x ↦ ?_
  rw [singleton_pi x]
  refine HasOpenIntersection.iInter hκ (by rwa [lift_id'.{v, u}]) fun i ↦ ?_
  exact ((closedPseudocharacter_le_iff_intersection hκ).mp (h i) (x i)).preimage_closure
    (continuous_apply i)

/-- The ordinary pseudocharacter admits the same estimate. -/
theorem pseudocharacter_pi_le [∀ i, T1Space (A i)] (hκ : ℵ₀ ≤ κ)
    (hi : lift.{max u v} #ι ≤ κ) (h : ∀ i, pseudocharacter (A i) ≤ κ) :
    pseudocharacter (∀ i, A i) ≤ κ := by
  refine (pseudocharacter_le_iff_intersection hκ).mpr fun x ↦ ?_
  rw [singleton_pi x]
  refine HasOpenIntersection.iInter hκ (by rwa [lift_id'.{v, u}]) fun i ↦ ?_
  exact ((pseudocharacter_le_iff_intersection hκ).mp (h i) (x i)).preimage_id
    (continuous_apply i)

end TopologyByExample.Cardinals
