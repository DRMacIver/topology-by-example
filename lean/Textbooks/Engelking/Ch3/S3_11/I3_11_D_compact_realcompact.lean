import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.compact-realcompact. Every compact space is realcompact. The book leaves this
to the definition of realcompactness, which is not discussed further. -/
theorem isRealcompactSpace_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsCompactSpace X) :
    IsRealcompactSpace X := by
  obtain ⟨h2, h3⟩ := h
  have : T2Space X := h2
  have : CompactSpace X := h3
  -- A compact Hausdorff space is Tychonoff (it is normal, hence T4, hence T3.5).
  have hTych : IsTychonoff X := by
    rw [isTychonoff_iff_t35Space]
    infer_instance
  refine ⟨hTych, ?_⟩
  rintro ⟨Y, τ, r, hY, ⟨hemb, hne, hdense⟩, _⟩
  -- Y is Hausdorff, being Tychonoff.
  have : T2Space Y := by
    have h35 := (@isTychonoff_iff_t35Space Y τ).mp hY
    infer_instance
  -- The image of the compact space X is compact, hence closed in the Hausdorff space Y.
  have hcpt : IsCompact (range r) := isCompact_range hemb.continuous
  have hclosed : IsClosed (range r) := hcpt.isClosed
  exact hne (hclosed.closure_eq).symm

end Engelking
