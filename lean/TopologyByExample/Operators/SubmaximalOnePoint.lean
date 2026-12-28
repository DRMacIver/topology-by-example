/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DenseSetOnePoint
public import TopologyByExample.Theorems.SmallClasses
import Mathlib.Tactic.TypeStar

/-!
# One-point compactification of almost discrete spaces

Nowhere dense sets in the original space are contained in the unique
nonisolated singleton, which is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NodecSpace

/-- The unique nonisolated point contains every nowhere dense set in its singleton. -/
theorem onePoint_of_almostDiscrete {X : Type*} [TopologicalSpace X] [h : AlmostDiscreteSpace X] :
    NodecSpace (OnePoint X) := by
  obtain ⟨p, _, hp⟩ := h.exists_not_isOpen_singleton
  have hc : IsClosed ({p} : Set X) := by
    apply isOpen_compl_iff.mp
    exact isOpen_iff_mem_nhds.mpr fun x hx ↦ Filter.mem_of_superset
      ((hp x hx).mem_nhds rfl) (singleton_subset_iff.mpr hx)
  refine onePoint_iff.mpr fun A ha ↦ ?_
  have hs : A ⊆ {p} := by
    intro x hx
    by_contra hne
    have hm : x ∈ interior (closure A) := interior_maximal
      (singleton_subset_iff.mpr (subset_closure hx)) (hp x hne) rfl
    rw [show interior (closure A) = ∅ from ha] at hm
    exact hm
  exact ⟨isClosed_of_subset_discrete_closed hs (subsingleton_singleton.isDiscrete) hc,
    (finite_singleton _).subset hs⟩

end TopologyByExample.NodecSpace
