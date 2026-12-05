import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.lindelof-number-characterisation. For a regular space `X`, `X` has the Lindelöf
property if and only if the Lindelöf number `l(X)` is at most `ℵ₀`. -/
theorem lindelof_iff_lindelofNumber_le_aleph0_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    IsLindelofSpace X ↔ lindelofNumber X ≤ Cardinal.aleph0 :=
  isLindelofSpace_iff_lindelofNumber_le hX

end Engelking
