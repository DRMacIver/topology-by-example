/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.GlobalCocountable
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CoarseningLift
import TopologyByExample.Theorems.CountableDeletionTransfer
import TopologyByExample.Theorems.SparseTwin031

/-!
# Cocountable opens of the circle and a product of spheres

The cocountable opens of the circle retain Euler characteristic zero.
Taking the product with the three-sphere before coarsening also retains an
infinite fundamental group and nontrivial higher homotopy, while yielding
a strongly locally homogeneous hyperconnected space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CocountableOpens

open CWComplexes CWManifolds
local instance : Nontrivial Circle := ⟨⟨1, -1, Circle.one_ne_neg_one⟩⟩

private theorem large_circle : ¬Countable Circle := by
  obtain ⟨a, b, h⟩ := exists_pair_ne Circle
  exact fun hc ↦ CountableDeletionTransfer.notCountableOfPreconnected h isOpen_univ
    univ_nonempty (countable_univ_iff.mpr hc)

/-- The global coarsening of the circle is hyperconnected. -/
theorem circle_hyperconnected : PreirreducibleSpace (CocountableOpens Circle) :=
  hyperconnected large_circle

/-- Its two nonzero rational Betti numbers are unchanged. -/
theorem circle_euler : EulerCharacteristicZeroSpace (CocountableOpens Circle) := by
  have := kcSpace_of_t2Space (X := Circle)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := Circle)
  exact seqEquiv.euler_iff.mp circle_eulerCharacteristicZero

section Product

local notation "M" => Circle × ThreeSphere

/-- Keeping only the cocountable open sets of the product gives a strongly
locally homogeneous topology. -/
theorem circleThreeSphere_stronglyLocallyHomogeneous :
    StronglyLocallyHomogeneousSpace (CocountableOpens M) := by
  have := circle_cwComplexSpace
  have := threeSphere_cwComplexSpace
  have : CWComplexSpace M := prod_cwComplex_of_locallyCompact_left
  have := cw_compact_finiteDimensional (X := M)
  have := topologicalGroup_homogeneous M
  have := cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous (X := M)
  have := threeSphere_nontrivial
  have := threeSphere_preconnectedSpace
  exact stronglyLocallyHomogeneous fun _ _ h ↦ isPreconnected_of_countable_compl_prod h

/-- Every continuous real function on the coarsening is constant. -/
theorem circleThreeSphere_stronglyZeroDimensional :
    StronglyZeroDimensionalSpace (CocountableOpens M) := by
  refine stronglyZeroDimensional fun h ↦ large_circle ?_
  exact Function.Injective.countable (f := fun z : Circle ↦ (z, (1 : ThreeSphere)))
    fun _ _ e ↦ congrArg Prod.fst e

/-- The three-sphere factor contributes nontrivial higher homotopy. -/
theorem circleThreeSphere_not_aspherical : ¬AsphericalSpace (CocountableOpens M) := by
  have := kcSpace_of_t2Space (X := M)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := M)
  exact fun h ↦ threeSphere_not_aspherical
    (prod_aspherical_iff.mp (seqEquiv.aspherical_iff.mpr h)).2

/-- The circle factor contributes an infinite fundamental group. -/
theorem circleThreeSphere_not_finiteFundamental :
    ¬FiniteFundamentalGroupSpace (CocountableOpens M) := by
  have := kcSpace_of_t2Space (X := M)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := M)
  exact fun h ↦ circle_not_finiteFundamentalGroup
    (prod_finiteFundamentalGroup_iff.mp (seqEquiv.finiteFundamental_iff.mpr h)).1

end Product

end TopologyByExample.CocountableOpens
