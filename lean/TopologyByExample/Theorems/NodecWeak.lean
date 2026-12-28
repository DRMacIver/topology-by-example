/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecW
public import TopologyByExample.Theorems.WeakFiniteRemainders

/-!
# A weak base for nodec spaces without infinite discrete subsets

The regular open sets give a finite family refining open sets up to
finite errors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- A nodec space without infinite discrete subspaces is weakly first countable. -/
theorem weak [hf : NoInfiniteDiscreteSubspace X] (h : NodecSpace X) : RadialMore.Weak X := by
  have : CountablyManyRegularOpenSets X := NoInfiniteDiscreteSubspace.regularOpens
  refine RadialMore.weak_of_finite_family CountablyManyRegularOpenSets.finite
    (fun _ hr ↦ hr.isOpen) fun x U hu hx ↦ ?_
  exact ⟨_, isRegularOpen_interior_closure _, interior_maximal subset_closure hu hx,
    hf.out _ (iff_discrete.mp h _ (regular_difference hu))⟩

end TopologyByExample.NodecSpace
