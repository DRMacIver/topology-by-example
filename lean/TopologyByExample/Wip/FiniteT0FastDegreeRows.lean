/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastDegreeHomology
public import TopologyByExample.Wip.FiniteT0FastFixedRows
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionFinite
import TopologyByExample.Slices.FiniteT0.DimensionRules
import TopologyByExample.Slices.FiniteT0.VanKampenCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point rows with higher torsion and perfect fundamental group

The rationally acyclic torus attachment has the fixed-point property.
Its nonzero integral torsion precludes simple connectivity, since a
simply connected aspherical finite space is acyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.DoubleCylinder.Degree

open FiniteT0 UpperBound CWComplexes FixedWedge

private def data : HomotopyValues :=
  ⟨false, true, false, false, true, false, true, false, true⟩

theorem witness : wordRow32 1419257024 ∈ realisedRows := by
  obtain ⟨hq, h1, nt⟩ := homology
  have := model_connected
  have := t0Space_of_isUpperSet (α := Model)
  have := model_aspherical
  have nh : ¬ AcyclicSpace Model := fun _ ↦ nt acyclic_torsionFreeHomology
  have ns : ¬ SimplyConnectedSpace Model :=
    fun _ ↦ nh (TopologyByExample.acyclic_of_simplyConnected_aspherical model_aspherical)
  have nf : ¬ FiniteFundamentalGroupSpace Model :=
    fun _ ↦ ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  have na : ¬ AbelianFundamentalGroupSpace Model :=
    fun _ ↦ nf finiteFundamentalGroup_of_rationallyAcyclic_of_abelian
  have hd : ¬ DimAtMostOneSpace Model := fun _ ↦
    ns (dimAtMostOneSpace_rationallyAcyclic_simplyConnected doubleOverlapCoverFreeFundamentalGroup)
  have h : data.Agrees Model :=
    ⟨iff_of_false ns Bool.false_ne_true, iff_of_true model_aspherical rfl,
      iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
      iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
      iff_of_false nh Bool.false_ne_true, iff_of_true hq rfl,
      iff_of_false nt Bool.false_ne_true, iff_of_true h1 rfl⟩
  have eq : profile data false true true true = wordRow32 1419257024 := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact fixed_mem hd (fixedPointProperty_of_rationallyAcyclicSpace _) h rfl
    (iff_of_false rationallyAcyclic_not_eulerCharacteristicZero Bool.false_ne_true)

assert_standard_axioms witness

end TopologyByExample.FinitePoset.DoubleCylinder.Degree
