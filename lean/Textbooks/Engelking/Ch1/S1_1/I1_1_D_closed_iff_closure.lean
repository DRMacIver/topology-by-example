import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.closed-iff-closure. A set is closed exactly when it equals its own closure. -/
theorem isClosed_iff_closure_eq {A : Set X} :
    IsClosed A ↔ closure A = A :=
  -- The book calls this obvious: a set is closed iff it contains its closure,
  -- and Mathlib packages exactly this equivalence as `closure_eq_iff_isClosed`.
  closure_eq_iff_isClosed.symm

end Engelking
