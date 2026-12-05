import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_2.I1_2_7

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.2.D.closure-monotone. Formula (1): if an operator `cl` on subsets of `X` satisfies
the additivity condition (CO3), then taking `cl` preserves inclusion, so `A ⊆ B` gives
`cl A ⊆ cl B`. -/
theorem closureOp_subset_closureOp_of_subset {X : Type u} (cl : Set X → Set X)
    (h : ∀ A B : Set X, cl (A ∪ B) = cl A ∪ cl B) {A B : Set X} (hAB : A ⊆ B) :
    cl A ⊆ cl B := by
  -- By (CO3), cl A ∪ cl B = cl (A ∪ B), and A ∪ B = B since A ⊆ B.
  -- So cl B already contains cl A.
  have hcl : cl A ∪ cl B = cl B := by
    rw [← h A B, Set.union_eq_right.mpr hAB]
  intro x hx
  have hx' : x ∈ cl A ∪ cl B := Or.inl hx
  rwa [hcl] at hx'

end Engelking
