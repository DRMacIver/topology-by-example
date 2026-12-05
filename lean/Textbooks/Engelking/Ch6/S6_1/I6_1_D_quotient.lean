import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.quotient. A quotient space of a connected space is connected. Here the quotient
space `X/E` of a space `X` by an equivalence relation `E` carries the quotient topology (Mathlib's
`Quotient E`), and connectedness is Mathlib's `PreconnectedSpace`, which admits the empty space. -/
theorem preconnectedSpace_quotient {X : Type u} [TopologicalSpace X] (E : Setoid X)
    (hX : PreconnectedSpace X) : PreconnectedSpace (Quotient E) := by
  -- The quotient map is continuous and surjective, so its image (the whole quotient) is
  -- connected, being the continuous image of a connected space.
  rw [preconnectedSpace_iff_univ]
  have h : IsPreconnected (Set.range (Quotient.mk E)) :=
    isPreconnected_range continuous_quotient_mk'
  rwa [Quotient.mk_surjective.range_eq] at h

end Engelking
