import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.32. The continuous image of a sequentially compact space under a surjective continuous map
into a Hausdorff space is sequentially compact. -/
theorem isSequentiallyCompactSpace_of_continuous_surjection {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] (hX : IsSequentiallyCompactSpace X) (f : X → Y) (hf : Continuous f)
    (hsurj : Function.Surjective f) : IsSequentiallyCompactSpace Y := by
  have : SeqCompactSpace X := hX.2
  refine ⟨inferInstance, (seqCompactSpace_iff Y).2 ?_⟩
  -- The image of the whole (sequentially compact) space under the continuous map is all of `Y`.
  have hr : IsSeqCompact (Set.range f) := IsSeqCompact.range hf.seqContinuous
  rwa [hsurj.range_eq] at hr

end Engelking
