import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_2
import Engelking.Ch3.S3_1.I3_1_12
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.7.D.compact-to-hausdorff. Every continuous map from a compact space to a Hausdorff
space is a perfect mapping. (The book obtains this from its results 3.1.2 and 3.1.12; the proof is
left to a later stage.) -/
theorem isPerfectMapping_of_continuous_of_isCompactSpace {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) (hY : T2Space Y) (f : X → Y) (hf : Continuous f) :
    IsPerfectMapping f := by
  -- Engelking's compact spaces are Hausdorff, so the domain condition is part of `hX`.
  obtain ⟨hT, hC⟩ := Engelking.isCompactSpace_iff.1 hX
  have : CompactSpace X := hC
  -- By 3.1.12 the map is closed; each fibre is a closed subset of the compact space `X`
  -- (preimage of a point, which is closed since `Y` is Hausdorff), hence compact.
  refine ⟨hT, Engelking.isClosedMapping_of_isCompactSpace_of_t2Space hX hY f hf, fun y => ?_⟩
  exact (isClosed_singleton.preimage hf).isCompact

end Engelking
