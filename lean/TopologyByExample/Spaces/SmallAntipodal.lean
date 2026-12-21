/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalRegular
public import TopologyByExample.Theorems.SmallDimension
public import TopologyByExample.Theorems.SmallRest

/-!
# A compact aspherical space of covering dimension at most two with torsion in π₁

The antipodal sequence quotient embeds as an open path component. The
ultrafilters in the remainder are tested only on countable closed discrete
sets, so a cover member at the tip leaves a low-dimensional complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.SmallAntipodal

/-- The extension of the antipodal quotient using closed discrete sets. -/
abbrev Space := SmallEnvelope AntipodalSequences.Space

attribute [local instance] AntipodalSequences.hausdorff AntipodalSequences.second_countable
  AntipodalSequences.regular AntipodalSequences.aspherical

/-- The tip belongs to the space. -/
theorem nonempty : Nonempty Space := ⟨.tip⟩

/-- Every ultrafilter on the original space has a limit in the extension. -/
theorem compact : CompactSpace Space := SmallEnvelope.compact

/-- Two disjoint families suffice to cover what a neighbourhood of the tip misses. -/
theorem dim_two : CoveringDimLe Space 2 := SmallEnvelope.dim_two

/-- Every finite open cover has a shrinking of multiplicity at most three. -/
theorem dimension : FiniteDimensionalSpace Space := SmallEnvelope.dimension

/-- Each path component has trivial higher homotopy groups. -/
theorem aspherical : AsphericalSpace Space := SmallEnvelope.aspherical

/-- An element of order two persists in the original component. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ AntipodalSequences.not_torsionFreeFundamentalGroup SmallEnvelope.torsionFree

end TopologyByExample.SmallAntipodal
