/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_orbits_fixed_or_not: orbits of the Hausdorff group on the sphere

This file states the two observations, made in the proof of Hausdorff's paradox, about the orbits of the group
`H` on the unit sphere `S₂`. The first is that a point of `S₂` equivalent to a fixed point is itself fixed, so
that every orbit of a non-fixed point lies in `S₂ \ F`. The second is the consequence stated after the proof: each
orbit is uniform, all of its points fixed or all of them not fixed. Both are stated for the
glossary's orbit relation `SubgroupOrbitRel hausdorffGroup` restricted to `S₂`, and fixed points are
`hausdorffFixed`. No degenerate-case hypothesis is added.

The second observation is stated as a separate theorem, because the book draws it from the first as a
conclusion of the same argument. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 7.S.hausdorff_orbits_fixed_or_not. Every point of the sphere that is equivalent under `H` to a
point of `S₂ \ F` lies in `S₂ \ F`: the orbit of a non-fixed point of the sphere contains no fixed point. -/
theorem hausdorffOrbit_subset_nonfixed (x y : R3)
    (hx : x ∈ Metric.sphere (0 : R3) 1 \ hausdorffFixed) (hy : y ∈ Metric.sphere (0 : R3) 1)
    (hxy : SubgroupOrbitRel hausdorffGroup x y) :
    y ∈ Metric.sphere (0 : R3) 1 \ hausdorffFixed := by
  sorry

/-- Halbeisen 7.S.hausdorff_orbits_fixed_or_not. Two points of the sphere that are equivalent under `H` are
either both fixed points or both non-fixed points, so each orbit of `H` on `S₂` is entirely fixed or entirely
non-fixed. -/
theorem hausdorffOrbit_fixed_iff (x y : R3)
    (hx : x ∈ Metric.sphere (0 : R3) 1) (hy : y ∈ Metric.sphere (0 : R3) 1)
    (hxy : SubgroupOrbitRel hausdorffGroup x y) :
    x ∈ hausdorffFixed ↔ y ∈ hausdorffFixed := by
  sorry

end Halbeisen
