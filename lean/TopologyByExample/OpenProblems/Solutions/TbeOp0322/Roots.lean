/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Two root subgroups of a covering group

We isolate the relations needed to detect an unbounded cyclic subgroup invisible in all
continuous linear representations. The intended example is the simply connected cover of
`SL₂(ℝ)` with the lifts of the two elementary unipotent subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

/-- The standard Weyl element associated to the two root subgroups at a real parameter. -/
noncomputable def weyl {G : Type*} [Group G] (x y : ℝ → G) (t : ℝ) := x t * y (-(t⁻¹)) * x t

/-- The positive-parameter Weyl relation together with a non-precompact fourth power. -/
structure RootPair (G : Type*) [Group G] [TopologicalSpace G] where
  /-- First root subgroup. -/
  x : ℝ → G
  /-- Opposite root subgroup. -/
  y : ℝ → G
  /-- Continuity on the first root subgroup. -/
  continuous_x : Continuous x
  /-- Continuity on the second root subgroup. -/
  continuous_y : Continuous y
  /-- The additive law for the first root subgroup. -/
  x_add : ∀ s t, x (s + t) = x s * x t
  /-- The additive law for the second root subgroup. -/
  y_add : ∀ s t, y (s + t) = y s * y t
  /-- Squaring a positive parameter in the lifted diagonal subgroup. -/
  weyl_mul : ∀ t : ℝ, 0 < t →
    weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2)
  /-- The fourth power of the Weyl element generates a subgroup without compact closure. -/
  unbounded : ¬ IsCompact (closure (Subgroup.zpowers (weyl x y 1 ^ 4) : Set G))

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
