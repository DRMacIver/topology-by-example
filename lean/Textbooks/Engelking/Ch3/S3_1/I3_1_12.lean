import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_11
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.1.12. A continuous mapping from a compact space to a Hausdorff space is a closed
mapping, i.e. it sends closed sets to closed sets. -/
theorem isClosedMapping_of_isCompactSpace_of_t2Space {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : Engelking.IsCompactSpace X) (hY : T2Space Y) (f : X → Y) (hf : Continuous f) :
    Engelking.IsClosedMapping f := by
  -- A closed subset of a compact space is compact; its continuous image is compact, hence
  -- closed in the Hausdorff space `Y`.
  have : CompactSpace X := (Engelking.isCompactSpace_iff.1 hX).2
  refine ⟨hf, fun A hA => ?_⟩
  exact (hA.isCompact.image hf).isClosed

end Engelking
