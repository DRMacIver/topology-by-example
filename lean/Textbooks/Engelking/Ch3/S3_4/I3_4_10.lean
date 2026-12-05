import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_20
import Engelking.Ch3.S3_4.I3_4_9
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.10. If `Z` and `X` are first-countable Hausdorff spaces, then for every space `Y` the
exponential mapping `Λ : Y^(Z × X) → (Y^X)^Z` (Mathlib's `ContinuousMap.curry`, with the compact-open
topologies on all function spaces) is a homeomorphism. -/
theorem isHomeomorphism_curry_of_firstCountable_hausdorff
    (Z X Y : Type u) [TopologicalSpace Z] [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Z] [T2Space X] (hZ : FirstCountable Z) (hX : FirstCountable X) :
    IsHomeomorphism (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  -- A product of two first-countable spaces is first-countable, hence a k-space (3.3.20),
  -- so the hypothesis of 3.4.9 is satisfied.
  have hZc : FirstCountableTopology Z := Engelking.firstCountable_iff.1 hZ
  have hXc : FirstCountableTopology X := Engelking.firstCountable_iff.1 hX
  have hprod : FirstCountable (Z × X) := Engelking.firstCountable_iff.2 inferInstance
  exact isHomeomorphism_curry_of_isKSpace_prod Z X Y (isKSpace_of_firstCountable hprod)

end Engelking
