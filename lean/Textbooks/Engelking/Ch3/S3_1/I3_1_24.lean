import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_23
open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 3.1.24. For a Hausdorff space, compactness is equivalent to the
property that every filter (in the book's sense, an `IsEFilter`) has a cluster point.
This is the filter counterpart of 3.1.23. -/
theorem isCompactSpace_iff_forall_isEFilter_exists_isFilterCluster [T2Space X] :
    IsCompactSpace X ↔ ∀ F : Set (Set X), IsEFilter F → ∃ x : X, IsFilterCluster F x := by
  constructor
  · intro hX
    have hc : CompactSpace X := (isCompactSpace_iff.1 hX).2
    -- Compactness gives, for an E-filter `F = {A | A ∈ f}`, a cluster point of `f`.
    intro F hF
    obtain ⟨f, hfne, rfl⟩ := isEFilter_iff.1 hF
    have : f.NeBot := hfne
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace f
    exact ⟨x, (isFilterCluster_setOf_mem_iff f).2 hx⟩
  · intro h
    refine isCompactSpace_iff.2 ⟨inferInstance, ?_⟩
    rw [← isCompact_univ_iff]
    -- Every ultrafilter defines an E-filter, whose cluster point is a limit of the ultrafilter.
    refine isCompact_iff_ultrafilter_le_nhds.2 fun U _ => ?_
    obtain ⟨x, hx⟩ := h {A | A ∈ (U : Filter X)} (isEFilter_setOf_mem _)
    exact ⟨x, mem_univ x, Ultrafilter.clusterPt_iff.1 ((isFilterCluster_setOf_mem_iff _).1 hx)⟩

end Engelking
