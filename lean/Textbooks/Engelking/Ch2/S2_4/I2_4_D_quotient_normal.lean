import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_20

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.4.D.quotient-normal. The quotient space of a normal space by a closed
equivalence relation is again normal. -/
theorem isNormalSpace_quotient_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (E : Setoid X) (hE : IsClosedEquivalence E) :
    IsNormalSpace (Quotient E) := by
  -- The natural mapping is a closed surjection, so Theorem 1.5.20 transfers normality to `X/E`.
  exact isNormalSpace_of_isClosedMapping_surjective X (Quotient E) (Quotient.mk E) hE
    Quotient.mk_surjective hX

end Engelking
