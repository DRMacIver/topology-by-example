import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_6
import Engelking.Ch3.S3_3.I3_3_1
import Engelking.Ch3.S3_3.I3_3_10
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.11. A space is locally compact exactly when it is homeomorphic to an open
subspace of some compact space. The compact space is taken in the universe of `X` (D6). -/
theorem isLocallyCompactSpace_iff_homeomorph_open_subspace_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] :
    IsLocallyCompactSpace X ↔
      ∃ (K : Type u) (_ : TopologicalSpace K), IsCompactSpace K ∧
        ∃ U : Set K, IsOpen U ∧ Nonempty (X ≃ₜ ↥U) := by
  constructor
  · intro h
    -- A locally compact space is Tychonoff by 3.3.1, so in particular Hausdorff.
    have hT : IsTychonoff X := isTychonoff_of_isLocallyCompactSpace h
    have : T35Space X := isTychonoff_iff_t35Space.mp hT
    have : T2Space X := inferInstance
    have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.mp h
    -- The one-point compactification is compact Hausdorff, and `X` is open in it.
    refine ⟨OnePoint X, inferInstance, isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩,
      range ((↑) : X → OnePoint X), OnePoint.isOpen_range_coe, ?_⟩
    exact ⟨OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph⟩
  · rintro ⟨K, _, hK, U, hU, ⟨e⟩⟩
    obtain ⟨hT2K, hcK⟩ := isCompactSpace_iff.1 hK
    have : T2Space K := hT2K
    have : CompactSpace K := hcK
    -- `U` is open in the compact space `K`, hence locally compact; `X` is homeomorphic to it.
    have : LocallyCompactSpace ↥U := hU.locallyCompactSpace
    have : LocallyCompactSpace X := e.isOpenEmbedding.locallyCompactSpace
    have : T2Space X := e.isEmbedding.t2Space
    exact isLocallyCompactSpace_iff_locallyCompactSpace.mpr inferInstance

end Engelking
