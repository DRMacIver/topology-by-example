/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Blocks
public import TopologyByExample.Spaces.TrianglePair.Cover
public import TopologyByExample.Theorems.TriangleGroups.Dual.Euler
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The integral homology and Euler characteristic of the reflected base

Use the free resolution by chamber pairs with the reversible
second label map. Perfectness ensures torsion freeness, while
the top orientation gives a second positive term in the Euler sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open Signature CWComplexes Module

theorem base_path : PathConnectedSpace Base := by
  have := PairedPlanes.contractible
  exact base_cover.surjective.pathConnectedSpace base_cover.continuous

theorem base_aspherical : AsphericalSpace Base :=
  LabelCover.aspherical_of_cover base_cover PairedPlanes.contractible

theorem base_homology : Dual.Homology Base := by
  have := base_path
  have := base_aspherical
  have := first.infinite
  have := second.infinite
  obtain ⟨x⟩ := base_path.nonempty
  obtain ⟨e⟩ := LabelCover.group_of_cover base_cover PairedPlanes.contractible x
  exact Dual.homology (t := first) (u := second) x e Letters.first_realizes.exact_order
    realizes.exact_order fstWord sndWord fst_even snd_even no_vertex blocks

theorem base_euler : HasEuler Base (2 + (finrank ℚ (SingularHomology ℚ Base 2) : ℤ)) := by
  have := base_path
  obtain ⟨hc, hw⟩ := base_finite
  exact base_homology.euler

assert_standard_axioms base_homology
assert_standard_axioms base_euler

end TopologyByExample.TriangleGroups.Reflected
