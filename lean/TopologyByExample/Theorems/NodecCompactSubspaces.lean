/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecRegularOpens
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CompactBoundedImages
public import TopologyByExample.Theorems.CountableCompactSubsets
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.NodecAlster
import TopologyByExample.Theorems.AlsterMaps

/-!
# Compact subspaces of nodec spaces

With finitely many regular open sets, every subset of a compact
subspace of a nodec space is compact. Even without this restriction
compact subspaces are functionally countable, so compact-boundedness
suffices for countable real images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- Under finite cellularity compact subsets of a nodec space are
hereditarily compact. -/
theorem compact_subset [CountablyManyRegularOpenSets X] (h : NodecSpace X)
    {K A : Set X} (hk : IsCompact K) (ha : A ⊆ K) : IsCompact A := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  let f (i : ι) := interior (closure (U i))
  have hf : (range f).Finite := CountablyManyRegularOpenSets.finite.subset
    (forall_mem_range.mpr fun _ ↦ isRegularOpen_interior_closure _)
  have : Finite (range f) := hf.to_subtype
  let g (r : range f) := r.property.choose
  let J := range g
  have hj : J.Finite := finite_range _
  have hd (i : ι) : (K ∩ (f i \ U i)).Finite := by
    have hn : IsNowhereDense (K ∩ (f i \ U i)) :=
      (regular_difference (ho i)).mono inter_subset_right
    exact (hk.of_isClosed_subset (h _ hn) inter_subset_left).finite (iff_discrete.mp h _ hn)
  have he : (A \ ⋃ i ∈ J, U i).Finite := by
    apply (hj.biUnion fun i _ ↦ hd i).subset
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx.1)
    let r : range f := ⟨f i, mem_range_self i⟩
    have hr : f (g r) = f i := r.property.choose_spec
    refine mem_iUnion₂.mpr ⟨g r, mem_range_self _, ha hx.1, ?_, fun hm ↦
      hx.2 (mem_iUnion₂.mpr ⟨g r, mem_range_self _, hm⟩)⟩
    rw [hr]
    exact interior_maximal subset_closure (ho i) hi
  obtain ⟨D, hd'⟩ := he.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨hj.toFinset ∪ D, fun x hx ↦ ?_⟩
  by_cases hm : x ∈ ⋃ i ∈ J, U i
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ (hj.mem_toFinset.mpr hi), hxi⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hd' ⟨hx, hm⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hxi⟩

/-- A nodec space with countably many regular opens is coherent. -/
theorem coherent [CountablyManyRegularOpenSets X] (h : NodecSpace X) : CoherentSpace X :=
  ⟨fun _ _ hk _ _ _ ↦ h.compact_subset hk inter_subset_left⟩

/-- Compact-bounded nodec spaces have countable real images. -/
theorem functionallyCountable (h : NodecSpace X) (hc : CompactBoundedSpace X) :
    FunctionallyCountable X := by
  refine hc.functionallyCountable fun K hk ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hn : NodecSpace K := h.of_isEmbedding .subtypeVal
  exact (hn.lindelofGDelta Alster.of_sigmaCompact).functionallyCountable

/-- In a nodec space with Gδ points all compact sets are countable. -/
theorem compactSetsCountable (h : NodecSpace X) (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    CompactSetsCountable X := by
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hn : NodecSpace K := h.of_isEmbedding .subtypeVal
  exact countable_coe_iff.mp ((hn.lindelofGDelta Alster.of_sigmaCompact).countable
    (gdeltaPoints_of_injective continuous_subtypeVal Subtype.val_injective hg))

end TopologyByExample.NodecSpace
