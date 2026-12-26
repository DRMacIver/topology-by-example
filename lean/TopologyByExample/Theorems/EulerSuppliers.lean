/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EulerCorrection
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.ProjectionNegative
import TopologyByExample.Theorems.SphereProductHomology

/-!
# Positive Euler corrections without isolated points

An interval supplies one unit of Euler characteristic. Where an H-space
structure is also forbidden, use a two-sphere together with a figure-eight.
In both cases a figure-eight supplies the negative unit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.IndependentProjection

open CWComplexes

/-- The interval contributes one unit without introducing an isolated point. -/
public theorem hasEuler_interval : HasEuler unitInterval 1 := by
  have : ContractibleSpace unitInterval := (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  have := contractible_rationallyAcyclic (X := unitInterval)
  exact hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic

/-- The sphere and the figure-eight together contribute one unit. -/
public theorem hasEuler_sphere_figureEight : HasEuler (EuclSphere 2 ⊕ FigureEight) 1 := by
  have hp := SphereProductHomology.hasEuler (hasEuler_iff_over_rat.mp hasEuler_unit)
    (Homeomorph.refl (EuclSphere 2))
  have hs := HasEulerOver.of_homeomorph (Homeomorph.uniqueProd Unit (EuclSphere 2)).symm hp
  have he := (hasEuler_iff_over_rat.mpr hs).sum hasEuler_figureEight
  norm_num at he
  exact he

end TopologyByExample.IndependentProjection
