/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InducedFG
public import TopologyByExample.Theorems.InducedKernel
public import TopologyByExample.Theorems.SectionFill
public import TopologyByExample.Theorems.SplitFill
public import TopologyByExample.Theorems.CopyDescent
import TopologyByExample.Theorems.ShiftFills

/-!
# An acyclic extension with torsion over a group with an infinite cyclic subgroup

The kernel admits an exhaustion by subgroups with commuting conjugates.
The section is the fundamental group of an acyclic aspherical space.
Both give fillings in positive degrees, so the same holds for the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies.Induced

open CWComplexes.CyclicChains

/-- The induced group has acyclic classifying spaces whenever the acting group does. -/
theorem acyclic {X Y : Type} [TopologicalSpace X] [AsphericalSpace X] [AcyclicSpace X]
    [TopologicalSpace Y] [AsphericalSpace Y] [PathConnectedSpace Y]
    (x : X) [Countable (FundamentalGroup X x)]
    (t : FundamentalGroup X x) (ht : ∀ n : ℤ, t ^ n = 1 → n = 0)
    (y : Y) (e : W t ht ≃* FundamentalGroup Y y) : AcyclicSpace Y := by
  obtain ⟨T, exhaust⟩ := stages t ht
  apply Copies.acyclic y e
  intro A _ _ d dd de h0 hp
  refine split_fills A d dd de h0 hp (p t ht) (s t ht) (split_p t ht) ?_ ?_
  · exact T.fills A d dd de h0 hp _ exhaust
  · have hs : Function.LeftInverse (p t ht) (s t ht) := split_p t ht
    exact section_fills A d dd de h0 hp x (s t ht) hs.injective

end TopologyByExample.Copies.Induced
