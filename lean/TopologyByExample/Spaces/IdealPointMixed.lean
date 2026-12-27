/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointProducts
public import TopologyByExample.Spaces.IdealPointMapping
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.PairLoops

/-!
# Pointwise maps into the product of the integers and the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

open CWComplexes LocalHomotopy

/-- A group with open real-line components. -/
abbrev Mixed := ℤ × ℝ

theorem mixed_not_connected : ¬ PreconnectedSpace Mixed := by
  intro h
  have : PreconnectedSpace ℤ :=
    (show Surjective (Prod.fst : Mixed → ℤ) from fun i ↦ ⟨(i, 0), rfl⟩).denseRange.preconnectedSpace
      continuous_fst
  have : Subsingleton ℤ := subsingleton_of_preconnected_totallyDisconnected
  exact zero_ne_one (Subsingleton.elim (0 : ℤ) 1)

theorem mixed_nonconstant : ¬ TotallyPathDisconnectedSpace Mixed := by
  intro h
  have hj := (PathConnectedSpace.joined (0 : ℝ) 1).map
    (f := fun t ↦ ((0 : ℤ), t)) (continuous_const.prodMk continuous_id)
  exact zero_ne_one (congrArg Prod.snd (TotallyPathDisconnectedSpace.eq_of_joined _ _ hj))

theorem real_contractible : ContractibleSpace (Cp ℝ) := by
  have : RealVectorTopologySpace ℝ := vectorTopology
  have : RealVectorTopologySpace (Cp ℝ) := family.function_vector
  exact contractible_of_vector

theorem int_pathless : TotallyPathDisconnectedSpace (Cp ℤ) := by
  have : TotallyPathDisconnectedSpace ℤ := inferInstance
  exact family.pathless

/-- Every loop has constant integer part, and the real part contracts. -/
theorem mixed_loops : SemiSimple (Cp Mixed) := by
  have := int_pathless
  have := real_contractible
  apply (SemiSimple.congr (family.targetProduct ℤ ℝ)).mpr
  exact SemiSimple.prod semiSimple_of_disconnected (semiSimple_of_weak weak_of_simple)

/-- The homotopy and homology consequences of splitting the target. -/
theorem mixed_groups : AsphericalSpace (Cp Mixed) ∧ FiniteFundamentalGroupSpace (Cp Mixed) ∧
    TorsionFreeFundamentalGroupSpace (Cp Mixed) ∧ TrivialFirstHomologySpace (Cp Mixed) := by
  have := int_pathless
  have := real_contractible
  have : Nonempty (Cp ℤ) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  let e := family.targetProduct ℤ ℝ
  exact ⟨(Homeomorph.asphericalSpace_iff e).mpr
      (prod_aspherical_iff.mpr ⟨TotallyPathDisconnectedSpace.asphericalSpace,
        contractible_aspherical⟩),
    (Homeomorph.finiteFundamentalGroupSpace_iff e).mpr
      (prod_finiteFundamentalGroup_iff.mpr
        ⟨TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace,
          simplyConnected_finiteFundamentalGroup⟩),
    (Homeomorph.torsionFreeFundamentalGroupSpace_iff e).mpr
      (prod_torsionFreeFundamentalGroup_iff.mpr
        ⟨TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace,
          simplyConnected_torsionFreeFundamentalGroup⟩),
    (Homeomorph.trivialFirstHomologySpace_iff e).mpr
      (prod_trivialFirstHomology_iff_of_contractible_right.mpr
        TotallyPathDisconnectedSpace.trivialFirstHomologySpace)⟩

end Ranked

end TopologyByExample.IdealPoint
