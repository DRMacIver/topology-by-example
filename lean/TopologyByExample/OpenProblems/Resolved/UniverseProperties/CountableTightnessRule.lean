/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.CountableTightness.Families

/-!
# Separated families imply the universe property `K`

If nonempty compact regular families of subsets of `ω₁` are left-separated or have points of
countable character, and uncovered families are left-separated, then every hereditarily separable
compact Hausdorff space is perfectly normal. This is the property `K` of `UniverseProperty`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

/-- The two statements about families of sets of countable ordinals imply `K`. -/
theorem K_of_families (h : CompactFamiliesPointed) (h' : UncoveredFamiliesSeparated) : K :=
  fun _ _ _ _ _ ↦ perfectlyNormalSpace_of_families h h'

/-- The internal forms of the two statements in the universe of all sets imply `K`. -/
theorem K_of_familiesIn (h : Forcing.CompactFamiliesPointedIn (Set.univ : Set ZFSet.{0}))
    (h' : Forcing.UncoveredFamiliesSeparatedIn (Set.univ : Set ZFSet.{0})) : K :=
  K_of_families (Forcing.CompactFamiliesPointedIn.univ_iff.mp h)
    (Forcing.UncoveredFamiliesSeparatedIn.univ_iff.mp h')

end TopologyByExample.UniverseProperty
