/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComponentAccumulation

/-!
# Dense subsets of perfect sets

Approximating every point of a perfect set with finitely many
exceptions suffices for density. Every neighbourhood then contains
infinitely many approximants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] {K S E : Set X}

/-- Finite exceptions to a closure inclusion can be removed on a set
without isolated points. -/
theorem subset_closure_of_preperfect (hp : Preperfect K) (he : E.Finite)
    (hs : K \ E ⊆ closure S) : K ⊆ closure S := by
  intro x hx
  by_contra h
  apply infinite_inter_of_mem_derivedSet (hp x hx) (isClosed_closure.isOpen_compl.mem_nhds h)
  exact he.subset fun y hy ↦ Classical.byContradiction fun hn ↦ hy.2 (hs ⟨hy.1, hn⟩)

/-- In a perfect set, taking accumulation points of a dense subset
recovers the entire set. -/
theorem derivedSet_eq_of_perfect (hp : Perfect K) (hs : closure S = K) : derivedSet S = K := by
  rw [← derivedSet_closure, hs]
  exact (perfect_iff_eq_derivedSet.mp hp).symm

end TopologyByExample
