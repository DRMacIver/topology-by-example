/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.InjectivePaths
public import TopologyByExample.Spaces.OstaszewskiBridges.ExampleEuler

/-!
# Injective paths in the Ostaszewski example

Even though some pairs cannot be joined by an embedded arc, they
can always be joined by an injective continuous path.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

theorem paths : InjectivelyPathConnectedSpace (Space h) := by
  have : Infinite (OstaszewskiSpace h) := by
    by_contra! hf
    exact Ostaszewski.not_lindelof h inferInstance
  exact Paths.injective_paths (layout h) (patches h).layout_basis

end Example

end TopologyByExample.HalfLineBridges
