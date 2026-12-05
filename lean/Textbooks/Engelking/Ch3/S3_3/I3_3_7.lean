import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_5

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.3.7. If a locally compact space `Y` is a continuous image of a space `X`, then the
weight of `Y` is at most the weight of `X`. -/
theorem weight_le_weight_of_isLocallyCompactSpace_of_isContinuousImage {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsLocallyCompactSpace Y) (hXY : IsContinuousImage X Y) :
    weight Y ≤ weight X := by
  -- A base of `X` is mapped by `f` onto a network of `Y`: every neighbourhood of `f x`
  -- contains the image of a basic set through `x`. So `nw(Y) ≤ w(X)`, and by 3.3.5
  -- `w(Y) = nw(Y)` because `Y` is locally compact.
  obtain ⟨f, hf, hsurj⟩ := hXY
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  rw [← networkWeight_eq_weight_of_isLocallyCompactSpace hY, ← hcard]
  have hnet : IsNetwork ((fun U : Set X => f '' U) '' B) := by
    intro y V hV
    obtain ⟨x, rfl⟩ := hsurj y
    obtain ⟨U, hUB, hxU, hUV⟩ :=
      (isBase_iff_forall_isNbhd.1 hB).2 x (f ⁻¹' V) ⟨hV.1.preimage hf, hV.2⟩
    exact ⟨f '' U, ⟨U, hUB, rfl⟩, ⟨x, hxU, rfl⟩, Set.image_subset_iff.2 hUV⟩
  calc networkWeight Y ≤ Cardinal.mk ((fun U : Set X => f '' U) '' B) :=
        networkWeight_le_mk hnet
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le

end Engelking
