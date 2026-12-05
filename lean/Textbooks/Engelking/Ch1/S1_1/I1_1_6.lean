import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_3
import Engelking.Ch1.S1_1.I1_1_5
open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.6. (IO1) The interior of the whole space is the whole space. -/
theorem interior_univ_eq_univ : interior (univ : Set X) = univ :=
  -- The whole space is open and contains every subset of itself, so it is its own interior.
  interior_univ

/-- Engelking 1.1.6. (IO2) The interior of a set is contained in the set. -/
theorem interior_subset_self (A : Set X) : interior A ⊆ A :=
  -- The interior is the union of the open subsets of `A`, so it lies inside `A`.
  interior_subset

/-- Engelking 1.1.6. (IO3) The interior of an intersection of two sets is the intersection of
their interiors. -/
theorem interior_inter_eq_inter_interior (A B : Set X) :
    interior (A ∩ B) = interior A ∩ interior B :=
  -- A point has an open neighbourhood inside `A` and one inside `B`; intersecting them gives
  -- an open neighbourhood inside `A ∩ B`, and conversely.
  interior_inter

/-- Engelking 1.1.6. (IO4) The interior operator is idempotent: the interior of the interior of a
set is that interior. -/
theorem interior_interior_eq_interior (A : Set X) : interior (interior A) = interior A :=
  -- The interior is open, so it is its own interior.
  interior_interior

end Engelking
