import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.3. (CO1) The closure of the empty set is empty. -/
theorem closure_empty_eq_empty : closure (∅ : Set X) = ∅ :=
  closure_empty

/-- Engelking 1.1.3. (CO2) Every set is contained in its closure. -/
theorem self_subset_closure (A : Set X) : A ⊆ closure A :=
  subset_closure

/-- Engelking 1.1.3. (CO3) The closure of a union of two sets is the union of their closures. -/
theorem closure_union_eq_union_closure (A B : Set X) :
    closure (A ∪ B) = closure A ∪ closure B := by
  -- Monotonicity gives `cl A ∪ cl B ⊆ cl (A ∪ B)`.
  apply Subset.antisymm
  · -- `A ∪ B ⊆ cl A ∪ cl B`, and the right side is closed, so it contains the closure.
    apply closure_minimal _ (isClosed_closure.union isClosed_closure)
    exact union_subset_union subset_closure subset_closure
  · exact union_subset (closure_mono subset_union_left) (closure_mono subset_union_right)

/-- Engelking 1.1.3. (CO4) Taking the closure twice gives the same result as taking it once. -/
theorem closure_closure_eq_closure (A : Set X) : closure (closure A) = closure A :=
  closure_closure

end Engelking
