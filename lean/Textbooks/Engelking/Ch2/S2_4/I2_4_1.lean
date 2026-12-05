import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.4.1. A subset of a quotient space is closed exactly when its preimage under the
natural mapping is closed in the original space. -/
theorem isClosed_quotient_iff_isClosed_preimage_mk {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (A : Set (Quotient E)) :
    IsClosed A ↔ IsClosed (Quotient.mk E ⁻¹' A) :=
  -- The natural map is a quotient map, and for quotient maps closedness of a set is
  -- equivalent to closedness of its preimage.
  (isQuotientMap_quotient_mk' (s := E)).isClosed_preimage.symm

end Engelking
