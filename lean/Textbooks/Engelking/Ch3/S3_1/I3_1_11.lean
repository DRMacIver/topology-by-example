import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_4.I1_4_1
import Engelking.Ch3.S3_1.I3_1_2
import Engelking.Ch3.S3_1.I3_1_8
import Engelking.Ch3.S3_1.I3_1_10

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.1.11. For a continuous map from a compact space to a Hausdorff space, the image of
the closure of any set equals the closure of the image of that set. -/
theorem image_closure_eq_closure_image_of_continuous {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : Engelking.IsCompactSpace X) [T2Space Y]
    {f : X → Y} (hf : Continuous f) (A : Set X) :
    f '' closure A = closure (f '' A) := by
  -- The inclusion f(closure A) ⊆ closure (f A) holds for any continuous map.
  -- For the reverse, closure A is closed in the compact space X, hence compact; its image is
  -- compact, hence closed in the Hausdorff space Y, and it contains f(A).
  have : CompactSpace X := (Engelking.isCompactSpace_iff.1 hX).2
  refine Set.Subset.antisymm (image_closure_subset_closure_image hf) ?_
  have hcomp : IsCompact (f '' closure A) := (isClosed_closure.isCompact).image hf
  have hcl : IsClosed (f '' closure A) := isClosed_of_isCompact_of_t2Space hcomp
  exact closure_minimal (Set.image_mono subset_closure) hcl

end Engelking
