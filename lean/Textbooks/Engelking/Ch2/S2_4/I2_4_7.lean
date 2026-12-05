import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.7. An injective quotient mapping is a homeomorphism onto its target. -/
theorem isHomeomorphism_of_injective_of_isQuotientMapping {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {f : X → Y} (hf : IsQuotientMapping f)
    (hinj : Function.Injective f) : IsHomeomorphism f := by
  -- A quotient mapping is continuous and a quotient map; an injective quotient map is open,
  -- and a continuous open bijection is a homeomorphism.
  obtain ⟨_, hq⟩ := isQuotientMapping_iff.1 hf
  exact isHomeomorphism_iff.2 (isHomeomorph_iff_isQuotientMap_injective.2 ⟨hq, hinj⟩)

end Engelking
