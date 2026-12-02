/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentRelativeControl

/-!
# Compact origin tails after attachment

A sequence of compact sets converging uniformly to a point becomes compact
after adjoining that point. This is the compactness step for the chosen clopen
origin pieces after their planar envelopes converge to the new origin.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y]

/-- Compact sets converging uniformly to a point have compact union with that point. -/
theorem isCompact_adjoin_convergent_family (K : ℕ → Set Y) (hK : ∀ n, IsCompact (K n))
    (p : Y) (htail : ∀ U ∈ 𝓝 p, ∀ᶠ n : ℕ in atTop, K n ⊆ U) :
    IsCompact (insert p (⋃ n, K n)) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U hU hcover
  obtain ⟨i, hpi⟩ := mem_iUnion.mp (hcover (mem_insert p _))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (htail (U i) ((hU i).mem_nhds hpi))
  have hfinite : IsCompact (⋃ n : Fin N, K n.val) := isCompact_iUnion fun n ↦ hK n.val
  obtain ⟨s, hs⟩ := hfinite.elim_finite_subcover U hU (by
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hcover (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n.val, hn⟩)))
  refine ⟨insert i s, ?_⟩
  intro x hx
  rcases hx with rfl | hx
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hpi⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    by_cases hnN : n < N
    · obtain ⟨j, hjs, hxj⟩ := mem_iUnion₂.mp (hs (mem_iUnion.mpr ⟨⟨n, hnN⟩, hn⟩))
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hjs, hxj⟩
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hN n (le_of_not_gt hnN) hn⟩

/-- The new origin and all selected compact origin pieces form a closed set in a Hausdorff
stage once their envelopes converge uniformly to the new origin. -/
theorem isClosed_adjoin_convergent_family [T2Space Y] (K : ℕ → Set Y)
    (hK : ∀ n, IsCompact (K n)) (p : Y)
    (htail : ∀ U ∈ 𝓝 p, ∀ᶠ n : ℕ in atTop, K n ⊆ U) :
    IsClosed (insert p (⋃ n, K n)) :=
  (isCompact_adjoin_convergent_family K hK p htail).isClosed

end TopologyByExample.PrueferAttachment
