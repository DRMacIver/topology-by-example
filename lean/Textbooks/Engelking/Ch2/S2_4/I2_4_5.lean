import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 2.4.5. If the composite of two continuous mappings is a quotient mapping, then the
second mapping is a quotient mapping. -/
theorem isQuotientMapping_of_isQuotientMapping_comp {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {Z : Type w} [TopologicalSpace Z]
    (f : X → Y) (g : Y → Z) (hf : Continuous f) (hg : Continuous g)
    (hgf : IsQuotientMapping (g ∘ f)) :
    IsQuotientMapping g := by
  -- Translate to Mathlib's `IsQuotientMap`. `g` is continuous by hypothesis, and the book's
  -- argument for the quotient property (`U` open iff `g⁻¹ U` open) is exactly Mathlib's
  -- `IsQuotientMap.of_comp`: if `g ∘ f` is a quotient map and `f`, `g` are continuous, then so is `g`.
  obtain ⟨_, hgfq⟩ := isQuotientMapping_iff.1 hgf
  exact isQuotientMapping_iff.2 ⟨hg, IsQuotientMap.of_comp hf hg hgfq⟩

end Engelking
