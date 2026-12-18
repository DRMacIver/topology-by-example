/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionConeLocal
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.OrdinalExamples
import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import all TopologyByExample.Theorems.TinyBundle039
import all TopologyByExample.Theorems.TinyBundle044

/-!
# Dimension bounds for an ordinal cone

Pull the finite open cover back to the cylinder. Push an order-bounded
shrinking forward by taking the points whose whole fibres lie in the
corresponding member. Only the apex can be missed, and restoring one
original member covers it at a cost of one extra overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.OrdinalCone

open UniformCone PolishSpaces

/-- Under a closed continuous surjection with at most one nonsingleton fibre
the dimension increases by at most one. -/
theorem coveringDimLe_collapse {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {q : X → Y} (hq : Continuous q) (hc : IsClosedMap q) (hs : Function.Surjective q)
    (p : Y) (hinj : ∀ x y, q x = q y → q x ≠ p → x = y)
    {n : ℕ} (h : CoveringDimLe X n) : CoveringDimLe Y (n + 1) := by
  intro m U ho hu
  obtain ⟨j, hj⟩ := mem_iUnion.mp (show p ∈ ⋃ i, U i by rw [hu]; trivial)
  obtain ⟨V, hv, hsub, hcov, hord⟩ := h m (fun i ↦ q ⁻¹' U i)
    (fun i ↦ (ho i).preimage hq) (by rw [← preimage_iUnion, hu, preimage_univ])
  let W (i : Fin m) := if i = j then U i else (q '' (V i)ᶜ)ᶜ
  have lift (i : Fin m) (hi : i ≠ j) {x : X} (hx : q x ∈ W i) : x ∈ V i := by
    rw [show W i = _ from ite_eq_right hi] at hx
    exact by_contra fun h' ↦ hx ⟨x, h', rfl⟩
  refine ⟨W, fun i ↦ ?_, ?_, eq_univ_of_forall (fun y ↦ ?_), fun y ↦ ?_⟩
  · unfold W
    split
    · exact ho i
    exact (hc _ (hv i).isClosed_compl).isOpen_compl
  · intro i y hy
    by_cases hi : i = j
    · simpa only [W, hi, ↓reduceIte] using hy
    obtain ⟨x, rfl⟩ := hs y
    exact hsub i (lift i hi hy)
  · by_cases hy : y = p
    · exact mem_iUnion.mpr ⟨j, by simpa only [W, hy, ↓reduceIte] using hj⟩
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V i by rw [hcov]; trivial)
    refine mem_iUnion.mpr ⟨i, ?_⟩
    unfold W
    split
    · exact hsub i hi
    rintro ⟨z, hz, hzx⟩
    exact hz (hinj x z hzx.symm hy ▸ hi)
  obtain ⟨x, rfl⟩ := hs y
  have ht : {i | q x ∈ W i} ⊆ insert j {i | x ∈ V i} := by
    intro i hi
    exact or_iff_not_imp_left.mpr fun hn ↦ lift i hn hi
  exact (ncard_le_ncard ht (toFinite _)).trans
    ((ncard_insert_le _ _).trans (Nat.add_le_add_right (hord x) 1))

/-- The compact ordinal cone has covering dimension at most two. -/
theorem dimension : CoveringDimLe Cone 2 := by
  have := OmegaOnePlusOne.ordinalTopology
  have hc : CoveringDimLe (Base × I) 1 :=
    prod_coveringDimLe_of_compact_zeroDimensional_compact unitInterval_dimAtMostOne.out
  refine coveringDimLe_collapse continuous_collapse continuous_collapse.isClosedMap
    surjective_collapse apex ?_ hc
  rintro ⟨x, t⟩ ⟨y, u⟩ he hn
  have htu : t = u := Subtype.ext (by
    have hh := congrArg height he
    simpa only [collapse, height_radial] using hh)
  subst u
  have ht : 0 < t.val := by
    by_contra! h
    have h0 : t = 0 := Subtype.ext (le_antisymm h t.property.1)
    exact hn (by rw [h0]; exact radial_zero _)
  simp only [collapse, radial, dite_eq_left ht, of_injective.eq_iff, Prod.mk.injEq, and_true] at he
  rw [he]

theorem countable_dimension : CountableDimensionalSpace Cone := by
  have := OmegaOnePlusOne.ordinalTopology
  have : CountableDimensionalSpace Base := zeroDimensional_countableDimensional
  exact OpenProblems.Solutions.Sweep30F1Toolkit.uniformCone_countableDimensional

end TopologyByExample.IndependentProjection.OrdinalCone
