import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_11.I3_11_3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.4. A closed subspace of a realcompact space is realcompact, with the
subspace topology. -/
theorem isRealcompactSpace_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsRealcompactSpace X) {F : Set X} (hF : IsClosed F) :
    IsRealcompactSpace F := by
  -- By 3.11.3, `X` embeds as a closed subset of some power of the real line.
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  -- A closed embedding maps closed sets to closed sets.
  have hfcl : IsClosedEmbedding f := ⟨hf, hfc⟩
  -- The restriction of `f` to `F` is an embedding into the same power.
  have hg : IsEmbedding (fun x : F => f x) := hf.comp IsEmbedding.subtypeVal
  -- Its range is the image `f '' F`, which is closed.
  have hgc : IsClosed (Set.range (fun x : F => f x)) := by
    rw [← Set.image_eq_range f F]
    exact hfcl.isClosedMap F hF
  -- Hence `F` is realcompact by 3.11.3.
  exact (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, fun x : F => f x, hg, hgc⟩

end Engelking
