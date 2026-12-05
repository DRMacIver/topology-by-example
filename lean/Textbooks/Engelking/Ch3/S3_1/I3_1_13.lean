import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_4.I1_4_18
import Engelking.Ch3.S3_1.I3_1_12

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.1.13. A continuous one-to-one mapping of a compact space onto a Hausdorff space
is a homeomorphism. -/
theorem isHomeomorphism_of_isCompactSpace_of_t2Space {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : IsCompactSpace X) [T2Space Y]
    {f : X → Y} (hf : Continuous f) (hinj : Function.Injective f) (hsurj : Function.Surjective f) :
    IsHomeomorphism f := by
  -- A continuous map from a compact space to a Hausdorff space is closed (3.1.12). A closed
  -- bijection is a homeomorphism (1.4.18).
  have hC : IsClosedMapping f :=
    isClosedMapping_of_isCompactSpace_of_t2Space hX inferInstance f hf
  exact (bijective_tfae_isHomeomorphism f ⟨hinj, hsurj⟩).out 1 2 |>.2 hC

end Engelking
