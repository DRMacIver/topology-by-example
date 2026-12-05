import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_2.I3_2_4
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.6. A space is Tychonoff exactly when it can be embedded in some compact space
(compact in the book's sense, so Hausdorff as well). Compact spaces are taken in the same
universe as `X`, following the single-universe convention for quantification over spaces (D6). -/
theorem isTychonoff_iff_exists_compact_embedding {X : Type u} [TopologicalSpace X] :
    Engelking.IsTychonoff X ↔
      ∃ (K : Type u) (_ : TopologicalSpace K),
        Engelking.IsCompactSpace K ∧ Engelking.IsEmbeddableIn X K := by
  constructor
  · -- A Tychonoff space embeds in its Stone-Čech compactification, which is compact.
    intro h
    have : T35Space X := isTychonoff_iff_t35Space.mp h
    refine ⟨StoneCech X, inferInstance, isCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, ?_⟩
    exact ⟨stoneCechUnit, isEmbedding_stoneCechUnit⟩
  · -- A subspace of a compact Hausdorff space is completely regular and T₁.
    rintro ⟨K, _, hK, hE⟩
    obtain ⟨f, hf⟩ := hE
    obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp hK
    have : T2Space K := hT2
    have : CompactSpace K := hC
    have : T35Space K := inferInstance
    have : T35Space X := hf.t35Space
    exact isTychonoff_iff_t35Space.mpr inferInstance

end Engelking
