/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SmallCover.CubeManifold
public import TopologyByExample.Spaces.CWConnectedSumProducts
import TopologyByExample.Theorems.AcyclicTransfers

/-!
# Products of projective planes with a small cover

The rationally acyclic small cover and its product with the real
projective plane can each be combined with the complex projective
plane while retaining the fixed-point property. Replacing the complex
projective plane by its connected sum with the product of a circle and
a three-sphere separates the two fixed-point properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

open CWComplexes CWManifolds ComplexPlane

/-- The square trace law on the complex projective plane forces a
fixed point after multiplication by any rationally acyclic compact
CW complex. -/
theorem ComplexPlane.fixed_prod (Y : Type) [TopologicalSpace Y] [CompactSpace Y]
    [CWComplexSpace Y] [RationallyAcyclicSpace Y] : FixedPointProperty (Plane × Y) := by
  have := plane_compact
  have := plane_cw
  apply (Lefschetz.compactCW_prod Plane Y).2
  intro f
  rw [plane_number]
  exact ne_of_gt (by nlinarith [sq_nonneg (2 * tr f 2 + 1)])

namespace CubeManifold

attribute [local instance] small_cw small_rational RealProjectivePlane.compactSpace
  realProjectivePlane_cwComplexSpace realProjectivePlane_rationallyAcyclic

/-- A rationally acyclic product with torsion in its fundamental group. -/
theorem real_product_rational : RationallyAcyclicSpace (RealProjectivePlane × Small) :=
  AcyclicFactor.prod_rationallyAcyclic_iff_of_rationallyAcyclic_right.mpr
    realProjectivePlane_rationallyAcyclic

/-- The fixed-point property with torsion-free fundamental group. -/
theorem plane_fixed : FixedPointProperty (Plane × Small) := fixed_prod _

/-- The fixed-point property with torsion in the fundamental group. -/
theorem plane_real_fixed : FixedPointProperty (Plane × (RealProjectivePlane × Small)) := by
  have : T2Space RealProjectivePlane := CWComplexSpace.t2
  have : CWComplexSpace (RealProjectivePlane × Small) := prod_cwComplex_of_locallyCompact_left
  have := real_product_rational
  exact fixed_prod _

open CWConnectedSum.Projective

/-- Every homeomorphism has a fixed point on the product with the connected sum. -/
theorem sum_fixed : HomeomorphismFixedPointProperty (M × Small) := product_fixed _

/-- A self-map free of fixed points on the same product. -/
theorem sum_noFixedPoint : ¬FixedPointProperty (M × Small) := product_noFixedPoint _

end CubeManifold

end TopologyByExample
