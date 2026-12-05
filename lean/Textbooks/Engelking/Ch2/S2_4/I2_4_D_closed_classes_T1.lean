import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_4.I2_4_9

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.4.D.closed-classes-T1. In a `T₁`-space, the equivalence classes of an
equivalence relation satisfying condition (ii) of 2.4.9 (the union of the classes meeting a
closed set is closed) are closed. -/
theorem isClosed_equivalenceClass_of_union_closed {X : Type u} [TopologicalSpace X] [T1Space X]
    (E : Setoid X)
    (hE : ∀ A : Set X, IsClosed A → IsClosed {x : X | ∃ a ∈ A, E a x})
    (x : X) :
    IsClosed {y : X | E x y} := by
  -- The class of `x` is the union of the classes meeting the closed set `{x}`,
  -- and `{x}` is closed because `X` is `T₁`.
  have h := hE {x} (isClosed_singleton)
  convert h using 1
  ext y
  simp

/-- Engelking 2.4.D.closed-classes-T1. In a `T₁`-space, the equivalence classes of a closed
equivalence relation (in the sense of 2.4.D.closed-open-equivalence-relation) are closed. -/
theorem isClosed_equivalenceClass_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    [T1Space X] (E : Setoid X) (hE : Engelking.IsClosedEquivalence E) (x : X) :
    IsClosed {y : X | E x y} :=
  -- A closed relation satisfies condition (ii), so the previous result applies.
  isClosed_equivalenceClass_of_union_closed E (isClosedEquivalence_iff_union.1 hE) x

end Engelking
