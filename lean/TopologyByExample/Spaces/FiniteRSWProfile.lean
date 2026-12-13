/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteRSWSum
public import TopologyByExample.Theorems.FiniteZeroCover

/-!
# Dimension and separation of the finite-coordinate sections and their sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRSW

/-- Each finite-coordinate section has finite covering dimension. -/
theorem finiteDimensional (N : ℕ) : FiniteDimensionalSpace (Cut N) := by
  let _ : MetricSpace (Cut N) := metrizableSpaceMetric _
  obtain ⟨ι, hf, U, hu, hz⟩ := finite_cover N
  exact PolishSpaces.finiteDimensional_of_finite_zero_cover U hu hz

/-- The section with two free coordinates has dimension greater than one. -/
theorem not_dimAtMostOne : ¬ DimAtMostOneSpace (Cut 2) :=
  fun h ↦ not_coveringDimLe 1 h.out

/-- The two-coordinate section is not a singleton. -/
theorem cut_nontrivial : Nontrivial (Cut 2) :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_dimAtMostOne PolishSpaces.dimAtMostOne_of_subsingleton

/-- The sum contains at least two distinct points. -/
theorem sum_nontrivial : Nontrivial SumSpace :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_finiteDimensional PolishSpaces.finiteDimensional_of_subsingleton

private theorem separated {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TotallySeparatedSpace Y] {f : X → Y} (hc : Continuous f) (hi : Injective f) :
    TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (hi.ne hxy)
  exact ⟨f ⁻¹' U, hU.preimage hc, hx, hy⟩

private def includeCut (N : ℕ) (x : Cut N) : RSWSpace := ⟨x.val, x.property.1⟩

private theorem continuous_includeCut (N : ℕ) : Continuous (includeCut N) :=
  continuous_subtypeVal.subtype_mk _

/-- Total separation is inherited from the Rubin–Schori–Walsh space. -/
theorem cut_totallySeparated (N : ℕ) : TotallySeparatedSpace (Cut N) := by
  have := rswSpace_totallySeparated
  exact separated (continuous_includeCut N) fun _ _ h ↦
    Subtype.ext (congrArg (fun t : RSWSpace ↦ t.val) h)

/-- A continuous injection to the product of a discrete space with the
original Rubin–Schori–Walsh space witnesses total separation. -/
theorem sum_totallySeparated : TotallySeparatedSpace SumSpace := by
  have := rswSpace_totallySeparated
  let f (x : SumSpace) : ℕ × RSWSpace := (x.1, includeCut _ x.2)
  have hc : Continuous f := continuous_sigma_iff.mpr
    fun n ↦ continuous_const.prodMk (continuous_includeCut _)
  apply separated hc
  rintro ⟨m, x⟩ ⟨n, y⟩ h
  have he : m = n := congrArg Prod.fst h
  subst n
  have he : x = y := Subtype.ext (congrArg (fun t : ℕ × RSWSpace ↦ t.2.val) h)
  rw [he]

/-- The two-coordinate section is finite-dimensional. -/
theorem cut_two_finiteDimensional : FiniteDimensionalSpace (Cut 2) := finiteDimensional 2

/-- The two-coordinate section is totally separated. -/
theorem cut_two_totallySeparated : TotallySeparatedSpace (Cut 2) := cut_totallySeparated 2

end TopologyByExample.FiniteRSW
