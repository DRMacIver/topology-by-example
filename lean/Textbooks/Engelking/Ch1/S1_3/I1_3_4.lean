import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.3.4. The closure of a set is the set together with its derived set. -/
theorem closure_eq_union_derived (A : Set X) : closure A = A ∪ derived A := by
  rw [derived_eq_derivedSet, closure_eq_self_union_derivedSet]

/-- Engelking 1.3.4. The derived set operator is monotone with respect to inclusion. -/
theorem derived_mono {A B : Set X} (hAB : A ⊆ B) : derived A ⊆ derived B := by
  rw [derived_eq_derivedSet, derived_eq_derivedSet]
  exact derivedSet_mono _ _ hAB

/-- Engelking 1.3.4. The derived set of a union of two sets is the union of their derived sets. -/
theorem derived_union (A B : Set X) : derived (A ∪ B) = derived A ∪ derived B := by
  simp only [derived_eq_derivedSet]
  exact derivedSet_union A B

/-- Engelking 1.3.4. The union of the derived sets of an indexed family of sets is contained in
the derived set of the union of the family. -/
theorem iUnion_derived_subset_derived_iUnion {S : Type*} (A : S → Set X) :
    (⋃ s, derived (A s)) ⊆ derived (⋃ s, A s) := by
  intro x hx
  obtain ⟨s, hs⟩ := mem_iUnion.1 hx
  rw [derived_eq_derivedSet] at hs ⊢
  exact derivedSet_mono _ _ (subset_iUnion A s) hs

end Engelking
