/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Frames
public import TopologyByExample.Forcing.EfimovTree.Cohesive

/-!
# Systems with refinements are cohesive

A system of nodes with refinements satisfies the tree splitting principle: its neighbourhoods have
the two properties of the criterion `EfimovTree.HasHoods.isCohesive`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovSpace

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System EfimovTree

variable {S : System} {stage : OmegaOne → Branch → Ordinal.{0}}

/-- **A system of nodes with refinements is cohesive.** -/
theorem IsRefined.isCohesive (hS : IsRefined S stage) : IsCohesive S := by
  refine HasHoods.isCohesive ⟨fun hy hd N hN ↦ ?_, fun hA h ↦ ?_⟩ hS.separate
  · obtain ⟨u, h, hu⟩ := ((hS.exists_isDiff_hood hy hd).and (eventually_notMem hN)).exists
    exact ⟨u, hu, h⟩
  · obtain ⟨u, hu, h⟩ := hA.exists_of_eventually (hS.exists_hood h.starts)
    exact ⟨u, hu, h hu⟩

/-- A system of nodes with refinements gives the tree splitting principle. -/
theorem IsRefined.treeSplitting (hS : IsRefined S stage) : TreeSplitting := ⟨S, hS.isCohesive⟩

end TopologyByExample.EfimovSpace
