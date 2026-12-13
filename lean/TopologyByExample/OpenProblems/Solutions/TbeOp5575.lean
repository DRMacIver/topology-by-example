/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC

/-!
# TBE-OP-5575: the connected Eberlein comb is path connected

The connected Eberlein comb consists of a base `[0, 1] × {0}` with a hair `{t} × [0, 1]` above
each point `t` of the base. The base and each hair are continuous images of `[0, 1]`, so any
point is joined to its foot on the base along its hair, and any two feet are joined along the
base. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5575

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.ConnectedEberleinComb
  unitInterval

/-- Any two values of a continuous map on the unit interval are joined by a path. -/
theorem joined_of_continuous_unitInterval {Y : Type*} [TopologicalSpace Y] {f : I → Y}
    (hf : Continuous f) (a b : I) : Joined (f a) (f b) := by
  have h := (PathConnectedSpace.joined (a : ℝ) (b : ℝ)).map
    (hf.comp (continuous_projIcc (h := zero_le_one)))
  simpa [Function.comp_def, Set.projIcc_val] using h

/-- TBE-OP-5575: the connected Eberlein comb is path connected. -/
theorem proved : FrontierMined.PartialMatchConnectedEberleinCombHasPathConnected := by
  refine ⟨fun x y ↦ ?_⟩
  have h1 : ∀ z : Space, Joined z (baseMap z.base) := fun z ↦
    joined_of_continuous_unitInterval (continuous_hairMap z.base) z.height 0
  exact ((h1 x).trans (joined_of_continuous_unitInterval continuous_baseMap x.base y.base)).trans
    (h1 y).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5575
