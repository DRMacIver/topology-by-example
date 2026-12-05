import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_2.I3_2_4

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.2.5. The Tychonoff cube of weight `m`, for an infinite cardinal `m`, is a compact
space of weight `m` into which every compact space of weight `m` embeds (it is universal for that
class). -/
theorem tychonoffCube_isUniversalFor_compact_weight (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (fun (Y : Type u) [TopologicalSpace Y] => IsCompactSpace Y ∧ weight Y = m)
      (TychonoffCube m) := by
  unfold IsUniversalFor
  refine And.intro (And.intro ?_ (weight_tychonoffCube m hm)) ?_
  · -- The cube is a product of compact Hausdorff intervals: it is Hausdorff and compact.
    exact isCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  · -- A compact Hausdorff space is normal, hence Tychonoff; with weight `m` it embeds in `I^m`.
    intro Y _ hY
    obtain ⟨hC, hw⟩ := hY
    obtain ⟨hT2, hcs⟩ := isCompactSpace_iff.mp hC
    have := hT2
    have := hcs
    have hTych : IsTychonoff Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    exact isEmbeddableIn_tychonoffCube m hm Y ⟨hTych, hw⟩

end Engelking
