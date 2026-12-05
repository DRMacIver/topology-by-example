import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.base-characterization. A family of subsets of a space is a base exactly when
its members are open and every neighbourhood of every point contains a member of the family that
contains that point. -/
theorem isBase_iff_subset_and_forall_isNbhd {B : Set (Set X)} :
    IsBase B ↔ B ⊆ {U : Set X | IsOpen U} ∧
      ∀ (x : X) (V : Set X), IsNbhd x V → ∃ U ∈ B, x ∈ U ∧ U ⊆ V := by
  -- Membership in `{U | IsOpen U}` is definitionally `IsOpen U`, so the subset clause is
  -- the same as "every member of `B` is open", which is the glossary's characterization.
  rw [isBase_iff_forall_isNbhd]
  exact Iff.rfl

end Engelking
