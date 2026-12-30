/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Retract
public import TopologyByExample.Theorems.HalfLineBridges.Pinch
public import TopologyByExample.Spaces.OstaszewskiBridges.ExampleDimension

/-!
# Two self-maps of the Ostaszewski example

A retraction onto a nonclosed interval and a map going once
around an open circle give two additional obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

theorem not_closed_retracts : ¬ClosedRetracts (Space h) := by
  obtain ⟨_, -, hi⟩ := exists_leaf (layout h) (Classical.arbitrary _) 0
  exact SmallArcs.not_closed_retracts (layout h) ⟨_, hi⟩ (patches h).layout_basis

theorem not_fixed : ¬FixedPointProperty (Space h) :=
  SmallArcs.no_fixed_point (quasi_regular h) (open_blocks (layout h))

end Example

end TopologyByExample.HalfLineBridges
