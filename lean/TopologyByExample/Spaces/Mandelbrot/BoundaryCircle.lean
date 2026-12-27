/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MandelbrotBoundary
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticBulbs
public import TopologyByExample.Theorems.ThinPlaneSets
public import TopologyByExample.Theorems.DendriteRecognition
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# A circle retract of the Mandelbrot boundary

The component containing −1 has a round boundary of radius 1/4.
Its boundary is a retract of the whole Mandelbrot boundary. A single
such circle gives several obstructions independently of the proof of
local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function Topology

namespace TopologyByExample.MandelbrotBoundary

/-- The boundary has covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace MandelbrotBoundary :=
  dimAtMostOneSpace_frontier isCompact_mandelbrotSet

attribute [local instance] dimAtMostOneSpace

/-- The circle parametrised by the multiplier of the two-cycle. -/
noncomputable def periodTwoCircle : C(Circle, MandelbrotBoundary) where
  toFun z := ⟨periodTwoMap z, sphere_neg_one_subset_frontier_mandelbrotSet (by
    rw [mem_sphere, dist_eq_norm, periodTwoMap, add_sub_cancel_left, norm_div, Circle.norm_coe]
    norm_num)⟩
  continuous_toFun := by unfold periodTwoMap; fun_prop

/-- The multiplier parametrisation is an embedding. -/
theorem isClosedEmbedding_periodTwoCircle : IsClosedEmbedding periodTwoCircle := by
  apply periodTwoCircle.continuous.isClosedEmbedding
  intro z w h
  have he : (-1 : ℂ) + (z : ℂ) / 4 = -1 + (w : ℂ) / 4 := congrArg Subtype.val h
  exact Subtype.ext ((div_left_inj₀ (by norm_num : (4 : ℂ) ≠ 0)).mp (add_left_cancel he))

/-- A circle-valued map on the boundary recovers the multiplier on the two-cycle circle. -/
theorem exists_periodTwo_retraction :
    ∃ r : C(MandelbrotBoundary, Circle), ∀ z, r (periodTwoCircle z) = z :=
  PolishSpaces.circle_extension isClosedEmbedding_periodTwoCircle (ContinuousMap.id Circle)

/-- The boundary contains a simple closed curve. -/
theorem not_noSimpleClosedCurve : ¬NoSimpleClosedCurve MandelbrotBoundary :=
  fun h ↦ h periodTwoCircle isClosedEmbedding_periodTwoCircle.injective

/-- The boundary admits a fixed-point-free continuous self-map. -/
theorem not_fixedPointProperty : ¬FixedPointProperty MandelbrotBoundary :=
  fun _ ↦ not_noSimpleClosedCurve PolishSpaces.no_circle_of_fpp

/-- Its first homology is nonzero over every nonzero commutative coefficient ring. -/
theorem nontrivial_firstHomology (R : Type) [CommRing R] [Nontrivial R] :
    Nontrivial (SingularHomology R MandelbrotBoundary 1) :=
  not_subsingleton_iff_nontrivial.mp fun h ↦ not_noSimpleClosedCurve
    (PolishSpaces.no_circle_of_vanishing R h)

/-- At least one fundamental group of the boundary is infinite. -/
theorem not_finiteFundamentalGroupSpace : ¬FiniteFundamentalGroupSpace MandelbrotBoundary :=
  fun _ ↦ not_noSimpleClosedCurve PolishSpaces.no_circle_of_finite_pi

/-- The boundary is not simply connected. -/
theorem not_simplyConnectedSpace : ¬SimplyConnectedSpace MandelbrotBoundary :=
  fun _ ↦ not_finiteFundamentalGroupSpace CWComplexes.simplyConnected_finiteFundamentalGroup

/-- The boundary is not contractible. -/
theorem not_contractibleSpace : ¬ContractibleSpace MandelbrotBoundary :=
  fun _ ↦ not_simplyConnectedSpace inferInstance

end TopologyByExample.MandelbrotBoundary
