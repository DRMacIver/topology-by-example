/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.Connected
public import TopologyByExample.Theorems.PlaneTopology.ExteriorCuts
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity

/-!
# The boundary values of the parameter coordinate

The exterior chart is the inverse of the Böttcher coordinate at the
critical value. Its radial limit parametrises the whole boundary, and
the number of directions with a given limit measures separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Metric Topology

namespace TopologyByExample

/-- The exterior map in the parameter plane is an exterior chart. -/
theorem isExteriorChart_mandelbrotExteriorMap :
    IsExteriorChart mandelbrotExteriorMap mandelbrotSet :=
  ⟨differentiableOn_mandelbrotExteriorMap, bijOn_mandelbrotExteriorMap,
    tendsto_mandelbrotExteriorMap⟩

/-- Parameter rays are labelled by directions on the unit circle. -/
noncomputable def parameterRays (p : ℂ) : Set ℂ := landingDirections mandelbrotExteriorMap p

attribute [local instance] locallyConnectedSpace_mandelbrotSet

/-- The inverse uniformisation converges uniformly in angle and its
radial limit is a continuous surjection onto the boundary. -/
theorem uniform_landing_mandelbrotExteriorMap :
    TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ mandelbrotExteriorMap (r • z))
        (rayLimit mandelbrotExteriorMap) (𝓝[>] 1) (sphere 0 1) ∧
      ContinuousOn (rayLimit mandelbrotExteriorMap) (sphere 0 1) ∧
      rayLimit mandelbrotExteriorMap '' sphere 0 1 = frontier mandelbrotSet :=
  isExteriorChart_mandelbrotExteriorMap.boundary isCompact_mandelbrotSet

/-- The landing map is a quotient map from a circle onto the Mandelbrot boundary. -/
theorem MandelbrotBoundary.exists_quotient :
    ∃ f : sphere (0 : ℂ) 1 → MandelbrotBoundary, IsQuotientMap f ∧
      ∀ z, (f z : ℂ) = rayLimit mandelbrotExteriorMap z :=
  isExteriorChart_mandelbrotExteriorMap.exists_quotient isCompact_mandelbrotSet

/-- A parameter is on the boundary if and only if it is accessible by a ray. -/
theorem nonempty_parameterRays_iff {p : ℂ} :
    (parameterRays p).Nonempty ↔ p ∈ frontier mandelbrotSet :=
  isExteriorChart_mandelbrotExteriorMap.nonempty_iff isCompact_mandelbrotSet

/-- Each additional access corresponds to an additional component
after deletion, counting infinite sets by infinity. -/
theorem encard_parameterRays {p : ℂ} (hp : p ∈ frontier mandelbrotSet) :
    (parameterRays p).encard =
      (connectedComponentIn (mandelbrotSet \ {p}) '' (mandelbrotSet \ {p})).encard :=
  isExteriorChart_mandelbrotExteriorMap.encard_landingDirections isCompact_mandelbrotSet hp

/-- At most countably many parameters are reached by more than two rays. -/
theorem countable_triple_parameterRays :
    {p | 2 < (parameterRays p).encard}.Countable :=
  isExteriorChart_mandelbrotExteriorMap.countable_triple isCompact_mandelbrotSet

/-- A boundary point is a non-cut point precisely when one ray lands there. -/
theorem isPreconnected_mandelbrotSet_sdiff_iff {p : ℂ} (hp : p ∈ frontier mandelbrotSet) :
    IsPreconnected (mandelbrotSet \ {p}) ↔ (parameterRays p).Subsingleton :=
  isExteriorChart_mandelbrotExteriorMap.isPreconnected_sdiff_singleton_iff
    isCompact_mandelbrotSet hp

end TopologyByExample
