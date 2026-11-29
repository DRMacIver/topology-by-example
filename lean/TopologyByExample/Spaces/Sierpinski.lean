/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order
public import Mathlib.Topology.Separation.Hausdorff

/-!
# The Sierpiński space is not Hausdorff

Mathlib's Sierpiński space is `Prop` with the topology `sierpinskiSpace`, whose open sets are
`∅`, `{True}` and `Set.univ`. The only neighbourhood of `False` is the whole space, so `False` and
`True` cannot be separated by disjoint open sets.

Its countability properties (it is finite, so second countable) are found by instance search.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Sierpinski

/-- The Sierpiński space `Prop` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space Prop := by
  intro _
  have := (disjoint_nhds_nhds (X := Prop)).2 true_ne_false
  rw [nhds_true, nhds_false, disjoint_top] at this
  exact (pure_neBot (α := Prop)).ne this

end TopologyByExample.Sierpinski
