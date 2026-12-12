/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Sets all of whose subsets are closed

If every subset of a set `s` is closed, then `s` is closed and discrete. So `s` is finite in a
countably compact space (an accumulation point `a` of `s` would be avoided by the closed set
`s \ {a}`) and countable in a Lindelöf space. These standard facts are used to show that wedges of
infinitely many intervals or circles are not countably compact, or not Lindelöf when there are
uncountably many. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29BDiscrete

variable {X : Type*} [TopologicalSpace X]

/-- In a countably compact space, a set all of whose subsets are closed is finite. -/
theorem finite_of_forall_isClosed [CountablyCompactSpace X] {s : Set X}
    (h : ∀ t ⊆ s, IsClosed t) : s.Finite := by
  by_contra hinf
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ s) hinf
  have hc : IsClosed (s \ {a}) := h _ sdiff_subset
  obtain ⟨y, ⟨hy, hys⟩, hya⟩ := accPt_iff_nhds.1 ha _ (hc.isOpen_compl.mem_nhds fun h' ↦ h'.2 rfl)
  exact hy ⟨hys, hya⟩

/-- In a Lindelöf space, a set all of whose subsets are closed is countable. -/
theorem countable_of_forall_isClosed [LindelofSpace X] {s : Set X}
    (h : ∀ t ⊆ s, IsClosed t) : s.Countable := by
  refine (h s le_rfl).isLindelof.countable_of_isDiscrete ⟨?_⟩
  refine discreteTopology_iff_isOpen_singleton.2 fun x ↦ ?_
  have : ({x} : Set s) = Subtype.val ⁻¹' (s \ {x.val})ᶜ := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_compl_iff, Set.mem_sdiff, y.property,
      true_and, not_not]
    exact Subtype.ext_iff
  rw [this]
  exact (h _ sdiff_subset).isOpen_compl.preimage continuous_subtypeVal

end TopologyByExample.OpenProblems.Solutions.Sweep29BDiscrete
