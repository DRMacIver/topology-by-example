import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.finite-additivity. The closure of a union of two sets is the union of
their closures. -/
theorem closure_union_of_two (A B : Set X) :
    closure (A ∪ B) = closure A ∪ closure B :=
  -- The closure of a union of two sets is the union of their closures.
  closure_union

/-- Engelking 1.1.D.finite-additivity. The closure of a finite indexed union is the union of
the closures of the sets, with the index set given as a finset. -/
theorem closure_biUnion_of_finset {ι : Type*} (s : Finset ι) (A : ι → Set X) :
    closure (⋃ i ∈ s, A i) = ⋃ i ∈ s, closure (A i) :=
  -- Finite additivity over a finset, by induction on the finset (Mathlib's lemma).
  Finset.closure_biUnion s A

end Engelking
