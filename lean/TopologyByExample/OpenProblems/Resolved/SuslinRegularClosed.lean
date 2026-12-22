/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Compactness.LocallyFinite

/-!
# A nonseparable feebly compact RC-perfect space

In a regular hereditarily Lindelöf space every open set is covered by
countably many regular closed sets contained in it. A compact Suslin
interval gives the required nonseparable example.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.SuslinRegularClosed

open Set TopologicalSpace SuslinLine SuslinProductCone PearlTopologyProceedings1

private theorem cover {X : Type} [TopologicalSpace X] [RegularSpace X]
    [HereditarilyLindelofSpace X] (U : Set X) (hu : IsOpen U) :
    ∃ F : ℕ → Set X, (∀ n, F n = closure (interior (F n))) ∧ ⋃ n, F n = U := by
  rcases U.eq_empty_or_nonempty with rfl | h
  · exact ⟨fun _ ↦ ∅, by simp⟩
  have := h.to_subtype
  choose V hv hs using fun x : U ↦
    (hasBasis_opens_closure x.val).mem_iff.mp (hu.mem_nhds x.property)
  obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof U).indexed_countable_subcover V
    (fun x ↦ (hv x).2) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, (hv _).1⟩
  refine ⟨fun n ↦ closure (V (f n)), fun n ↦ ?_, Subset.antisymm (iUnion_subset fun n ↦ hs _) ?_⟩
  · exact Subset.antisymm (closure_mono (hv _).2.subset_interior_closure)
      (closure_minimal interior_subset isClosed_closure)
  exact hf.trans (iUnion_mono fun _ ↦ subset_closure)

/-- The positive consistency direction of TBE-OP-4296. -/
public theorem op4296 (h : ExistsBinarySouslinTree) :
    PearlB26FeeblyCompactRcPerfectNonseparableZfc := by
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  refine ⟨Interval h, inferInstance, inferInstance, inferInstance, ?_,
    interval_not_separable h, cover⟩
  intro U hu hl
  have hf := hl.finite_nonempty_inter_compact isCompact_univ
  exact infinite_univ (α := ℕ) (hf.subset (fun n _ ↦ by simpa using (hu n).2))

end TopologyByExample.OpenProblems.Resolved.SuslinRegularClosed
