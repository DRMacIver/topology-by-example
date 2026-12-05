import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.open-iff-own-interior.
A set is open exactly when it coincides with its own interior. -/
theorem isOpen_iff_interior_eq {U : Set X} :
    IsOpen U ↔ interior U = U :=
  -- Mathlib packages this as `interior_eq_iff_isOpen`; we only need to flip the direction.
  interior_eq_iff_isOpen.symm

end Engelking
