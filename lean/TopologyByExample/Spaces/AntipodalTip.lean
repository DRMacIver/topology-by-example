/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalRegular
public import TopologyByExample.Spaces.AntipodalMotion
public import TopologyByExample.Theorems.CountableTipDimension
public import TopologyByExample.Theorems.CountableTipPaths
public import TopologyByExample.Theorems.CountableTipOrbits

/-!
# An aspherical space of dimension at most one with torsion in its fundamental group

Adjoin a point with cocountable neighbourhoods to the antipodal quotient of
the punctured sequence space. This reduces the covering dimension without
creating paths to the new point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.AntipodalTip

/-- The antipodal quotient with a cocountable point. -/
abbrev Space := CountableTip.Space AntipodalSequences.Space

attribute [local instance] AntipodalSequences.hausdorff AntipodalSequences.second_countable
  AntipodalSequences.regular AntipodalSequences.aspherical AntipodalSequences.homogeneous

/-- Singletons are closed in the extension. -/
theorem t1 : T1Space Space := inferInstance

/-- Keeping a cover member containing the new point leaves only countably many points. -/
theorem lindelof : LindelofSpace Space := inferInstance

/-- The projection of the punctured sequence space is normal, so the dimension bound applies. -/
theorem dimension : DimAtMostOneSpace Space := CountableTip.dimension

/-- Both path components have trivial higher homotopy groups. -/
theorem aspherical : AsphericalSpace Space := CountableTip.aspherical

/-- The original component retains its element of order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ AntipodalSequences.not_torsionFreeFundamentalGroup CountableTip.torsionFree

/-- The homeomorphisms fixing the new point act transitively on the old points. -/
theorem orbits : FinitelyManyOrbitsSpace Space := CountableTip.finitelyManyOrbits

end TopologyByExample.AntipodalTip
