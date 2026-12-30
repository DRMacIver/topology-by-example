/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Filters
public import TopologyByExample.Theorems.BranchHedgehog.Strong
public import TopologyByExample.Theorems.BranchHedgehog.Amalgamation
import Mathlib.Tactic.TypeStar

/-!
# Simultaneous selection in every countable power

Every countable power is bisequential and hence has both
the strong Fréchet property and property α₃.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

theorem strong : StronglyFrechetUrysohn Space := bisequential.strong

theorem alpha_three : Alpha.Space .three Space := bisequential.alpha_three

theorem powers (J : Type*) [Countable J] :
    StronglyFrechetUrysohn (J → Space) ∧ Alpha.Space .three (J → Space) :=
  let h := Bisequential.product (Z := fun _ : J ↦ Space) (fun _ ↦ bisequential)
  ⟨h.strong, h.alpha_three⟩

end TopologyByExample.BranchHedgehog
