import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 2.4.4. The composition of two quotient mappings is again a quotient mapping. -/
theorem isQuotientMapping_comp {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {Z : Type w} [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z}
    (hf : IsQuotientMapping f) (hg : IsQuotientMapping g) :
    IsQuotientMapping (g ∘ f) := by
  -- Pass to Mathlib's notion: continuity is preserved under composition, and so is
  -- being a quotient map.
  obtain ⟨hfc, hfq⟩ := isQuotientMapping_iff.1 hf
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  exact isQuotientMapping_iff.2 ⟨hgc.comp hfc, hgq.comp hfq⟩

end Engelking
