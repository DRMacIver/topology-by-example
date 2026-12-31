/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionSelection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# First countability on closures of countable sets

On the closure of a countable set, first countability suffices for
amalgamating sequences and, in spaces of countable tightness, for
strict Fréchet selection. Compactness of the closures gives sequential
compactness too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- In a space where every closed separable subspace is first countable, each
countable trace of a neighbourhood filter is countably generated. -/
theorem trace_basis (h : ∀ C : Set X, IsClosed C → SeparableSpace C →
    FirstCountableTopology C) (p : X) (S : Set X) (hs : S.Countable) :
    (𝓝[S] p).IsCountablyGenerated := by
  let B := insert p S
  let C := closure B
  have := (hs.insert p).to_subtype
  have := h C isClosed_closure
    (((denseRange_inclusion_iff (subset_closure (s := B))).mpr Subset.rfl).separableSpace')
  have : (𝓝[C] p).IsCountablyGenerated := by
    rw [nhdsWithin_eq_map_subtypeVal (subset_closure (mem_insert p S))]
    infer_instance
  have hv : C ∈ 𝓝[S] p := mem_of_superset self_mem_nhdsWithin
    (fun _ h ↦ subset_closure (mem_insert_of_mem _ h))
  rw [← nhdsWithin_inter_of_mem hv, nhdsWithin_inter']
  infer_instance

/-- Two selection principles from countable local bases on closed separable pieces. -/
theorem selection_of_separable (h : ∀ C : Set X, IsClosed C → SeparableSpace C →
    FirstCountableTopology C) : Space .one X ∧
    (CountablyTightSpace X → StrictlyFrechetUrysohn X) :=
  ⟨of_countably_generated (trace_basis h),
    fun _ ↦ MonotoneContraction.strict_of_countable_traces (trace_basis h)⟩

/-- A sequence has a convergent subsequence in its own closure. -/
theorem seqCompact_of_omega (ho : ∀ S : Set X, S.Countable → IsCompact (closure S))
    (h : ∀ C : Set X, IsCompact C → FirstCountableTopology C) : SeqCompactSpace X := by
  constructor
  intro u _
  have hc := ho _ (countable_range u)
  have := isCompact_iff_compactSpace.mp hc
  have := h _ hc
  have hs : IsSeqCompact (closure (range u)) := isSeqCompact_iff_seqCompactSpace.mpr inferInstance
  obtain ⟨x, _, g, hg, ht⟩ := hs (fun n ↦ subset_closure (mem_range_self n))
  exact ⟨x, mem_univ _, g, hg, ht⟩

/-- In an ω-bounded space, first countability on compact sets is enough. -/
theorem selection_of_omega (ho : ∀ S : Set X, S.Countable → IsCompact (closure S))
    (h : ∀ C : Set X, IsCompact C → FirstCountableTopology C) :
    Space .one X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) := by
  apply selection_of_separable
  intro C hc hC
  obtain ⟨B, hb, hd⟩ := hC.exists_countable_dense
  have he : closure (Subtype.val '' B : Set X) = C := by
    refine Subset.antisymm (closure_minimal (image_subset_iff.mpr fun x _ ↦ x.property) hc) ?_
    intro x hx
    exact image_closure_subset_closure_image continuous_subtypeVal ⟨⟨x, hx⟩, hd _, rfl⟩
  exact h _ (he ▸ ho _ (hb.image Subtype.val))

end TopologyByExample.Alpha
