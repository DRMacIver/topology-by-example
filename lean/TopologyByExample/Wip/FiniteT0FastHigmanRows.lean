/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastHigmanSphere
public import TopologyByExample.Wip.FiniteT0FastTwins
public import TopologyByExample.Slices.FiniteT0.UpperBoundHomotopy
public import TopologyByExample.Slices.FiniteT0.DimensionRules
public import TopologyByExample.Slices.FiniteT0.VanKampenCover

/-!
# Disconnected witnesses from a homology sphere

Doubling fixes both fixed-point coordinates independently of the component.
Adding twin maxima then makes the space semiregular with a nonabelian
automorphism group, since the two copies can be exchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.HigmanAspherical

open FastSum UpperBound

private theorem assemble (r : Slices.Row 32) (hr : r ∈ realisedRows)
    (h0 : r 0 = false) (h8 : r 8 = false) (h11 : r 11 = false)
    (h12 : r 12 = false) (h21 : r 21 = false) (h23 : r 23 = true)
    (h24 : r 24 = false) (h25 : r 25 = false) (h26 : r 26 = true)
    (h29 : r 29 = true) (h30 : r 30 = true) (h31 : r 31 = true) :
    wordRow32 3833594880 ∈ realisedRows := by
  have hd := Twins.twin_mem (double_mem hr h0) h8 h11
  have eq : Twins.twinRow (doubleRow r) = wordRow32 3833594880 := by
    funext i
    fin_cases i <;> first | rfl | assumption
  exact eq ▸ hd

theorem double_twins : wordRow32 3833594880 ∈ realisedRows := by
  classical
  have := cross_connected
  have ab : ¬ AbelianFundamentalGroupSpace cross :=
    fun h ↦ Bool.false_ne_true (cross_values.abelianFundamentalGroup.mp h)
  have := cross_values.trivialFirstHomology.mpr rfl
  have dim : ¬ DimAtMostOneSpace cross := fun _ ↦
    ab (dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup
      doubleOverlapCoverFreeFundamentalGroup)
  have hs : ¬ AdmitsHSpaceStructure cross := fun _ ↦
    ab CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup
  have hn : ¬ NormalSpace cross := fun _ ↦
    not_eulerCharacteristicZeroSpace_of_normalSpace cross_euler
  have he : ¬ ExtremallyDisconnected cross := fun _ ↦
    not_eulerCharacteristicZeroSpace_of_extremallyDisconnected cross_euler
  have hd : ¬ DiscreteTopology cross := fun _ ↦ hn inferInstance
  let r : Slices.Row 32 := fun i ↦ decide ((coordinate i).holds cross)
  have h (i : Fin 32) : (coordinate i).holds cross ↔ r i = true := decide_eq_true_iff.symm
  have no (i : Fin 32) (hp : ¬ (coordinate i).holds cross) : r i = false :=
    Bool.eq_false_iff.mpr (hp ∘ (h i).mpr)
  exact assemble r ⟨cross, inferInstance, inferInstance, inferInstance, h⟩
    (no 0 hd) (no 8 hn) (no 11 he) (no 12 dim) (no 21 hs)
    ((h 23).mp cross_aspherical) (no 24 ab)
    (no 25 fun x ↦ Bool.false_ne_true (cross_values.finiteFundamentalGroup.mp x))
    ((h 26).mp (cross_values.torsionFreeFundamentalGroup.mpr rfl))
    ((h 29).mp (cross_values.torsionFreeHomology.mpr rfl))
    ((h 30).mp (cross_values.trivialFirstHomology.mpr rfl)) ((h 31).mp cross_euler)

assert_standard_axioms double_twins

end TopologyByExample.FinitePoset.HigmanAspherical
