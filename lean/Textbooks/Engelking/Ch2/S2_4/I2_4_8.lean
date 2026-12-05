import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.8. A closed mapping of `X` onto `Y` is a quotient mapping. -/
theorem isQuotientMapping_of_isClosedMapping_surjective {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedMapping f) (honto : Function.Surjective f) :
    IsQuotientMapping f :=
  -- A continuous closed surjection is quotient, by Mathlib's criterion for closed maps.
  isQuotientMapping_iff.2
    ⟨(isClosedMapping_iff.1 hf).1, IsClosedMap.isQuotientMap (isClosedMapping_iff.1 hf).2
      (isClosedMapping_iff.1 hf).1 honto⟩

/-- Engelking 2.4.8. An open mapping of `X` onto `Y` is a quotient mapping. -/
theorem isQuotientMapping_of_isOpenMapping_surjective {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {f : X → Y}
    (hf : IsOpenMapping f) (honto : Function.Surjective f) :
    IsQuotientMapping f :=
  -- A continuous open surjection is quotient, by Mathlib's criterion for open maps.
  isQuotientMapping_iff.2
    ⟨(isOpenMapping_iff.1 hf).1, IsOpenMap.isQuotientMap (isOpenMapping_iff.1 hf).2
      (isOpenMapping_iff.1 hf).1 honto⟩

end Engelking
