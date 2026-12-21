/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Example
public import TopologyByExample.Spaces.PointStar
import TopologyByExample.Theorems.CWCompact1D

/-!
# Euler characteristic and the pinched earring over Higman's complex

Adjoining a figure-eight cancels the Euler characteristic. The fundamental
group of the original component remains nonabelian.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EarringTorus.Example

open CWComplexes

attribute [local instance] HigmanAsphericalRealization.cw HigmanAsphericalRealization.compact
  HigmanAsphericalRealization.pathConnected
local instance : T2Space HigmanAsphericalRealization.Space := HigmanAsphericalRealization.cw.t2

/-- The deformation preserves the nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Example :=
  fun h ↦ HigmanAsphericalRealization.nonabelian
    ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv (equiv higmanLoop)).mp h)

/-- The two summands have Euler characteristics one and minus one. -/
theorem euler_sum : EulerCharacteristicZeroSpace (Example ⊕ FigureEight) := by
  have := acyclic_rationallyAcyclic (h := acyclic)
  exact PointStar.figureEight_sum

end TopologyByExample.EarringTorus.Example
