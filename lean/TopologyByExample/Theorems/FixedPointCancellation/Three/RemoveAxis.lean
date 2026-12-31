/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Three.Chart
import TopologyByExample.Theorems.FixedPointCancellation.Orientation.Plane
import TopologyByExample.Theorems.FixedPointCancellation.Realize
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Removing a source and a sink on a three-dimensional axis

A planar path through the quarter turn supplies the change of the
transverse germ required for cancellation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

/-- Remove the expanding and contracting ends of a forward invariant
axis in a three-dimensional chart. The postcomposition can be supported
in any prescribed neighbourhood and preserves all other fixed germs. -/
theorem remove_axis {X : Type} [MetricSpace X] {e : ℝ × ℝ × ℝ → X} {O : Set X} {f : X ≃ₜ X}
    (he : IsOpenEmbedding e) (ho : IsOpen O) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O)
    (hmove : ∀ s ∈ Icc (0 : ℝ) 1, ∃ u ∈ Icc (0 : ℝ) 1,
      f (e (s, 0)) = e (u, 0) ∧ (s ∈ Ioo (0 : ℝ) 1 → s < u))
    (h₀ : ∀ᶠ z in 𝓝 (0 : ℝ × ℝ × ℝ), f (e z) = e ((2 : ℝ) • z))
    (h₁ : ∀ᶠ z in 𝓝 ((1, 0) : ℝ × ℝ × ℝ),
      f (e z) = e ((1, 0) + (1 / 2 : ℝ) • (z - (1, 0)))) :
    Removable f O (e (0, 0)) (e (1, 0)) :=
  remove_axis_of_installs plane_half_double.symm.installs he ho ha hmove h₀ h₁

assert_standard_axioms remove_axis

end TopologyByExample.FixedPointIndex.Cancellation.Three
